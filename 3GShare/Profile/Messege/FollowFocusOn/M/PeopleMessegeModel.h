//
//  PeopleMessegeModel.h
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/14.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface PeopleMessegeModel : NSObject
@property (nonatomic, copy) NSString *photo;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, assign) BOOL isFollow;
@end

NS_ASSUME_NONNULL_END
