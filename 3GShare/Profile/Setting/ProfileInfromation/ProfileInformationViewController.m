//
//  ProfileInformationViewController.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/15.
//

#import "ProfileInformationViewController.h"
#import <Masonry/Masonry.h>

@interface ProfileInformationViewController ()
@property (nonatomic, strong) UIView *man;
@property (nonatomic, strong) UIView *woman;
@end

@implementation ProfileInformationViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupBar];
    [self setupUI];
}

-(void)setupUI {
    UIView *card = [[UIView alloc] init];
    card.backgroundColor = [UIColor whiteColor];
    card.clipsToBounds = YES;
    card.layer.cornerRadius = 14;
    [self.view addSubview:card];
    [card mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(12);
        make.centerX.equalTo(self.view);
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop);
    }];
    
    UIFont *labelFont = [UIFont systemFontOfSize:19];
    UIFont *labelFont1 = [UIFont systemFontOfSize:17];
    
    UILabel *photoName = [[UILabel alloc] init];
    photoName.font = labelFont;
    photoName.text = @"头像";
    [card addSubview:photoName];
    [photoName mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(card).offset(28);
        make.top.equalTo(card).offset(40);
    }];
    
    UIImageView *avator = [[UIImageView alloc] initWithImage:[[UIImage imageNamed:@"HeadPicture"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal]];
    avator.clipsToBounds = YES;
    avator.layer.cornerRadius = 6;
    [card addSubview:avator];
    [avator mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(photoName);
        make.left.equalTo(photoName.mas_right).offset(32);
        make.width.height.mas_equalTo(64);
    }];
    
    UILabel *name = [[UILabel alloc] init];
    name.font = labelFont;
    name.text = @"昵称";
    [card addSubview:name];
    [name mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(photoName);
        make.top.equalTo(avator.mas_bottom).offset(28);
    }];
    
    UILabel *bai = [[UILabel alloc] init];
    bai.font = labelFont1;
    bai.text = @"Share小秋";
    [card addSubview:bai];
    [bai mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(avator);
        make.centerY.equalTo(name);
    }];
    
    UILabel *law = [[UILabel alloc] init];
    law.font = labelFont;
    law.text = @"签名";
    [card addSubview:law];
    [law mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(photoName);
        make.top.equalTo(name.mas_bottom).offset(28);
    }];
    
    UILabel *str = [[UILabel alloc] init];
    str.font = labelFont;
    str.text = @"开心了不笑，不开心了也不笑";
    [card addSubview:str];
    [str mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(avator);
        make.centerY.equalTo(law);
    }];
    
    UILabel *sex = [[UILabel alloc] init];
    sex.font = labelFont;
    sex.text = @"性别";
    [card addSubview:sex];
    [sex mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(photoName);
        make.top.equalTo(law.mas_bottom).offset(28);
    }];
    
    UILabel *man = [[UILabel alloc] init];
    man.font = labelFont;
    man.userInteractionEnabled = YES;
    man.text = @"男";
    [card addSubview:man];
    [man mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(avator).offset(36);
        make.centerY.equalTo(sex);
        make.width.height.mas_equalTo(20);
    }];
    UITapGestureRecognizer *manTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(changeToMan)];
    [man addGestureRecognizer:manTap];
    self.man = [[UIView alloc] init];
    self.man.backgroundColor = [UIColor systemTealColor];
    [card addSubview:self.man];
    [self.man mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.mas_equalTo(6);
        make.left.equalTo(man.mas_left).offset(-12);
        make.centerY.height.equalTo(man);
    }];
 
    UILabel *woman = [[UILabel alloc] init];
    woman.font = labelFont1;
    woman.userInteractionEnabled = YES;
    woman.text = @"女";
    [card addSubview:woman];
    [woman mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(man.mas_right).offset(48);
        make.centerY.equalTo(sex);
        make.width.height.mas_equalTo(20);
    }];
    UITapGestureRecognizer *womanTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(changeToWoman)];
    [woman addGestureRecognizer:womanTap];
    self.woman = [[UIView alloc] init];
    self.woman.backgroundColor = [UIColor systemGrayColor];
    [card addSubview:self.woman];
    [self.woman mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.mas_equalTo(6);
        make.left.equalTo(woman.mas_left).offset(-12);
        make.centerY.height.equalTo(woman);
    }];
    
    UILabel *emailName = [[UILabel alloc] init];
    emailName.font = labelFont;
    emailName.text = @"邮箱";
    [card addSubview:emailName];
    [emailName mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(photoName);
        make.top.equalTo(sex.mas_bottom).offset(28);
    }];
    
    UILabel *email = [[UILabel alloc] init];
    email.font = labelFont1;
    email.text = @"361#####51@qq.com";
    [card addSubview:email];
    [email mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(avator);
        make.centerY.equalTo(emailName);
        make.bottom.equalTo(card).offset(-14);
    }];

}

- (void)changeToMan {
    NSLog(@"uavb");
    self.man.backgroundColor = [UIColor systemTealColor];
    self.woman.backgroundColor = [UIColor systemGrayColor];
}

- (void)changeToWoman {
    self.woman.backgroundColor = [UIColor systemTealColor];
    self.man.backgroundColor = [UIColor systemGrayColor];
}

- (void)setupBar {
    self.view.backgroundColor = [UIColor systemGroupedBackgroundColor];
    UIImage *img = [[UIImage imageNamed:@"back_img"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIGraphicsBeginImageContextWithOptions(CGSizeMake(24, 24), NO, 0);
    [img drawInRect:CGRectMake(0, 0, 24, 24)];
    UIImage *resized = [UIGraphicsGetImageFromCurrentImageContext() imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIGraphicsEndImageContext();

    UIBarButtonItem *item = [[UIBarButtonItem alloc] initWithImage:resized style:UIBarButtonItemStylePlain target:self action:@selector(back)];
    UIBarButtonItem *upData = [[UIBarButtonItem alloc] initWithTitle:@"基本资料" style:UIBarButtonItemStylePlain target:nil action:nil];
    upData.tintColor = [UIColor whiteColor];
    [upData setTitleTextAttributes:@{
        NSFontAttributeName : [UIFont systemFontOfSize:20 weight:UIFontWeightRegular]
    } forState:UIControlStateNormal];
    self.navigationItem.leftBarButtonItems = @[item, upData];
}

- (void)back {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self.tabBarController setTabBarHidden:YES];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self.tabBarController setTabBarHidden:NO];
    [self.view endEditing:YES];
}
@end
