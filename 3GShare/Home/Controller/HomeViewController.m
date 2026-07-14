//
//  HomeViewController.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/7.
//

#import "HomeViewController.h"
#import "SharePassageModel.h"
#import <Masonry/Masonry.h>
#import "SharePassageModelTableViewCell.h"
#import "DetailSharePassageViewController.h"

@interface HomeViewController () <UITableViewDelegate, UITableViewDataSource, UIScrollViewDelegate>
@property (nonatomic, strong) NSMutableArray *section;
@property (nonatomic, strong) UIView *contentView;
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic, strong) UIPageControl *pageControl;
@end

@implementation HomeViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupNavBar];
    [self setupData];
    [self setupTableView];
    [self startTimer];
}

- (void)setupTableView {
    self.tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleGrouped];
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    self.tableView.showsVerticalScrollIndicator = NO;
    self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.tableView.sectionHeaderTopPadding = 0;
    self.tableView.tableHeaderView = [self setupScrollView];
    [self.tableView registerClass:[SharePassageModelTableViewCell class] forCellReuseIdentifier:@"cell"];
    [self.view addSubview:self.tableView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(8);
        make.right.equalTo(self.view).offset(-8);
        make.top.bottom.equalTo(self.view);
    }];
    
    self.pageControl = [[UIPageControl alloc] init];
    self.pageControl.numberOfPages = 4;
    self.pageControl.pageIndicatorTintColor = [UIColor secondaryLabelColor];
    self.pageControl.currentPageIndicatorTintColor = [UIColor whiteColor];
    self.pageControl.currentPage = 0;
    self.pageControl.userInteractionEnabled = NO;
    [self.view addSubview:self.pageControl];
    [self.pageControl mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.scrollView).offset(-8);
        make.centerX.equalTo(self.scrollView);
    }];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    SharePassageModelTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"cell" forIndexPath:indexPath];
    [cell configWithModel:self.section[indexPath.row]];
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.section.count;
}

- (UIView *)setupScrollView {
    NSArray *picture = @[
        @"main_img4",
        @"main_img1",
        @"main_img2",
        @"main_img3",
        @"main_img4",
        @"main_img1"
    ];
    self.scrollView = [[UIScrollView alloc] init];
    self.scrollView.showsHorizontalScrollIndicator = NO;
    self.scrollView.pagingEnabled = YES;
    self.scrollView.bounces = YES;
    self.scrollView.delegate = self;
    self.scrollView.clipsToBounds = YES;
    self.scrollView.layer.cornerRadius = 4;
    self.scrollView.frame = CGRectMake(8, 0, self.view.bounds.size.width - 16, 240);
    
    self.contentView = [[UIView alloc] init];
    [self.scrollView addSubview:self.contentView];
    [self.contentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.scrollView);
        make.height.equalTo(self.scrollView);
    }];
    
    UIImageView *prev = nil;
    for (NSInteger i = 0; i < picture.count; i++) {
        UIImageView *img = [[UIImageView alloc] initWithImage:[UIImage imageNamed:picture[i]]];
        [self.contentView addSubview:img];
        [img mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.bottom.equalTo(self.contentView);
            make.width.mas_equalTo(self.scrollView.bounds.size.width);
            if (prev == nil) {
                make.left.equalTo(self.contentView);
            } else if (i == picture.count - 1) {
                make.left.equalTo(prev.mas_right);
                make.right.equalTo(self.contentView);
            } else {
                make.left.equalTo(prev.mas_right);
            }
        }];
        prev = img;
    }
    return self.scrollView;
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (scrollView != self.scrollView) {
        return;
    }
    CGFloat currX = scrollView.contentOffset.x;
    CGFloat width = scrollView.bounds.size.width;
    
    if (currX <= 0) {
        [scrollView setContentOffset:CGPointMake(4 * width, 0) animated:NO];
    } else if (currX >= 5 * width) {
        [scrollView setContentOffset:CGPointMake(width, 0) animated:NO];
    }
    
    currX = scrollView.contentOffset.x;
    self.pageControl.currentPage = currX / width - 1;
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

- (void)setupNavBar {
    UINavigationBarAppearance *apperance = [[UINavigationBarAppearance alloc] init];
    apperance.backgroundImage = [[UIImage imageNamed:@"Bar"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    apperance.shadowImage = nil;
    apperance.shadowColor = nil;
    self.navigationController.navigationBar.standardAppearance = apperance;
    self.navigationController.navigationBar.scrollEdgeAppearance = apperance;
    self.view.backgroundColor = [UIColor secondarySystemBackgroundColor];
}

- (void)startTimer {
    if (self.timer) {
        return;
    }
    self.timer = [NSTimer timerWithTimeInterval:2 target:self selector:@selector(autoCheckout) userInfo:nil repeats:YES];
    [[NSRunLoop mainRunLoop] addTimer:self.timer forMode:NSRunLoopCommonModes];
}

- (void)autoCheckout {
    CGFloat currX = self.scrollView.contentOffset.x;
    CGFloat width = self.scrollView.bounds.size.width;
    [self.scrollView setContentOffset:CGPointMake(currX + width, 0) animated:YES];
}

- (void)scrollViewWillBeginDragging:(UIScrollView *)scrollView {
    if (scrollView != self.scrollView) {
        return;
    }
    [self.timer invalidate];
    self.timer = nil;
}

- (void)scrollViewDidEndDragging:(UIScrollView *)scrollView willDecelerate:(BOOL)decelerate {
    [self startTimer];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self startTimer];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self.timer invalidate];
    self.timer = nil;
}

- (void)viewDidLayoutSubviews {
    static BOOL jud = NO;
    if (jud == NO) {
        CGFloat width = self.scrollView.bounds.size.width;
        [self.scrollView setContentOffset:CGPointMake(width, 0) animated:NO];
        jud = YES;
    }
}
@end
