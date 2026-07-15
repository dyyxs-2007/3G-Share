//
//  RegisterViewController.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/3.
//

#import "RegisterViewController.h"
#import <Masonry/Masonry.h>
#import "RegisterToRegisterViewController.h"
#import "UserData.h"
#import "HomeViewController.h"
#import "ProfileViewController.h"
#import "SearchViewController.h"
#import "ActivityViewController.h"
#import "PassageViewController.h"
#import "UserInstance.h"

@interface RegisterViewController () <UITextFieldDelegate, RegisterDelegate>
@property (nonatomic, strong) UIImageView *background;
@property (nonatomic, strong) UIImageView *logo;
@property (nonatomic, strong) UIImageView *share;
@property (nonatomic, strong) UIView *userAccount;
@property (nonatomic, strong) UIView *passWord;
@property (nonatomic, strong) UIButton *loginBtn;
@property (nonatomic, strong) UIButton *registerBtn;
@property (nonatomic, strong) UIButton *autoBtn;

@property (nonatomic, strong) UITextField *accountField;
@property (nonatomic, strong) UITextField *passwordField;

@property (nonatomic, strong) NSMutableArray *users;
@end

@implementation RegisterViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupUI];
    self.users = [NSMutableArray array];
    UserData *myself = [[UserData alloc] init];
    myself.account = @"h";
    myself.password = @"h";
    [[UserInstance sharedInstance].users addObject:myself];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillAppear:) name:UIKeyboardWillShowNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillhide:) name:UIKeyboardWillHideNotification object:nil];
    self.users = [UserInstance sharedInstance].users;
}

- (void)setupUI {
    self.background = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"kaiji1"]];
    [self.view addSubview:self.background];
    [self.background mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    
    self.logo = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"login_logo"]];
    [self.view addSubview:self.logo];
    [self.logo mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.height.width.mas_equalTo(150);
        make.top.equalTo(self.view).offset(120);
    }];
    
    self.share = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"actionbar"]];
    [self.view addSubview:self.share];
    [self.share mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.logo).offset(-8);
        make.centerX.equalTo(self.view);
        make.top.equalTo(self.logo.mas_bottom);
        make.height.mas_equalTo(85);
    }];
    
    
//第一行输入行
    
    
    self.userAccount = [[UIView alloc] init];
    self.userAccount.backgroundColor = [UIColor whiteColor];
    self.userAccount.clipsToBounds = YES;
    self.userAccount.layer.cornerRadius = 4;
    [self.view addSubview:self.userAccount];
    [self.userAccount mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.left.equalTo(self.view).offset(40);
        make.top.equalTo(self.share.mas_bottom).offset(30);
        make.height.mas_equalTo(56);
    }];
    
    UIImageView *userPic = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"user_img"]];
    [self.userAccount addSubview:userPic];
    [userPic mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.userAccount);
        make.top.equalTo(self.userAccount).offset(6);
        make.left.equalTo(self.userAccount).offset(6);
        make.width.equalTo(self.userAccount.mas_height).offset(-12);
    }];
    
    UIImageView *line1 = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"line"]];
    [self.userAccount addSubview:line1];
    [line1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(userPic.mas_right).offset(5);
        make.top.equalTo(self.userAccount).offset(6);
        make.centerY.equalTo(self.userAccount);
        make.width.mas_equalTo(2);
    }];
    
//第二行
    
    self.passWord = [[UIView alloc] init];
    self.passWord.backgroundColor = [UIColor whiteColor];
    self.passWord.clipsToBounds = YES;
    self.passWord.layer.cornerRadius = 4;
    [self.view addSubview:self.passWord];
    [self.passWord mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.left.equalTo(self.view).offset(40);
        make.top.equalTo(self.userAccount.mas_bottom).offset(16);
        make.height.mas_equalTo(56);
    }];
    
    UIImageView *passPic = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"pass_img"]];
    [self.passWord addSubview:passPic];
    [passPic mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.passWord);
        make.top.equalTo(self.passWord).offset(6);
        make.left.equalTo(self.passWord).offset(6);
        make.width.equalTo(self.passWord.mas_height).offset(-12);
    }];
    
    UIImageView *line2 = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"line"]];
    [self.passWord addSubview:line2];
    [line2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(passPic.mas_right).offset(5);
        make.top.equalTo(self.passWord).offset(6);
        make.centerY.equalTo(self.passWord);
        make.width.mas_equalTo(2);
    }];
    
