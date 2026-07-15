//
//  UserInstance.h
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/4.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface UserInstance : NSObject
+ (instancetype)sharedInstance;
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) NSString *password;
@property (nonatomic, strong) NSMutableArray *users;
@end

NS_ASSUME_NONNULL_END
