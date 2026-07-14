//
//  BubbleViewController.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/14.
//

#import "BubbleViewController.h"
#import "BubbleTableViewCell.h"
#import <Masonry/Masonry.h>
#import "BubbleModel.h"

@interface BubbleViewController () <UITableViewDelegate, UITableViewDataSource, UITextFieldDelegate>
@property (nonatomic, strong) TalkingPersonModel *model;
@property (nonatomic, strong) NSMutableArray *bubbles;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) UIView *card;
@property (nonatomic, strong) UIImageView *voice;
@property (nonatomic, strong) UITextField *textField;
@property (nonatomic, strong) UIButton *send;
@property (nonatomic, strong) UIView *sepa;
@property (nonatomic, assign) BOOL isSender;
@end

@implementation BubbleViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillAppear:) name:UIKeyboardWillShowNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillhide:) name:UIKeyboardWillHideNotification object:nil];
    [self setupData];
    [self setupBar];
    [self setupTableView];
    [self setupUI];
    [self setupGester];
}

- (void)setupTableView {
    self.tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.tableView.dataSource = self;
    self.tableView.delegate = self;
    self.tableView.backgroundColor = [UIColor systemGroupedBackgroundColor];
    self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.tableView.showsVerticalScrollIndicator = NO;
    self.tableView.tintColor = [UIColor systemBackgroundColor];
    self.tableView.keyboardDismissMode = UIScrollViewKeyboardDismissModeOnDrag;
    [self.tableView registerClass:[BubbleTableViewCell  class] forCellReuseIdentifier:@"cell"];
    [self.view addSubview:self.tableView];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
}

- (void)setupGester {
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tapped)];
    [self.view addGestureRecognizer:tap];
}

- (void)tapped {
    [self.view endEditing:YES];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.bubbles.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    BubbleTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"cell" forIndexPath:indexPath];
    [cell configWithModel:self.bubbles[indexPath.row]];
    return cell;
}

- (void)setupUI {
    self.card = [[UIView alloc] init];
    self.card.backgroundColor = [UIColor systemGray5Color];
    [self.view addSubview:self.card];
    [self.card mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.left.right.equalTo(self.view);
        make.height.mas_equalTo(80);
    }];
    UIView *sepa = [[UIView alloc] init];
    self.sepa = sepa;
    sepa.backgroundColor = [UIColor systemGray4Color];
    [self.view addSubview:sepa];
    [sepa mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(0.5);
        make.left.right.equalTo(self.view);
        make.bottom.equalTo(self.card.mas_top);
    }];
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.view);
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop);
        make.bottom.equalTo(sepa.mas_top);
    }];
    
    self.voice = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"wave.3.forward.circle"]];
    [self.card addSubview:self.voice];
    self.voice.tintColor = [UIColor labelColor];
    [self.voice mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.card).offset(12);
        make.top.equalTo(self.card).offset(12);
        make.height.width.mas_equalTo(30);
    }];
    self.textField = [[UITextField alloc] init];
    self.textField.keyboardType = UIKeyboardTypeDefault;
    self.textField.delegate = self;
    self.textField.backgroundColor = [UIColor whiteColor];
    self.textField.borderStyle = UITextBorderStyleNone;
    self.textField.layer.cornerRadius = 5;
    self.textField.clipsToBounds = YES;
    UIView *leftPaddingView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 10, 1)];
    self.textField.leftView = leftPaddingView;
    self.textField.leftViewMode = UITextFieldViewModeAlways;
    [self.card addSubview:self.textField];
    [self.textField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.voice.mas_right).offset(8);
        make.top.equalTo(self.card).offset(6);
        make.bottom.equalTo(self.voice).offset(6);
        make.right.equalTo(self.card).offset(-100);
    }];
    
    self.send = [UIButton buttonWithType:UIButtonTypeSystem];
    self.send.backgroundColor = [UIColor systemTealColor];
    [self.send setTitle:@"发送" forState:UIControlStateNormal];
    [self.send addTarget:self action:@selector(sendMessege) forControlEvents:UIControlEventTouchUpInside];
    self.send.layer.cornerRadius = 8;
    self.send.clipsToBounds = YES;
    self.send.tintColor = [UIColor whiteColor];
    self.send.titleLabel.font = [UIFont systemFontOfSize:17];
    [self.card addSubview:self.send];
    [self.send mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.textField.mas_right).offset(12);
        make.top.bottom.equalTo(self.textField);
        make.right.equalTo(self.card).offset(-16);
    }];
}

