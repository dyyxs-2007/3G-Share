//
//  PersonTalkingLineCell.h
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/14.
//

#import <UIKit/UIKit.h>
#import "TalkingPersonModel.h"
#import "BubbleModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface PersonTalkingLineCell : UITableViewCell
- (void)configWithModel:(TalkingPersonModel *)model;
@end

NS_ASSUME_NONNULL_END
