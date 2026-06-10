//
//  SharePassageModel.h
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/7.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SharePassageModel : NSObject
@property (nonatomic, copy) NSString *picture;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *author;
@property (nonatomic, copy) NSString *desc;
@property (nonatomic, copy) NSString *time;
@property (nonatomic, assign) NSInteger heart;
@property (nonatomic, assign) NSInteger eye;
@property (nonatomic, assign) NSInteger other;
@property (nonatomic, assign) BOOL isHeart;
@end

NS_ASSUME_NONNULL_END
