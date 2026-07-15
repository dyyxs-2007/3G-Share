//
//  ModifyViewController.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/14.
//

#import "ModifyViewController.h"
#import "UserData.h"
#import <Masonry/Masonry.h>
#import "UserInstance.h"

@interface ModifyViewController ()
@property (nonatomic, strong) UIView *card;
@property (nonatomic, strong) UITextField *orig;
@property (nonatomic, strong) UITextField *curr1;
@property (nonatomic, strong) UITextField *curr2;
@property (nonatomic, strong) UIButton *commit;
@end

@implementation ModifyViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupBar];
    [self setupUI];
}

- (void)setupUI {
    self.card = [[UIView alloc] init];
    self.card.layer.cornerRadius = 12;
    self.card.clipsToBounds = YES;
    self.card.backgroundColor = [UIColor whiteColor];
    [self.view addSubview:self.card];
    [self.card mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(16);
        make.centerX.equalTo(self.view);
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop).offset(24);
    }];
    UILabel *orig = [[UILabel alloc] init];
    orig.text = @"旧密码";
    [self.card addSubview:orig];
    [orig mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.card).offset(20);
        make.left.equalTo(self.card).offset(44);
    }];
    UIView *blk1 = [[UIView alloc] init];
    blk1.backgroundColor = [UIColor systemTealColor];
    [self.card addSubview:blk1];
    [blk1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(orig.mas_left).offset(-12);
        make.height.centerY.equalTo(orig);
        make.width.mas_equalTo(6);
    }];
    self.orig = [[UITextField alloc] init];
    [self.card addSubview:self.orig];
    self.orig.placeholder = @"请输入旧密码";
    [self.orig mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(blk1.mas_bottom).offset(16);
        make.left.equalTo(blk1);
        make.right.equalTo(self.card).offset(-24);
        make.height.mas_equalTo(28);
    }];
    UIView *spa1 = [[UIView alloc] init];
    spa1.backgroundColor = [UIColor systemGray5Color];
    [self.card addSubview:spa1];
    [spa1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(blk1);
        make.centerX.equalTo(self.card);
        make.height.mas_equalTo(0.5);
        make.top.equalTo(self.orig.mas_bottom).offset(16);
    }];
    
    UILabel *curr1 = [[UILabel alloc] init];
    curr1.text = @"新密码";
    [self.card addSubview:curr1];
    [curr1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(spa1).offset(20);
        make.left.equalTo(self.card).offset(44);
    }];
    UIView *blk2 = [[UIView alloc] init];
    blk2.backgroundColor = [UIColor systemTealColor];
    [self.card addSubview:blk2];
    [blk2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(curr1.mas_left).offset(-12);
        make.height.centerY.equalTo(curr1);
        make.width.mas_equalTo(6);
    }];
    self.curr1 = [[UITextField alloc] init];
    [self.card addSubview:self.curr1];
    self.curr1.placeholder = @"请输入新密码(6-20位)";
    [self.curr1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(blk2.mas_bottom).offset(16);
        make.left.equalTo(blk2);
        make.right.equalTo(self.card).offset(-24);
        make.height.mas_equalTo(28);
    }];
    UIView *spa2 = [[UIView alloc] init];
    spa2.backgroundColor = [UIColor systemGray5Color];
    [self.card addSubview:spa2];
    [spa2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(blk2);
        make.centerX.equalTo(self.card);
        make.height.mas_equalTo(0.5);
        make.top.equalTo(self.curr1.mas_bottom).offset(16);
    }];
    
    UILabel *curr2 = [[UILabel alloc] init];
    curr2.text = @"确认密码";
    [self.card addSubview:curr2];
    [curr2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(spa2).offset(20);
        make.left.equalTo(self.card).offset(44);
    }];
    UIView *blk3 = [[UIView alloc] init];
    blk3.backgroundColor = [UIColor systemTealColor];
    [self.card addSubview:blk3];
    [blk3 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(curr2.mas_left).offset(-12);
        make.height.centerY.equalTo(curr2);
        make.width.mas_equalTo(6);
    }];
    self.curr2 = [[UITextField alloc] init];
    [self.card addSubview:self.curr2];
    self.curr2.placeholder = @"请再次输入新密码";
    [self.curr2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(blk3.mas_bottom).offset(16);
        make.left.equalTo(blk3);
        make.right.equalTo(self.card).offset(-24);
        make.height.mas_equalTo(28);
        make.bottom.equalTo(self.card).offset(-20);
    }];
    
    self.commit = [UIButton buttonWithType:UIButtonTypeSystem];
    [self.commit addTarget:self action:@selector(tappedBtn) forControlEvents:UIControlEventTouchUpInside];
    self.commit.layer.cornerRadius = 12;
    self.commit.clipsToBounds = YES;
    [self.commit setTitle:@"提交" forState:UIControlStateNormal];
    self.commit.backgroundColor = [UIColor systemCyanColor];
    self.commit.tintColor = [UIColor whiteColor];
    self.commit.titleLabel.font = [UIFont systemFontOfSize:20];
    [self.view addSubview:self.commit];
    [self.commit mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.card);
        make.top.equalTo(self.card.mas_bottom).offset(24);
        make.height.mas_equalTo(50);
    }];
}

