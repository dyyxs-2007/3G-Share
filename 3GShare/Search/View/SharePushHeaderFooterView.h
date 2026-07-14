//
//  SharePushHeaderFooterView.h
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/16.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface SharePushHeaderFooterView : UITableViewHeaderFooterView
- (void)configWithTitle:(NSString *)title andMode:(BOOL)isFlod;
@property (nonatomic, copy) void(^changeHead)(BOOL isFold);
@end

NS_ASSUME_NONNULL_END
