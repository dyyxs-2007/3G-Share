//
//  RegisterToRegisterViewController.h
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/4.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol RegisterDelegate <NSObject>

- (void)createNewDataWithAccount:(NSString *)account andPassword:(NSString *)password;

@end

@interface RegisterToRegisterViewController : UIViewController
@property (nonatomic, weak) id<RegisterDelegate> delegate;
@end

NS_ASSUME_NONNULL_END
