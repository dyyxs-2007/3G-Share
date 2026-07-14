//
//  SearchResultViewController.h
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/11.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol SearchResultViewDelegate <NSObject>

- (void)reSearchWithHolder:(NSString *)holder;

@end

@interface SearchResultViewController : UIViewController
@property (nonatomic, copy) NSString *placeHolder;
@property (nonatomic, weak) id<SearchResultViewDelegate>delegate;
@end

NS_ASSUME_NONNULL_END
