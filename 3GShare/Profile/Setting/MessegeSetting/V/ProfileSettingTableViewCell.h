//
//  ProfileSettingTableViewCell.h
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/13.
//

#import <UIKit/UIKit.h>
#import "SettingTempModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface ProfileSettingTableViewCell : UITableViewCell
- (void)configWithModel:(SettingTempModel *)model;
@end

NS_ASSUME_NONNULL_END
