//
//  LaunchScreenViewController.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/3.
//

#import "LaunchScreenViewController.h"
#import <Masonry/Masonry.h>
@interface LaunchScreenViewController ()
@property (nonatomic, strong) UIImageView *launch;
@end

@implementation LaunchScreenViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.launch = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"LaunchPicture"]];
    [self.view addSubview:self.launch];
    [self.launch mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
}
@end
