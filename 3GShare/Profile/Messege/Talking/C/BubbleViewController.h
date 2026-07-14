//
//  BubbleViewController.h
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/14.
//

#import <UIKit/UIKit.h>
#import "TalkingPersonModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface BubbleViewController : UIViewController
- (void)configWithModel:(TalkingPersonModel *)model;
@property (nonatomic, copy) void(^reload)(void);
@end

NS_ASSUME_NONNULL_END
