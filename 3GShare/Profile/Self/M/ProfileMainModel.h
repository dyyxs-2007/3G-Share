//
//  ProfileMainModel.h
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/13.
//

#import <Foundation/Foundation.h>
#import "SettingTempModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface ProfileMainModel : NSObject
@property (nonatomic, copy) NSString *photo;
@property (nonatomic, copy) NSString *titleText;
@property (nonatomic, assign) int index;
@property (nonatomic, strong) NSMutableArray *arr;
@end

NS_ASSUME_NONNULL_END
