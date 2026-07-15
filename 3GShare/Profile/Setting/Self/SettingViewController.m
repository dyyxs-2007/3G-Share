//
//  SettingViewController.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/14.
//

#import "SettingViewController.h"
#import "ModifyViewController.h"
#import "ProfileInformationViewController.h"
#import "ProfileSettingViewController.h"
#import "OutMessegeCell.h"
#import <Masonry/Masonry.h>

@interface SettingViewController () <UITableViewDelegate, UITableViewDataSource>
@property (nonatomic, strong) NSMutableArray *messegeSettingSection;
@property (nonatomic, strong) ProfileSettingViewController *messegePaofileVC;
@property (nonatomic, strong) ProfileInformationViewController *informationVC;
@property (nonatomic, strong) NSArray *arr;
@property (nonatomic, strong) UITableView *tableView;
@end

@implementation SettingViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupData];
    [self setupBar];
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
    if (index == 0) {
        if (!self.informationVC) {
            self.informationVC = [[ProfileInformationViewController alloc] init];
        }
        [self.navigationController pushViewController:self.informationVC animated:YES];
    } else if (index == 1) {
        ModifyViewController *modifyVC = [[ModifyViewController alloc] init];
        [self.navigationController pushViewController:modifyVC animated:YES];
    } else if (index == 2) {
        if (!self.messegePaofileVC) {
            self.messegePaofileVC = [[ProfileSettingViewController alloc] init];
        }
        [self.messegePaofileVC configWithModel:self.messegeSettingSection];
        [self.navigationController pushViewController:self.messegePaofileVC animated:YES];
    } else if (index == 3) {
        UIAlertController *alertController = [UIAlertController alertControllerWithTitle:@"关于Share" message:@"3GShare1.0版本" preferredStyle:UIAlertControllerStyleAlert];
        UIAlertAction *act = [UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleCancel handler:nil];
        [alertController addAction:act];
        [self presentViewController:alertController animated:YES completion:nil];
    } else if (index == 4) {
        [self setupAlert];
    }
}

- (void)setupAlert {
    UIAlertController *alertController = [UIAlertController alertControllerWithTitle:nil message:@"缓存已清除" preferredStyle:UIAlertControllerStyleAlert];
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

- (void)setupData {
    self.arr = @[
        @"基本资料",
        @"修改密码",
        @"消息设置",
        @"关于Share",
        @"清除缓存"
    ];
}

- (void)setupBar {
    self.view.backgroundColor = [UIColor secondarySystemBackgroundColor];
    UIImage *img = [[UIImage imageNamed:@"back_img"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIGraphicsBeginImageContextWithOptions(CGSizeMake(24, 24), NO, 0);
    [img drawInRect:CGRectMake(0, 0, 24, 24)];
    UIImage *resized = [UIGraphicsGetImageFromCurrentImageContext() imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIGraphicsEndImageContext();

    UIBarButtonItem *item = [[UIBarButtonItem alloc] initWithImage:resized style:UIBarButtonItemStylePlain target:self action:@selector(back)];
    UIBarButtonItem *upData = [[UIBarButtonItem alloc] initWithTitle:@"设置" style:UIBarButtonItemStylePlain target:nil action:nil];
    upData.tintColor = [UIColor whiteColor];
    [upData setTitleTextAttributes:@{
        NSFontAttributeName : [UIFont systemFontOfSize:20 weight:UIFontWeightRegular]
    } forState:UIControlStateNormal];
    self.navigationItem.leftBarButtonItems = @[item, upData];
}

- (void)back {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)configWithModel:(NSMutableArray *)section {
    self.messegeSettingSection = section;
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