//
    
    self.loginBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    self.loginBtn.clipsToBounds = YES;
    self.loginBtn.layer.cornerRadius = 12;
    self.loginBtn.layer.borderWidth = 1.4;
    self.loginBtn.layer.borderColor = [UIColor whiteColor].CGColor;
    [self.loginBtn setTitle:@"登陆" forState:UIControlStateNormal];
    [self.loginBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    self.loginBtn.titleLabel.font = [UIFont systemFontOfSize:23];
    [self.loginBtn addTarget:self action:@selector(checkoutToLogin) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.loginBtn];
    [self.loginBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.passWord.mas_bottom).offset(36);
        make.height.mas_equalTo(48);
        make.right.equalTo(self.view.mas_centerX).offset(-12);
        make.width.mas_equalTo(116);
    }];
    
    self.registerBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    self.registerBtn.clipsToBounds = YES;
    self.registerBtn.layer.cornerRadius = 12;
    self.registerBtn.layer.borderWidth = 1.4;
    self.registerBtn.layer.borderColor = [UIColor whiteColor].CGColor;
    [self.registerBtn setTitle:@"注册" forState:UIControlStateNormal];
    [self.registerBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    self.registerBtn.titleLabel.font = [UIFont systemFontOfSize:23];
    [self.registerBtn addTarget:self action:@selector(checkoutToRegister) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.registerBtn];
    [self.registerBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.passWord.mas_bottom).offset(36);
        make.height.mas_equalTo(48);
        make.left.equalTo(self.view.mas_centerX).offset(12);
        make.width.mas_equalTo(116);
    }];
    
    self.autoBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    [self.autoBtn setImage:[UIImage imageNamed:@"checkbox_unchecked"] forState:UIControlStateNormal];
    self.autoBtn.tag = 101;
    [self.autoBtn addTarget:self action:@selector(autoCheckout) forControlEvents:UIControlEventTouchUpInside];
    
    [self.view addSubview:self.autoBtn];
    [self.autoBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.userAccount);
        make.top.equalTo(self.loginBtn.mas_bottom).offset(12);
        make.height.width.mas_equalTo(20);
    }];
    
    UILabel *autoLogin = [[UILabel alloc] init];
    autoLogin.text = @"自动登录";
    autoLogin.font = [UIFont systemFontOfSize:17 weight:UIFontWeightRegular];
    autoLogin.textColor = [UIColor systemBlueColor];
    [self.view addSubview:autoLogin];
    [autoLogin mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.autoBtn);
        make.left.equalTo(self.autoBtn.mas_right).offset(2);
    }];
    
    self.accountField = [[UITextField alloc] init];
    self.accountField.borderStyle = UITextBorderStyleNone;
    self.accountField.clearButtonMode = UITextFieldViewModeWhileEditing;
    self.accountField.keyboardType = UIKeyboardTypeEmailAddress;
    self.accountField.returnKeyType = UIReturnKeyDone;
    self.accountField.delegate = self;
    [self.userAccount addSubview:self.accountField];
    [self.accountField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(line1).offset(16);
        make.right.equalTo(self.userAccount).offset(-4);
        make.centerY.equalTo(self.userAccount);
        make.top.equalTo(self.userAccount).offset(4);
    }];
    
    self.passwordField = [[UITextField alloc] init];
    self.passwordField.borderStyle = UITextBorderStyleNone;
    self.passwordField.clearButtonMode = UITextFieldViewModeWhileEditing;
    self.passwordField.keyboardType = UIKeyboardTypeEmailAddress;
    self.passwordField.returnKeyType = UIReturnKeyDone;
    self.passwordField.delegate = self;
    self.passwordField.secureTextEntry = YES;
    [self.passWord addSubview:self.passwordField];
    [self.passwordField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(line2).offset(16);
        make.right.equalTo(self.passWord).offset(-4);
        make.centerY.equalTo(self.passWord);
        make.top.equalTo(self.passWord).offset(4);
    }];
}

- (void)autoCheckout {
    self.autoBtn.tag == 101 ? (self.autoBtn.tag = 102) : (self.autoBtn.tag = 101);
    [self.autoBtn setImage:[UIImage imageNamed:(self.autoBtn.tag == 101 ? @"checkbox_unchecked" : @"checkbox_checked")] forState:UIControlStateNormal];
}


- (void)checkoutToRegister {
    [self.view endEditing:YES];
    RegisterToRegisterViewController *registerVC = [[RegisterToRegisterViewController alloc] init];
    registerVC.delegate = self;
    [self.navigationController pushViewController:registerVC animated:YES];
}

