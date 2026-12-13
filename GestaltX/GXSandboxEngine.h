// SPDX-License-Identifier: GPL-3.0-only
//
// Sandbox-engine selection shared by every device-access path in GestaltX.
// "worse_query" keeps the original containermanagerd App Group escape;
// "hotd0g" routes grants through the siriactionsd/FileProvider bookmark bug.

#import <Foundation/Foundation.h>

/// YES when the user selected the hotd0g engine in Settings.
BOOL GXSandboxEngineIsHotd0g(void);

/// Persists the engine choice (@"GestaltX.sandboxEngine"). Pass @"hotd0g" or
/// @"worse_query"; any other value resets to worse_query.
void GXSandboxEngineSet(NSString *engine);

/// Current engine identifier: @"hotd0g" or @"worse_query".
NSString *GXSandboxEngine(void);

/// hotd0g grant for @path. Returns a revocable sandbox-extension handle >= 0,
/// or -1 when the path is outside every reachable root or the resolve fails.
/// Releases with worse_query_release()/sandbox_extension_release(), same as
/// every other handle in the app.
int64_t GXHotd0gAcquire(NSString *path);

/// Human-readable reason for the most recent GXHotd0gAcquire() failure
/// (route + daemon error), or nil after a success.
NSString *GXHotd0gLastError(void);

/// Acquires a sandbox extension for @path with the SELECTED engine first and
/// automatically falls back to the other engine when the first cannot reach
/// it — hotd0g covers /private/var/mobile/* without an App Group, worse_query
/// covers signed SystemGroup paths such as the MobileGestalt cache.
/// createDir maps to worse_query's create_dir flag (ignored by hotd0g).
/// Returns a handle >= 0 releasable with worse_query_release(), or -1.
/// On -1, GXSandboxLastError() describes both attempts.
int64_t GXSandboxAcquire(NSString *path, BOOL createDir);

/// Combined reason for the most recent GXSandboxAcquire() failure.
NSString *GXSandboxLastError(void);
