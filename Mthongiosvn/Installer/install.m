#import "install.h"
#import <Foundation/Foundation.h>
int install_ipa_payload(const char *path) {
    if (!path) return -1;
    NSString *nsPath = [NSString stringWithUTF8String:path];
    return [[NSFileManager defaultManager] fileExistsAtPath:nsPath] ? 0 : -2;
}
