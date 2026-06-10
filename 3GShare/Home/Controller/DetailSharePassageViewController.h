//
//  DetailSharePassageViewController.h
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/9.
//

#import <UIKit/UIKit.h>
#import "SharePassageModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface DetailSharePassageViewController : UIViewController
- (void)configWithModel:(SharePassageModel *)model;
@property (nonatomic, copy) void(^pressedHeart)(void);
@end

NS_ASSUME_NONNULL_END
