//
//  TalkingPersonModel.h
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/14.
//

#import <Foundation/Foundation.h>
#import "BubbleModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface TalkingPersonModel : NSObject
@property (nonatomic, strong) NSMutableArray *bubble;
@property (nonatomic, copy) NSString *photo;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, copy) NSString *time;
@end

NS_ASSUME_NONNULL_END
