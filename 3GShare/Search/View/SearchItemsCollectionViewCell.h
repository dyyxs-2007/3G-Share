//
//  SearchItemsCollectionViewCell.h
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/11.
//

#import "LabelSectionModel.h"
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface SearchItemsCollectionViewCell : UICollectionViewCell
- (void)configWithModel:(LabelSectionModel *)model;
@end

NS_ASSUME_NONNULL_END