- (void)sendMessege {
    BubbleModel *model = [[BubbleModel alloc] init];
    model.photo = self.isSender ? @"HeadPicture" : self.model.photo;
    model.context = self.textField.text;
    if ([model.context isEqualToString:@""]) {
        model.context = @" ";
    }
    model.isSender = self.isSender;
    [self.bubbles addObject:model];
    self.isSender = !self.isSender;
    self.textField.text = @"";
    [self.tableView reloadData];
    self.reload();
    [self.tableView scrollToRowAtIndexPath:[NSIndexPath indexPathForRow:self.bubbles.count - 1 inSection:0] atScrollPosition:UITableViewScrollPositionBottom animated:YES];
}

- (void)configWithModel:(TalkingPersonModel *)model {
    self.model = model;
    self.bubbles = model.bubble;
}

- (void)setupBar {
    self.view.backgroundColor = [UIColor secondarySystemBackgroundColor];
    UIImage *img = [[UIImage imageNamed:@"back_img"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIGraphicsBeginImageContextWithOptions(CGSizeMake(24, 24), NO, 0);
    [img drawInRect:CGRectMake(0, 0, 24, 24)];
    UIImage *resized = [UIGraphicsGetImageFromCurrentImageContext() imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIGraphicsEndImageContext();

    UIBarButtonItem *item = [[UIBarButtonItem alloc] initWithImage:resized style:UIBarButtonItemStylePlain target:self action:@selector(back)];
    self.navigationItem.leftBarButtonItem = item;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = [NSString stringWithFormat:@"与%@对话", self.model.name];
    titleLabel.textColor = [UIColor whiteColor];
    titleLabel.font = [UIFont systemFontOfSize:20 weight:UIFontWeightRegular];
    [titleLabel sizeToFit];
    self.navigationItem.titleView = titleLabel;
}

- (void)keyboardWillAppear:(NSNotification *)noti {
    NSDictionary *info = noti.userInfo;
    CGRect keyboardFrame = [info[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    CGFloat keyboardH = keyboardFrame.size.height;
    self.view.transform = CGAffineTransformMakeTranslation(0, -(keyboardH - 24));
    
    CGFloat top = self.view.window.windowScene.statusBarManager.statusBarFrame.size.height + self.navigationController.navigationBar.frame.size.height;
    [self.tableView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.view);
        make.top.mas_equalTo(top + keyboardH - 24);
        make.height.mas_equalTo(keyboardH + 24);
    }];
}

- (void)keyboardWillhide:(NSNotification *)noti {
    self.view.transform = CGAffineTransformIdentity;
    CGFloat top = self.view.window.windowScene.statusBarManager.statusBarFrame.size.height + self.navigationController.navigationBar.frame.size.height;
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.view);
        make.top.mas_equalTo(top - 24);
        make.bottom.equalTo(self.sepa.mas_top);
    }];
}

- (void)back {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)setupData {
    if (0 == self.bubbles.count) {
        self.isSender = YES;
        return;
    }
    BubbleModel *model = [self.bubbles lastObject];
    self.isSender = !model.isSender;
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self.tabBarController setTabBarHidden:YES];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self.view endEditing:YES];
    [self.tabBarController setTabBarHidden:NO];
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}


@end
