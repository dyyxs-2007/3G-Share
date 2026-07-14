//
//  ChoosingPictureViewController.h
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/17.
//

#import <UIKit/UIKit.h>
#import "SelectPicture.h"

NS_ASSUME_NONNULL_BEGIN

@protocol ChoosePictureDelegate <NSObject>

- (void)changeCurrPicture:(NSArray *)arr;

@end

@interface ChoosingPictureViewController : UIViewController
- (void)configWithPictures:(NSArray *)photos;
@property (nonatomic, weak) id<ChoosePictureDelegate>delegate;
@end

NS_ASSUME_NONNULL_END
