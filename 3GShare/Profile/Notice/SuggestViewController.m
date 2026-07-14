//
//  SuggestViewController.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/14.
//

#import "SuggestViewController.h"
#import "SharePassageModel.h"
#import "SharePassageModelTableViewCell.h"
#import "DetailSharePassageViewController.h"
#import <Masonry/Masonry.h>

@interface SuggestViewController () <UITableViewDelegate, UITableViewDataSource>
@property (nonatomic, strong) NSMutableArray *section;
@property (nonatomic, strong) UITableView *tableView;
@end

@implementation SuggestViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupData];
    [self setupBar];
    [self setupUI];
}


- (void)setupUI {
    self.tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    self.tableView.showsVerticalScrollIndicator = NO;
    self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.tableView.sectionHeaderTopPadding = 0;
    [self.tableView registerClass:[SharePassageModelTableViewCell class] forCellReuseIdentifier:@"cell"];
    [self.view addSubview:self.tableView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(8);
        make.centerX.equalTo(self.view);
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop);
        make.bottom.equalTo(self.view.mas_bottom);
    }];
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 160;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    SharePassageModel *model = self.section[indexPath.row];
    model.eye++;
    [tableView reloadRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationNone];
    DetailSharePassageViewController *detail = [[DetailSharePassageViewController alloc] init];
    [detail configWithModel:model];
    detail.pressedHeart = ^{
        [tableView reloadRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationNone];
    };
    [self.navigationController pushViewController:detail animated:YES];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    SharePassageModelTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"cell" forIndexPath:indexPath];
    [cell configWithModel:self.section[indexPath.row]];
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.section.count;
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

- (void)setupData {
    self.section = [NSMutableArray array];
    NSArray *picture = @[
        @"list_img1",
        @"list_img2",
        @"list_img3",
        @"list_img4"
    ];
    NSArray *title = @[
        @"假日",
        @"国外画册欣赏",
        @"collection扁平设计",
        @"板式整理术:高效解决多风格要求"
    ];
    NSArray *author = @[
        @"share小白",
        @"share小王",
        @"小荣",
        @"小雨"
    ];
    NSArray *time = @[
        @"15分钟前",
        @"16分钟前",
        @"17分钟前",
        @"1小时前"
    ];
    NSArray *desc = @[
        @"原创-插画-练习习作",
        @"平面设计-画册设计",
        @"平面设计-海报设计",
        @"多风格设计-版式整理"
    ];
    NSArray *heart = @[
        @102,
        @102,
        @45,
        @77
    ];
    NSArray *eye = @[
        @26,
        @37,
        @79,
        @66
    ];
    NSArray *other = @[
        @20,
        @17,
        @33,
        @43
    ];
    for (int i = 0; i < picture.count; i++) {
        SharePassageModel *model = [[SharePassageModel alloc] init];
        model.picture = picture[i];
        model.title = title[i];
        model.author = author[i];
        model.time = time[i];
        model.desc = desc[i];
        model.heart = [heart[i] intValue];
        model.eye = [eye[i] intValue];
        model.other = [other[i] intValue];
        model.isHeart = NO;
        [self.section addObject:model];
    }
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
