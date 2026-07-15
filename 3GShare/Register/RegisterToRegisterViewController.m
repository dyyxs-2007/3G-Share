//
//  RegisterToRegisterViewController.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/4.
//

#import "RegisterToRegisterViewController.h"
#import <Masonry/Masonry.h>
#import "UserData.h"
#import "UserInstance.h"

@interface RegisterToRegisterViewController () <UITextFieldDelegate>
@property (nonatomic, strong) UIImageView *background;
@property (nonatomic, strong) UIImageView *logo;
@property (nonatomic, strong) UIImageView *share;
@property (nonatomic, strong) UIView *email;
@property (nonatomic, strong) UIView *userAccount;
@property (nonatomic, strong) UIView *passWord;
@property (nonatomic, strong) UIButton *confirm;

@property (nonatomic, strong) UITextField *emailField;
@property (nonatomic, strong) UITextField *accountField;
@property (nonatomic, strong) UITextField *passwordField;
@end

@implementation RegisterToRegisterViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillAppear:) name:UIKeyboardWillShowNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillhide:) name:UIKeyboardWillHideNotification object:nil];
    [self setupUI];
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
    
//一
    self.email = [[UIView alloc] init];
    self.email.backgroundColor = [UIColor whiteColor];
    self.email.clipsToBounds = YES;
    self.email.layer.cornerRadius = 4;
    [self.view addSubview:self.email];
    [self.email mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.left.equalTo(self.view).offset(40);
        make.top.equalTo(self.share.mas_bottom).offset(20);
        make.height.mas_equalTo(56);
    }];
    UIImageView *emailPic = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"email_img"]];
    [self.email addSubview:emailPic];
    [emailPic mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.email);
        make.top.equalTo(self.email).offset(6);
        make.left.equalTo(self.email).offset(6);
        make.width.equalTo(self.email.mas_height).offset(-12);
    }];
    UIImageView *line3 = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"line"]];
    [self.email addSubview:line3];
    [line3 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(emailPic.mas_right).offset(5);
        make.top.equalTo(self.email).offset(6);
        make.centerY.equalTo(self.email);
        make.width.mas_equalTo(2);
    }];
//二
    self.userAccount = [[UIView alloc] init];
    self.userAccount.backgroundColor = [UIColor whiteColor];
    self.userAccount.clipsToBounds = YES;
    self.userAccount.layer.cornerRadius = 4;
    [self.view addSubview:self.userAccount];
    [self.userAccount mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.left.equalTo(self.view).offset(40);
        make.top.equalTo(self.email.mas_bottom).offset(16);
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
    self.confirm = [UIButton buttonWithType:UIButtonTypeSystem];
    self.confirm.clipsToBounds = YES;
    self.confirm.layer.cornerRadius = 12;
    self.confirm.layer.borderWidth = 1.4;
    self.confirm.layer.borderColor = [UIColor whiteColor].CGColor;
    [self.confirm setTitle:@"确认注册" forState:UIControlStateNormal];
    [self.confirm setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    self.confirm.titleLabel.font = [UIFont systemFontOfSize:23];
    [self.confirm addTarget:self action:@selector(confirmRegister) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.confirm];
    [self.confirm mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.top.equalTo(self.passWord.mas_bottom).offset(60);
        make.height.mas_equalTo(48);
        make.width.mas_equalTo(168);
    }];
    
//textField
    self.emailField = [[UITextField alloc] init];
    self.emailField.borderStyle = UITextBorderStyleNone;
    self.emailField.clearButtonMode = UITextFieldViewModeWhileEditing;
    self.emailField.keyboardType = UIKeyboardTypeEmailAddress;
    self.emailField.returnKeyType = UIReturnKeyDone;
    self.emailField.delegate = self;
    [self.email addSubview:self.emailField];
    [self.emailField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(line3).offset(16);
        make.right.equalTo(self.email).offset(-4);
        make.centerY.equalTo(self.email);
        make.top.equalTo(self.email).offset(4);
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

- (void)confirmRegister {
    [self.view endEditing:YES];
    if (![self confirmCin]) {
        return;
    }
    UIAlertController *alertControl = [UIAlertController alertControllerWithTitle:@"提示" message:@"确认注册吗?" preferredStyle:UIAlertControllerStyleAlert];
    __weak typeof(self) weakSelf = self;
    UIAlertAction *act = [UIAlertAction actionWithTitle:@"确认" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
        if ([weakSelf.delegate respondsToSelector:@selector(createNewDataWithAccount:andPassword:)]) {
            [weakSelf.delegate createNewDataWithAccount:self.accountField.text andPassword:self.passwordField.text];
        }
        [weakSelf.navigationController popViewControllerAnimated:YES];
    }];
    UIAlertAction *cancle = [UIAlertAction actionWithTitle:@"取消" style:UIAlertActionStyleCancel handler:^(UIAlertAction * _Nonnull action) {
        return;
    }];
    [alertControl addAction:act];
    [alertControl addAction:cancle];
    [self presentViewController:alertControl animated:YES completion:nil];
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
        self.view.bounds = CGRectMake(0, 180, self.view.bounds.size.width, self.view.bounds.size.height);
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

#pragma mark- 校验输入

- (BOOL)confirmCin {
    UserInstance *instance = [UserInstance sharedInstance];
    NSMutableArray *arr = instance.users;
    for (int i = 0; i < arr.count; i++) {
        UserData *data = arr[i];
        if ([data.account isEqualToString:self.accountField.text]) {
            UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:@"账号已被注册" preferredStyle:UIAlertControllerStyleAlert];
            [self presentViewController:alert animated:YES completion:nil];
            __weak typeof(self) weakSelf = self;
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.7 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [weakSelf dismissViewControllerAnimated:YES completion:nil];
            });
            return NO;
        }
    }
    if (![self checkEmail]) {
        UIAlertController *alertControl = [UIAlertController alertControllerWithTitle:@"抱歉" message:@"您的邮箱格式不正确" preferredStyle:UIAlertControllerStyleAlert];
        UIAlertAction *act = [UIAlertAction actionWithTitle:@"确认" style:UIAlertActionStyleCancel handler:nil];
        [alertControl addAction:act];
        [self presentViewController:alertControl animated:YES completion:nil];
    }
    if (![self.emailField.text isEqualToString:@""] && ![self.accountField.text isEqualToString:@""] && ![self.passwordField.text isEqualToString:@""]) {
        return YES;
    }
    UIAlertController *alertControl = [UIAlertController alertControllerWithTitle:@"抱歉" message:@"输入行不能为空" preferredStyle:UIAlertControllerStyleAlert];
    UIAlertAction *act = [UIAlertAction actionWithTitle:@"确认" style:UIAlertActionStyleCancel handler:nil];
    [alertControl addAction:act];
    [self presentViewController:alertControl animated:YES completion:nil];
    return NO;
}

- (BOOL)checkEmail {
    NSString *email = self.emailField.text;
    
    NSString *regex = @"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$";
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"SELF MATCHES %@", regex];
    
    return [predicate evaluateWithObject:email];
}

@end