- (void)checkoutToLogin {
    [self.view endEditing:YES];
    
    if (![self confirmCin]) {
        return;
    }
    NSString *currAcc = self.accountField.text;
    NSString *currPcc = self.passwordField.text;
    
    for (NSInteger i = 0; i < self.users.count; i++) {
        UserData *data = self.users[i];
        if ([data.account isEqualToString:currAcc] && [data.password isEqualToString:currPcc]) {
            UserInstance *userInstance = [UserInstance sharedInstance];
            userInstance.account = currAcc;
            userInstance.password = currPcc;
            UIWindow *window = self.view.window;
            window.rootViewController = [self setupTabBar];
            return;
        }
    }
    
    UIAlertController *alertController = [UIAlertController alertControllerWithTitle:@"抱歉" message:@"您的账号或密码错误，请核对或注册新账号" preferredStyle:UIAlertControllerStyleAlert];
    UIAlertAction *act = [UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleCancel handler:nil];
    [alertController addAction:act];
    [self presentViewController:alertController animated:YES completion:nil];
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [self.view endEditing:YES];
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    [self.view endEditing:YES];
    return YES;
}

- (void)keyboardWillAppear:(NSNotification *)noti {
    NSTimeInterval duration = [noti.userInfo[UIKeyboardAnimationDurationUserInfoKey] doubleValue];
    
    [UIView animateWithDuration:duration animations:^{
        self.view.bounds = CGRectMake(0, 100, self.view.bounds.size.width, self.view.bounds.size.height);
    }];
}

- (void)keyboardWillhide:(NSNotification *)noti {
    NSTimeInterval duration = [noti.userInfo[UIKeyboardAnimationDurationUserInfoKey] doubleValue];
    
    [UIView animateWithDuration:duration animations:^{
        self.view.bounds = CGRectMake(0, 0, self.view.bounds.size.width, self.view.bounds.size.height);
    }];
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self.view endEditing:YES];
}

- (void)createNewDataWithAccount:(NSString *)account andPassword:(NSString *)password {
    UserData *user = [[UserData alloc] init];
    user.account = account;
    user.password = password;
    UserInstance *instance = [UserInstance sharedInstance];
    [instance.users addObject:user];
    self.users = instance.users;
}

- (BOOL)confirmCin {
    if (![self.accountField.text isEqualToString:@""] && ![self.passwordField.text isEqualToString:@""]) {
        return YES;
    }
    UIAlertController *alertControl = [UIAlertController alertControllerWithTitle:@"抱歉" message:@"输入行不能为空" preferredStyle:UIAlertControllerStyleAlert];
    UIAlertAction *act = [UIAlertAction actionWithTitle:@"确认" style:UIAlertActionStyleCancel handler:nil];
    [alertControl addAction:act];
    [self presentViewController:alertControl animated:YES completion:nil];
    return NO;
}

- (UITabBarController *)setupTabBar {
    UINavigationController *home = [[UINavigationController alloc] initWithRootViewController:[[HomeViewController alloc] init]];
    home.tabBarItem = [[UITabBarItem alloc] initWithTitle:nil image:[UIImage systemImageNamed:@"house"] selectedImage:[UIImage systemImageNamed:@"house.fill"]];
    
    UINavigationController *search = [[UINavigationController alloc] initWithRootViewController:[[SearchViewController alloc] init]];
    search.tabBarItem = [[UITabBarItem alloc] initWithTitle:nil image:[UIImage systemImageNamed:@"magnifyingglass"] selectedImage:[UIImage systemImageNamed:@"magnifyingglass"]];
    
    UINavigationController *passage = [[UINavigationController alloc] initWithRootViewController:[[PassageViewController alloc] init]];
    passage.tabBarItem = [[UITabBarItem alloc] initWithTitle:nil image:[UIImage systemImageNamed:@"square.and.pencil"] selectedImage:[UIImage systemImageNamed:@"square.and.pencil.fill"]];
      
    UINavigationController *activity = [[UINavigationController alloc] initWithRootViewController:[[ActivityViewController alloc] init]];
    activity.tabBarItem = [[UITabBarItem alloc] initWithTitle:nil image:[UIImage systemImageNamed:@"trophy"] selectedImage:[UIImage systemImageNamed:@"trophy.fill"]];
    
    UINavigationController *profile = [[UINavigationController alloc] initWithRootViewController:[[ProfileViewController alloc] init]];
    profile.tabBarItem = [[UITabBarItem alloc] initWithTitle:nil image:[UIImage systemImageNamed:@"person.circle"] selectedImage:[UIImage systemImageNamed:@"person.circle.fill"]];
    
    UITabBarController *tabBar = [[UITabBarController alloc] init];
    tabBar.viewControllers = @[home, search, passage, activity, profile];
    
    return tabBar;
}

@end
