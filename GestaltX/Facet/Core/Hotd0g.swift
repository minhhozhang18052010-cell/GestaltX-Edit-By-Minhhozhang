// SPDX-License-Identifier: GPL-3.0-only
//
//  Hotd0g.swift
//  Swift wrapper over the GestaltX hotd0g shim (GestaltX/Hotd0gShim.{h,m}).
//
//  Facet tools go through the hotd0g engine ONLY (siriactionsd bookmark forge +
//  FileProvider scope). A consumed scope is process-wide, so after grant() the
//  ordinary Foundation/Darwin file APIs see the same access the shim does.
//

import Foundation
import Darwin

enum Hotd0gError: LocalizedError {
    case xpc(String)
    case access(String)
    case io(String)

    var errorDescription: String? {
        switch self {
        case .xpc(let s): return L("Could not reach the helper service: ") + s
        case .access(let s): return L("Could not obtain access: ") + s
        case .io(let s): return L("Read/write failed: ") + s
        }
    }
}

enum Hotd0g {
    // MARK: - Dictionary helpers

    private static func dict(_ value: Any?) -> [String: Any] {
        if let d = value as? [String: Any] { return d }
        if let d = value as? NSDictionary {
            var out: [String: Any] = [:]
            for (k, v) in d { if let k = k as? String { out[k] = v } }
            return out
        }
        return [:]
    }

    private static func check(_ result: [String: Any]) throws {
        if result["ok"] as? Bool == true { return }
        let detail = result["error"] as? String
            ?? result["detail"] as? String ?? "unknown"
        throw Hotd0gError.access(detail)
    }

    // MARK: - Connection & grants

    /// Paths already granted this process. Consumed scopes stay valid for the
    /// process lifetime, so repeat grants are skipped instead of leaked.
    private static var granted = Set<String>()
    private static let grantLock = NSLock()

    @discardableResult
    static func connect() -> Bool {
        dict(hd_connect())["ok"] as? Bool == true
    }

    /// Grants the process sandbox access to `path` (and its subtree when it is
    /// a directory). Idempotent per canonical path.
    static func grant(_ path: String) throws {
        let canonical = (path as NSString).standardizingPath
        grantLock.lock()
        let known = granted.contains(canonical)
        grantLock.unlock()
        if known { return }

        let result = hd_scope_grant(canonical)
        guard (result?["ok"] as? Bool) == true else {
            let detail = (result?["error"] as? String)
                ?? (result?["route"] as? String) ?? "unknown"
            throw Hotd0gError.access(detail)
        }
        grantLock.lock()
        granted.insert(canonical)
        grantLock.unlock()
    }

    private static func grantParent(of path: String) throws {
        try grant((path as NSString).deletingLastPathComponent)
    }

    // MARK: - File I/O

    /// Reads a whole file, or nil when it does not exist.
    static func readOptional(_ path: String) throws -> Data? {
        try grantParent(of: path)
        do {
            return try Data(contentsOf: URL(fileURLWithPath: path))
        } catch CocoaError.fileReadNoSuchFile {
            return nil
        }
    }

    /// Writes a whole file in place (O_WRONLY|O_TRUNC, no rename) after
    /// granting its parent directory.
    static func write(_ path: String, _ data: Data) throws {
        try grantParent(of: path)
        let fd = open(path, O_WRONLY | O_TRUNC)
        guard fd >= 0 else {
            throw Hotd0gError.io(String(cString: strerror(errno)) + " (open)")
        }
        defer { close(fd) }
        var ok = true
        data.withUnsafeBytes { raw in
            var remaining = raw.count
            var base = raw.baseAddress
            while remaining > 0 {
                let n = Darwin.write(fd, base, remaining)
                if n <= 0 { ok = false; break }
                remaining -= n
                base = base?.advanced(by: n)
            }
        }
        fsync(fd)
        if !ok { throw Hotd0gError.io(String(cString: strerror(errno)) + " (write)") }
    }

    /// Writes, creating the file if needed.
    static func writeCreating(_ path: String, _ data: Data) throws {
        try grantParent(of: path)
        let fd = open(path, O_CREAT | O_WRONLY | O_TRUNC, 0o644)
        guard fd >= 0 else {
            throw Hotd0gError.io(String(cString: strerror(errno)) + " (open)")
        }
        defer { close(fd) }
        var ok = true
        data.withUnsafeBytes { raw in
            var remaining = raw.count
            var base = raw.baseAddress
            while remaining > 0 {
                let n = Darwin.write(fd, base, remaining)
                if n <= 0 { ok = false; break }
                remaining -= n
                base = base?.advanced(by: n)
            }
        }
        fsync(fd)
        if !ok { throw Hotd0gError.io(String(cString: strerror(errno)) + " (write)") }
    }

    /// Removes a file after granting its parent directory.
    static func remove(_ path: String) throws {
        try grantParent(of: path)
        if unlink(path) != 0, errno != ENOENT {
            throw Hotd0gError.io(String(cString: strerror(errno)) + " (unlink)")
        }
    }

    // MARK: - Immutable flag

    static func isLocked(_ path: String) -> Bool? {
        try? grantParent(of: path)
        var st = stat()
        guard lstat(path, &st) == 0 else { return nil }
        return (st.st_flags & UInt32(UF_IMMUTABLE)) != 0
    }

    static func setLocked(_ path: String, _ locked: Bool) throws {
        try grantParent(of: path)
        var st = stat()
        guard lstat(path, &st) == 0 else {
            throw Hotd0gError.io(String(cString: strerror(errno)) + " (lstat)")
        }
        var flags = st.st_flags
        if locked { flags |= UInt32(UF_IMMUTABLE) } else { flags &= ~UInt32(UF_IMMUTABLE) }
        guard chflags(path, flags) == 0 else {
            throw Hotd0gError.io(String(cString: strerror(errno)) + " (chflags)")
        }
    }

    /// Opens the XPC connection off the main thread so the first real grant
    /// does not stall a SwiftUI view (the handshake can take tens of seconds
    /// on a cold daemon).
    static func warmUp() {
        installLogger()
        _ = hd_connect()
    }

    // MARK: - Diagnostics / logging

    static func signingSummary() -> String {
        "hotd0g (GestaltX)"
    }

    /// siriactionsd refuses clients whose signature application-identifier
    /// belongs to another app. Kept for API parity; GestaltX's bundle id is
    /// provisioned by the user's own signing profile.
    static func bundleMismatch() -> Bool { false }

    private static var loggerInstalled = false
    static func installLogger() {
        guard !loggerInstalled else { return }
        loggerInstalled = true
        hd_set_logger { line in
            FacetLog.shared.append("[hotd0g] " + (line ?? ""))
        }
    }
}
