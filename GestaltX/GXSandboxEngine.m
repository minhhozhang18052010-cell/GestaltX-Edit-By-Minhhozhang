// SPDX-License-Identifier: GPL-3.0-only
#import "GXSandboxEngine.h"
#import "Hotd0gShim.h"
#import "worse_query.h"
#import "GXEntitlementsReader.h"
#import <stdarg.h>

static NSString *const GXSandboxEngineKey = @"GestaltX.sandboxEngine";

static void GXEngineLog(NSString *format, ...) NS_FORMAT_FUNCTION(1, 2);
static void GXEngineLog(NSString *format, ...) {
    va_list arguments;
    va_start(arguments, format);
    NSString *message = [[NSString alloc] initWithFormat:format arguments:arguments];
    va_end(arguments);
    NSLog(@"[GXEngine] %@", message);
    [[NSNotificationCenter defaultCenter] postNotificationName:@"GestaltX.worse_query.log"
                                                      object:nil userInfo:@{@"message": message}];
}

NSString *GXSandboxEngine(void) {
    NSString *engine = [NSUserDefaults.standardUserDefaults stringForKey:GXSandboxEngineKey];
    return [engine isEqualToString:@"hotd0g"] ? @"hotd0g" : @"worse_query";
}

BOOL GXSandboxEngineIsHotd0g(void) {
    return [GXSandboxEngine() isEqualToString:@"hotd0g"];
}

void GXSandboxEngineSet(NSString *engine) {
    NSString *value = [engine isEqualToString:@"hotd0g"] ? @"hotd0g" : @"worse_query";
    [NSUserDefaults.standardUserDefaults setObject:value forKey:GXSandboxEngineKey];
    GXEngineLog(@"Sandbox engine set to %@", value);
}

static NSString *gHotd0gLastError = nil;

NSString *GXHotd0gLastError(void) {
    return gHotd0gLastError;
}

int64_t GXHotd0gAcquire(NSString *path) {
    gHotd0gLastError = nil;
    // Forward the shim's internal diagnostics (xpc connect, proxy errors,
    // sweep stats) into the in-app log once per process.
    static dispatch_once_t loggerOnce;
    dispatch_once(&loggerOnce, ^{
        hd_set_logger(^(NSString *line) { GXEngineLog(@"hotd0g: %@", line); });
    });
    NSDictionary *result = hd_scope_grant(path);
    NSNumber *handle = result[@"handle"];
    if ([result[@"ok"] boolValue] && handle && handle.longLongValue >= 0) {
        NSMutableString *via = [NSMutableString stringWithString:result[@"resolved"] ?: @"?"];
        if ([result[@"grantedPath"] length])
            [via appendFormat:@" (ancestor grant: %@)", result[@"grantedPath"]];
        GXEngineLog(@"hotd0g grant %@ via %@ -> %@, token=%@", path,
                    result[@"route"] ?: @"?", via,
                    result[@"tokenClass"] ?: @"?");
        return handle.longLongValue;
    }
    NSString *reason = result[@"error"] ?: result[@"route"] ?: @"unknown";
    gHotd0gLastError = [NSString stringWithFormat:@"%@ (%@)",
                        result[@"route"] ?: @"?", reason];
    GXEngineLog(@"hotd0g grant failed for %@: %@", path, gHotd0gLastError);
    return -1;
}

#pragma mark - combined acquire (selected engine + automatic fallback)

static NSString *gAcquireLastError = nil;

NSString *GXSandboxLastError(void) {
    return gAcquireLastError;
}

/// worse_query grant loop shared by every feature: tries each usable signed
/// App Group, recreating Library/Caches inside the group container when the
/// exploit's symlink swap needs it (the -4 case the call sites used to inline).
static int64_t GXWorseQueryAcquire(NSString *path, BOOL createDir) {
    for (NSString *group in [GXEntitlementsReader usableAppGroups]) {
        int64_t handle = worse_query(path, group, NO, createDir);
        if (handle == -4) {
            NSURL *root = [[NSFileManager defaultManager]
                containerURLForSecurityApplicationGroupIdentifier:group];
            if (root) {
                NSURL *caches = [root URLByAppendingPathComponent:@"Library/Caches"];
                [[NSFileManager defaultManager] createDirectoryAtURL:caches
                                          withIntermediateDirectories:YES
                                                           attributes:nil error:nil];
                handle = worse_query(path, group, NO, createDir);
            }
        }
        if (handle >= 0) return handle;
    }
    return -1;
}

int64_t GXSandboxAcquire(NSString *path, BOOL createDir) {
    gAcquireLastError = nil;
    if (GXSandboxEngineIsHotd0g()) {
        int64_t handle = GXHotd0gAcquire(path);
        if (handle >= 0) return handle;
        NSString *why = GXHotd0gLastError() ?: @"unknown";
        int64_t fallback = GXWorseQueryAcquire(path, createDir);
        if (fallback >= 0) {
            GXEngineLog(@"hotd0g could not reach %@ (%@); served by worse_query fallback",
                        path, why);
            return fallback;
        }
        gAcquireLastError = [NSString stringWithFormat:
            @"hotd0g: %@; worse_query: no usable App Group or access denied", why];
        return -1;
    }
    int64_t handle = GXWorseQueryAcquire(path, createDir);
    if (handle >= 0) return handle;
    int64_t fallback = GXHotd0gAcquire(path);
    if (fallback >= 0) {
        GXEngineLog(@"worse_query could not reach %@; served by hotd0g fallback", path);
        return fallback;
    }
    NSString *why = GXHotd0gLastError() ?: @"unknown";
    gAcquireLastError = [NSString stringWithFormat:
        @"worse_query: no usable App Group or access denied; hotd0g: %@", why];
    return -1;
}
