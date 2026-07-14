//
//  MessegeViewController.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/14.
//

#import "MessegeViewController.h"
#import "FollowFocusViewController.h"
#import "PersonTalkingViewController.h"
#import "OutMessegeCell.h"
#import <Masonry/Masonry.h>

@interface MessegeViewController () <UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, strong) NSArray *arr;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) FollowFocusViewController *followVC;
@property (nonatomic, strong) PersonTalkingViewController *PTVC;
@end

@implementation MessegeViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupBar];
    [self setupData];
    [self setupUI];
}

- (void)setupUI {
    self.tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleInsetGrouped];
    self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    self.tableView.showsVerticalScrollIndicator = NO;
    self.tableView.sectionHeaderTopPadding = 0;
    [self.tableView registerClass:[OutMessegeCell class] forCellReuseIdentifier:@"cell"];
    [self.view addSubview:self.tableView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.bottom.right.equalTo(self.view);
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop);
    }];
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 50;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.arr.count;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    NSInteger index = indexPath.row;
    if (index != 2 && index != 3) {
        [self setupAlert];
        return;
    }
    if (index == 2) {
        if (!self.followVC) {
            self.followVC = [[FollowFocusViewController alloc] init];
        }
        [self.navigationController pushViewController:self.followVC animated:YES];
    } else {
        if (!self.PTVC) {
            self.PTVC = [[PersonTalkingViewController alloc] init];
        }
        [self.navigationController pushViewController:self.PTVC animated:YES];
    }
}

- (void)setupAlert {
    UIAlertController *alertController = [UIAlertController alertControllerWithTitle:nil message:@"暂无更多" preferredStyle:UIAlertControllerStyleAlert];
    [self presentViewController:alertController animated:YES completion:nil];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.7 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self dismissViewControllerAnimated:YES completion:nil];
    });
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    OutMessegeCell *cell = [tableView dequeueReusableCellWithIdentifier:@"cell" forIndexPath:indexPath];
    [cell configWithModel:self.arr[indexPath.row]];
    return cell;
}

- (void)setupBar {
    self.view.backgroundColor = [UIColor secondarySystemBackgroundColor];
    UIImage *img = [[UIImage imageNamed:@"back_img"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIGraphicsBeginImageContextWithOptions(CGSizeMake(24, 24), NO, 0);
    [img drawInRect:CGRectMake(0, 0, 24, 24)];
    UIImage *resized = [UIGraphicsGetImageFromCurrentImageContext() imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIGraphicsEndImageContext();

    UIBarButtonItem *item = [[UIBarButtonItem alloc] initWithImage:resized style:UIBarButtonItemStylePlain target:self action:@selector(back)];
    UIBarButtonItem *upData = [[UIBarButtonItem alloc] initWithTitle:@"我的信息" style:UIBarButtonItemStylePlain target:nil action:nil];
    upData.tintColor = [UIColor whiteColor];
    [upData setTitleTextAttributes:@{
        NSFontAttributeName : [UIFont systemFontOfSize:20 weight:UIFontWeightRegular]
    } forState:UIControlStateNormal];
    self.navigationItem.leftBarButtonItems = @[item, upData];
}

- (void)back {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)setupData {
    self.arr = @[
        @"评论",
        @"推荐我的",
        @"新关注的",
        @"私信",
        @"活动通知"
    ];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self.tabBarController setTabBarHidden:YES];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self.tabBarController setTabBarHidden:NO];
}

@end
