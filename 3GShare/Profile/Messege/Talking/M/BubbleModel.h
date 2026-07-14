//
//  BubbleModel.h
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/14.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface BubbleModel : NSObject
@property (nonatomic, copy) NSString *photo;
@property (nonatomic, copy) NSString *context;
@property (nonatomic, assign) BOOL isSender;
@end

NS_ASSUME_NONNULL_END
