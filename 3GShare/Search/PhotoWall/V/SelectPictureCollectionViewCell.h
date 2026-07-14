//
//  SelectPictureCollectionViewCell.h
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/17.
//

#import <UIKit/UIKit.h>
#import "SelectPicture.h"

NS_ASSUME_NONNULL_BEGIN

@interface SelectPictureCollectionViewCell : UICollectionViewCell
- (void)configWithModel:(SelectPicture *)model;
@end

NS_ASSUME_NONNULL_END