- (void)tappedBtn {
    UserInstance *instances = [UserInstance sharedInstance];
    NSLog(@"%@, %@, %@", instances.users, instances.password, instances.account);
    NSString *orig = self.orig.text;
    NSString *curr1 = self.curr1.text;
    NSString *curr2 = self.curr2.text;
    if (![self confirmPassWord:curr1 and:curr2]) {
        [self alert];
        return;
    }
    UserInstance *instance = [UserInstance sharedInstance];
    NSMutableArray *arr = instance.users;
    for (int i = 0; i < arr.count; i++) {
        UserData *data = arr[i];
        if ([data.account isEqualToString:instance.account] && [data.password isEqualToString:orig]) {
            instance.password = curr1;
            data.password = curr1;
            UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:@"已修改" preferredStyle:UIAlertControllerStyleAlert];
            [self presentViewController:alert animated:YES completion:nil];
            __weak typeof(self) weakSelf = self;
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.7 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [weakSelf dismissViewControllerAnimated:YES completion:nil];
                [self.navigationController popViewControllerAnimated:YES];
            });
        }
    }
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:@"密码错误" preferredStyle:UIAlertControllerStyleAlert];
    [self presentViewController:alert animated:YES completion:nil];
    __weak typeof(self) weakSelf = self;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.7 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [weakSelf dismissViewControllerAnimated:YES completion:nil];
    });
}

- (void)alert {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:@"密码校验错误" preferredStyle:UIAlertControllerStyleAlert];
    [self presentViewController:alert animated:YES completion:nil];
    __weak typeof(self) weakSelf = self;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.7 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [weakSelf dismissViewControllerAnimated:YES completion:nil];
    });
}

- (BOOL)confirmPassWord:(NSString *)str1 and:(NSString *)str2 {
    return [str1 isEqualToString:str2];
}

- (void)setupBar {
    self.view.backgroundColor = [UIColor systemGroupedBackgroundColor];
    UIImage *img = [[UIImage imageNamed:@"back_img"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIGraphicsBeginImageContextWithOptions(CGSizeMake(24, 24), NO, 0);
    [img drawInRect:CGRectMake(0, 0, 24, 24)];
    UIImage *resized = [UIGraphicsGetImageFromCurrentImageContext() imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIGraphicsEndImageContext();

    UIBarButtonItem *item = [[UIBarButtonItem alloc] initWithImage:resized style:UIBarButtonItemStylePlain target:self action:@selector(back)];
    UIBarButtonItem *upData = [[UIBarButtonItem alloc] initWithTitle:@"修改密码" style:UIBarButtonItemStylePlain target:nil action:nil];
    upData.tintColor = [UIColor whiteColor];
    [upData setTitleTextAttributes:@{
        NSFontAttributeName : [UIFont systemFontOfSize:20 weight:UIFontWeightRegular]
    } forState:UIControlStateNormal];
    self.navigationItem.leftBarButtonItems = @[item, upData];
}

- (void)back {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [self.view endEditing:YES];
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
