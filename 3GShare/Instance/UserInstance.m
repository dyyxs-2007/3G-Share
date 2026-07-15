//
//  UserInstance.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/4.
//

#import "UserInstance.h"

@implementation UserInstance

+ (instancetype)sharedInstance {
    static UserInstance *instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[super allocWithZone:NULL] init];
        instance.users = [NSMutableArray array];
    });
    return instance;
}

+ (instancetype)allocWithZone:(struct _NSZone *)zone {
    return [self sharedInstance];
}

- (instancetype)copyWithZone:(NSZone *)zone {
    return self;
}

- (instancetype)mutableCopyWithZone:(NSZone *)zone {
    return self;
}
@end
