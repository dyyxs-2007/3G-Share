//
//  UpDataViewController.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/14.
//

#import "UpDataViewController.h"
#import "SharePassageModel.h"
#import "SharePassageModelTableViewCell.h"
#import "DetailSharePassageViewController.h"
#import <Masonry/Masonry.h>


@interface UpDataViewController () <UIScrollViewDelegate, UITableViewDelegate, UITableViewDataSource>
@property (nonatomic, strong) UISegmentedControl *segmentControl;
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UIView *contentView;
@property (nonatomic, strong) NSMutableArray *section;
@property (nonatomic, strong) UITableView *table1;
@property (nonatomic, strong) UITableView *table2;
@property (nonatomic, strong) UITableView *table3;
@property (nonatomic, strong) NSMutableArray *data1;
@property (nonatomic, strong) NSMutableArray *data2;
@end

@implementation UpDataViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupBar];
    [self setupData];
    [self setupUI];
}

- (void)setupUI {
    self.segmentControl = [[UISegmentedControl alloc] initWithItems:@[@"上传时间", @"推荐最多", @"分享最多"]];
    [self.view addSubview:self.segmentControl];
    self.segmentControl.backgroundColor = [UIColor systemGray4Color];
    self.segmentControl.selectedSegmentIndex = 0;
    [self.segmentControl addTarget:self action:@selector(respondsSegmentControl) forControlEvents:UIControlEventValueChanged];
    [self.segmentControl setTitleTextAttributes:@{
        NSForegroundColorAttributeName : [UIColor whiteColor],
        NSFontAttributeName : [UIFont systemFontOfSize:23 weight:UIFontWeightRegular]
    } forState:UIControlStateNormal];
    [self.segmentControl setTitleTextAttributes:@{
        NSForegroundColorAttributeName : [UIColor systemGray3Color],
        NSFontAttributeName : [UIFont systemFontOfSize:23 weight:UIFontWeightRegular]
    } forState:UIControlStateSelected];
    [self.segmentControl mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.view);
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop);
        make.height.mas_equalTo(40);
    }];
    
    
    self.scrollView = [[UIScrollView alloc] init];
    self.scrollView.delegate = self;
    self.scrollView.showsHorizontalScrollIndicator = NO;
    self.scrollView.pagingEnabled = YES;
    self.scrollView.bounces = NO;
    [self.view addSubview:self.scrollView];
    [self.scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.segmentControl.mas_bottom);
        make.left.right.equalTo(self.view);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
    }];
    self.contentView = [[UIView alloc] init];
    [self.scrollView addSubview:self.contentView];
    [self.contentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.scrollView);
        make.height.equalTo(self.scrollView);
    }];
    CGFloat width = self.view.bounds.size.width;
    UITableView *prev = nil;
    for (int i = 0; i < 3; i++) {
        UITableView *tableview = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
        tableview.delegate = self;
        tableview.dataSource = self;
        tableview.showsVerticalScrollIndicator = NO;
        tableview.separatorStyle = UITableViewCellSeparatorStyleNone;
        [tableview registerClass:[SharePassageModelTableViewCell class] forCellReuseIdentifier:@"cell"];
        if (i == 0) {
            self.table1 = tableview;
        } else if (i == 1) {
            self.table2 = tableview;
        } else {
            self.table3 = tableview;
        }
        [self.contentView addSubview:tableview];
        [tableview mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.bottom.equalTo(self.contentView);
            make.width.mas_equalTo(width);
            if (i == 0) {
                make.left.equalTo(self.contentView);
            } else if (i == 1) {
                make.left.equalTo(prev.mas_right);
            } else {
                make.left.equalTo(prev.mas_right);
                make.right.equalTo(self.contentView);
            }
        }];
        prev = tableview;
    }
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (tableView == self.table1) {
        return self.data1.count;
    } else if (tableView == self.table2) {
        return self.data2.count;
    } else {
        return self.section.count;
    }
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 160;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    NSMutableArray *arr;
    if (tableView == self.table1) {
        arr = self.data1;
    } else if (tableView == self.table2) {
        arr = self.data2;
    } else {
        arr = self.section;
    }
    SharePassageModelTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"cell" forIndexPath:indexPath];
    [cell configWithModel:arr[indexPath.row]];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    NSMutableArray *arr;
    if (tableView == self.table1) {
        arr = self.data1;
    } else if (tableView == self.table2) {
        arr = self.data2;
    } else {
        arr = self.section;
    }
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    DetailSharePassageViewController *detail = [[DetailSharePassageViewController alloc] init];
    [detail configWithModel:arr[indexPath.row]];
    detail.pressedHeart = ^{
        [tableView reloadRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationNone];
    };
    [self.navigationController pushViewController:detail animated:YES];
}


- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (scrollView != self.scrollView) {
        return;
    }
    CGFloat width = self.view.bounds.size.width;
    CGFloat currX = scrollView.contentOffset.x;
    
    NSInteger index = (currX + width / 2 ) / width;
    self.segmentControl.selectedSegmentIndex = index;
}

- (void)respondsSegmentControl {
    NSInteger index = self.segmentControl.selectedSegmentIndex;
    CGFloat width = self.view.bounds.size.width;
    
    [self.scrollView setContentOffset:CGPointMake(index * width, 0) animated:NO];
}

- (void)setupBar {
    self.view.backgroundColor = [UIColor secondarySystemBackgroundColor];
    UIImage *img = [[UIImage imageNamed:@"back_img"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIGraphicsBeginImageContextWithOptions(CGSizeMake(24, 24), NO, 0);
    [img drawInRect:CGRectMake(0, 0, 24, 24)];
    UIImage *resized = [UIGraphicsGetImageFromCurrentImageContext() imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIGraphicsEndImageContext();

    UIBarButtonItem *item = [[UIBarButtonItem alloc] initWithImage:resized style:UIBarButtonItemStylePlain target:self action:@selector(back)];
    UIBarButtonItem *upData = [[UIBarButtonItem alloc] initWithTitle:@"我的上传" style:UIBarButtonItemStylePlain target:nil action:nil];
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
    self.data1 = [NSMutableArray array];
    self.data2 = [NSMutableArray array];
    NSArray *picture = @[
        @"list_img1",
        @"list_img2",
        @"list_img3",
        @"list_img4",
        @"note_img1",
        @"note_img2",
        @"note_img3",
        @"note_img4"
    ];
    NSArray *title = @[
        @"假日",
        @"国外画册欣赏",
        @"collection扁平设计",
        @"板式整理术:高效解决多风格要求",
        @"关于设计反馈五件事",
        @"用户设计PK",
        @"字体故事",
        @"版式整理术"
    ];
    NSArray *author = @[
        @"share小白",
        @"share小王",
        @"小荣",
        @"小雨",
        @"share小风",
        @"share小叶",
        @"share欣欣",
        @"梦梦"
    ];
    NSArray *time = @[
        @"15分钟前",
        @"16分钟前",
        @"17分钟前",
        @"1小时前",
        @"32分钟前",
        @"2小时前",
        @"一天前",
        @"10小时前"
    ];
    NSArray *desc = @[
        @"原创-插画-练习习作",
        @"平面设计-画册设计",
        @"平面设计-海报设计",
        @"多风格设计-版式整理",
        @"设计文章-原创-理论",
        @"设计文章-原创-web",
        @"设计文章-经验-设计观点",
        @"设计文章-案例分析"
    ];
    NSArray *heart = @[
        @102,
        @102,
        @45,
        @77,
        @13,
        @66,
        @177,
        @81
    ];
    NSArray *eye = @[
        @26,
        @37,
        @79,
        @66,
        @46,
        @180,
        @72,
        @100
    ];
    NSArray *other = @[
        @20,
        @17,
        @33,
        @43,
        @9,
        @45,
        @22,
        @13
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
        if (i == 2 || i == 4 || i == 5) {
            [self.data1 addObject:model];
        } else {
            [self.data2 addObject:model];
        }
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
