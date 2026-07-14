//
//  SearchResultViewController.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/11.
//

#import "SearchResultViewController.h"
#import "SharePassageModelTableViewCell.h"
#import "SharePassageModel.h"
#import <Masonry/Masonry.h>
#import "SharePassageModel.h"
#import "DetailSharePassageViewController.h"

@interface SearchResultViewController () <UISearchBarDelegate, UITableViewDelegate, UITableViewDataSource>
@property (nonatomic, strong) UISearchBar *searchBar;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *data;
@end

@implementation SearchResultViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupBack];
    [self setupData];
    if ([self.placeHolder isEqualToString:@"大白"]) {
        [self setupBigBai];
    } else {
        [self setupNULL];
    }
}

- (void)setupBack {
    self.view.backgroundColor = [UIColor systemBackgroundColor];
    self.searchBar = [[UISearchBar alloc] init];
    self.searchBar.placeholder = self.placeHolder;
    self.searchBar.returnKeyType = UIReturnKeySearch;
    self.searchBar.searchBarStyle = UISearchBarStyleMinimal;
    self.searchBar.delegate = self;
    [self.view addSubview:self.searchBar];
    [self.searchBar mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop);
        make.left.equalTo(self.view).offset(8);
        make.centerX.equalTo(self.view);
    }];
}

- (void)setupBigBai {
    self.tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleGrouped];
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    self.tableView.backgroundColor = [UIColor clearColor];
    self.tableView.showsVerticalScrollIndicator = NO;
    self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [self.tableView registerClass:[SharePassageModelTableViewCell class] forCellReuseIdentifier:@"bai"];
    [self.view addSubview:self.tableView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.searchBar.mas_bottom);
        make.left.equalTo(self.view).offset(8);
        make.centerX.equalTo(self.view);
        make.bottom.equalTo(self.view);
    }];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    SharePassageModel *model = self.data[indexPath.row];
    model.eye++;
    [tableView reloadRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationNone];
    DetailSharePassageViewController *detail = [[DetailSharePassageViewController alloc] init];
    [detail configWithModel:model];
    detail.pressedHeart = ^{
        [tableView reloadRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationNone];
    };
    [self.navigationController pushViewController:detail animated:YES];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.data.count;
}

- (void)setupNULL {
    UILabel *up = [[UILabel alloc] init];
    UILabel *down = [[UILabel alloc] init];
    UIFont *font = [UIFont systemFontOfSize:13 weight:UILegibilityWeightRegular];
    up.font = font;
    down.font = font;
    up.textColor = [UIColor systemGray2Color];
    down.textColor = [UIColor systemGray2Color];
    up.text = @"暂无相关结果";
    down.text = @"你可尝试更换搜索词";
    [self.view addSubview:up];
    [self.view addSubview:down];
    [up mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.centerY.equalTo(self.view).offset(-8);
    }];
    [down mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(up.mas_bottom).offset(4);
        make.centerX.equalTo(self.view);
    }];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    SharePassageModelTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"bai" forIndexPath:indexPath];
    [cell configWithModel:self.data[indexPath.row]];
    return cell;
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self.tabBarController setTabBarHidden:YES];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self.tabBarController setTabBarHidden:NO];
}

- (void)setupData {
    self.data = [NSMutableArray array];
    NSArray *picture = @[
        @"BigBai1",
        @"BigBai2",
    ];
    NSArray *title = @[
        @"每个人都需要一个大白",
        @"超能🦌战队",
    ];
    NSArray *author = @[
        @"share小白",
        @"小玉",
    ];
    NSArray *time = @[
        @"一个月前",
        @"16分钟前",
    ];
    NSArray *desc = @[
        @"原创作品-摄影",
        @"原创作品-UI",
    ];
    NSArray *heart = @[
        @172,
        @192,
    ];
    NSArray *eye = @[
        @77,
        @104,
    ];
    NSArray *other = @[
        @28,
        @45,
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
        [self.data addObject:model];
    }
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 160;
}

- (void)searchBarSearchButtonClicked:(UISearchBar *)searchBar {
    if ([self.delegate respondsToSelector:@selector(reSearchWithHolder:)]) {
        [self.delegate reSearchWithHolder:searchBar.text];
    }
}

@end
