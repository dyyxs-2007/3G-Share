//
//  SearchViewController.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/7.
//

#import "SearchViewController.h"
#import "LabelSectionModel.h"
#import <Masonry/Masonry.h>
#import "SharePassageViewController.h"
#import "SearchResultViewController.h"
#import "SearchItemsCollectionViewCell.h"

@interface SearchViewController () <UISearchBarDelegate, UICollectionViewDataSource, UICollectionViewDelegate, SearchResultViewDelegate>
@property (nonatomic, strong) UISearchBar *searchBar;
@property (nonatomic, strong) UIView *category;
@property (nonatomic, strong) UICollectionView *collectionViewCategory;

@property (nonatomic, strong) UIView *suggest;
@property (nonatomic, strong) UICollectionView *collectionViewSuggest;

@property (nonatomic, strong) UIView *time;
@property (nonatomic, strong) UICollectionView *collectionViewTime;

@property (nonatomic, strong) NSMutableArray *section;
@end

@implementation SearchViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupBar];
    [self setupData];
    [self setupUI];
}

- (void)setupUI {
    self.searchBar = [[UISearchBar alloc] init];
    self.searchBar.placeholder = @"搜索 用户名 作品分类 文章";
    self.searchBar.returnKeyType = UIReturnKeySearch;
    self.searchBar.searchBarStyle = UISearchBarStyleMinimal;
    self.searchBar.delegate = self;
    [self.view addSubview:self.searchBar];
    [self.searchBar mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop);
        make.left.equalTo(self.view).offset(8);
        make.centerX.equalTo(self.view);
    }];
    
    UILabel *categoryLabel = [[UILabel alloc] init];
    categoryLabel.text = @"分类";
    categoryLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightSemibold];
    [self.view addSubview:categoryLabel];
    [categoryLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.searchBar).offset(16);
        make.top.equalTo(self.searchBar.mas_bottom).offset(16);
    }];
    
    self.category = [[UIView alloc] init];
    self.category.backgroundColor = [UIColor systemCyanColor];
    [self.view addSubview:self.category];
    [self.category mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.height.equalTo(categoryLabel);
        make.left.equalTo(self.searchBar).offset(8);
        make.width.mas_equalTo(4);
    }];
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.minimumLineSpacing = 24;
    layout.minimumInteritemSpacing = 16;
    layout.estimatedItemSize = CGSizeMake(60, 30);
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    self.collectionViewCategory = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    [self.collectionViewCategory registerClass:[SearchItemsCollectionViewCell class] forCellWithReuseIdentifier:@"cell"];
    self.collectionViewCategory.dataSource = self;
    self.collectionViewCategory.delegate = self;
    self.collectionViewCategory.backgroundColor = [UIColor clearColor];
    [self.view addSubview:self.collectionViewCategory];
    [self.collectionViewCategory mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.category);
        make.top.equalTo(self.category.mas_bottom).offset(24);
        make.centerX.equalTo(self.view);
        make.height.mas_equalTo(100);
    }];
    
    UILabel *suggestLabel = [[UILabel alloc] init];
    suggestLabel.text = @"推荐";
    suggestLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightSemibold];
    [self.view addSubview:suggestLabel];
    [suggestLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.collectionViewCategory).offset(8);
        make.top.equalTo(self.collectionViewCategory.mas_bottom).offset(16);
    }];
    
    self.suggest = [[UIView alloc] init];
    self.suggest.backgroundColor = [UIColor systemCyanColor];
    [self.view addSubview:self.suggest];
    [self.suggest mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.searchBar).offset(8);
        make.width.mas_equalTo(4);
        make.centerY.height.equalTo(suggestLabel);
    }];
    UICollectionViewFlowLayout *layout1 = [[UICollectionViewFlowLayout alloc] init];
    layout1.minimumLineSpacing = 24;
    layout1.minimumInteritemSpacing = 16;
    layout1.estimatedItemSize = CGSizeMake(60, 30);
    layout1.scrollDirection = UICollectionViewScrollDirectionVertical;
    self.collectionViewSuggest = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout1];
    [self.collectionViewSuggest registerClass:[SearchItemsCollectionViewCell class] forCellWithReuseIdentifier:@"cell"];
    self.collectionViewSuggest.dataSource = self;
    self.collectionViewSuggest.delegate = self;
    self.collectionViewSuggest.backgroundColor = [UIColor clearColor];
    [self.view addSubview:self.collectionViewSuggest];
    [self.collectionViewSuggest mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.suggest);
        make.top.equalTo(self.suggest.mas_bottom).offset(24);
        make.centerX.equalTo(self.view);
        make.height.mas_equalTo(50);
    }];
    
    UILabel *timeLabel = [[UILabel alloc] init];
    timeLabel.text = @"时间";
    timeLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightSemibold];
    [self.view addSubview:timeLabel];
    [timeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.collectionViewSuggest).offset(8);
        make.top.equalTo(self.collectionViewSuggest.mas_bottom).offset(16);
    }];
    
    
    self.time = [[UIView alloc] init];
    self.time.backgroundColor = [UIColor systemCyanColor];
    [self.view addSubview:self.time];
    [self.time mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.searchBar).offset(8);
        make.width.mas_equalTo(4);
        make.centerY.height.equalTo(timeLabel);
    }];
    
    UICollectionViewFlowLayout *layout2 = [[UICollectionViewFlowLayout alloc] init];
    layout2.minimumLineSpacing = 24;
    layout2.minimumInteritemSpacing = 16;
    layout2.estimatedItemSize = CGSizeMake(60, 30);
    layout2.scrollDirection = UICollectionViewScrollDirectionVertical;
    self.collectionViewTime = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout2];
    [self.collectionViewTime registerClass:[SearchItemsCollectionViewCell class] forCellWithReuseIdentifier:@"cell"];
    self.collectionViewTime.dataSource = self;
    self.collectionViewTime.delegate = self;
    self.collectionViewTime.backgroundColor = [UIColor clearColor];
    [self.view addSubview:self.collectionViewTime];
    [self.collectionViewTime mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.time);
        make.top.equalTo(self.time.mas_bottom).offset(24);
        make.centerX.equalTo(self.view);
        make.height.mas_equalTo(50);
    }];
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    int secNumber = 0;
    if (collectionView == self.collectionViewCategory) {
    } else if (collectionView == self.collectionViewSuggest) {
        secNumber = 1;
    } else {
        secNumber = 2;
    }
    
    NSArray *arr = self.section[secNumber];
    LabelSectionModel *model = arr[indexPath.item];
    model.isPush = !model.isPush;
    [collectionView reloadData];
}

- (void)setupBar {
    UINavigationBarAppearance *apperance = [[UINavigationBarAppearance alloc] init];
    apperance.backgroundImage = [[UIImage imageNamed:@"background_main"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    apperance.shadowColor = nil;
    apperance.shadowImage = nil;
    self.navigationController.navigationBar.standardAppearance = apperance;
    self.navigationController.navigationBar.scrollEdgeAppearance = apperance;
    self.view.backgroundColor = [UIColor secondarySystemBackgroundColor];
    UILabel *label = [[UILabel alloc] init];
    label.text = @"搜索";
    label.textColor = [UIColor whiteColor];
    label.font = [UIFont systemFontOfSize:23 weight:UIFontWeightRegular];
    self.navigationItem.titleView = label;
    
    UIBarButtonItem *share = [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"square.and.arrow.up"] style:UIBarButtonItemStylePlain target:self action:@selector(sharePassage)];
    share.tintColor = [UIColor labelColor];
    self.navigationItem.rightBarButtonItem = share;
}

- (void)sharePassage {
    SharePassageViewController *shareVC = [[SharePassageViewController alloc] init];
    [self.navigationController pushViewController:shareVC animated:YES];
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [self.view endEditing:YES];
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    int secNumber = 0;
    if (collectionView == self.collectionViewCategory) {
    } else if (collectionView == self.collectionViewSuggest) {
        secNumber = 1;
    } else {
        secNumber = 2;
    }
    SearchItemsCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"cell" forIndexPath:indexPath];
    NSArray *arr = self.section[secNumber];
    LabelSectionModel *model = arr[indexPath.item];
    [cell configWithModel:model];
    return cell;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    int secNumber = 0;
    if (collectionView == self.collectionViewCategory) {
    } else if (collectionView == self.collectionViewSuggest) {
        secNumber = 1;
    } else {
        secNumber = 2;
    }
    NSArray *arr = self.section[secNumber];
    return arr.count;
}

- (void)setupData {
    self.section = [NSMutableArray array];
    NSArray *arr = @[
        @[
            @"平面设计", @"网页设计", @"UI/icon", @"插画/手绘", @"虚拟与设计", @"影视", @"摄影", @"其他"
        ],
        @[
            @"人气最高", @"收藏最多", @"评论最多", @"编辑精选"
        ],
        @[
            @"30分钟前", @"1小时前", @"1月前", @"1年前"
        ]
    ];
    for (int i = 0; i < arr.count; i++) {
        NSMutableArray *section = [NSMutableArray array];
        NSArray *temp = arr[i];
        for (int j = 0; j < temp.count; j++) {
            LabelSectionModel *model = [[LabelSectionModel alloc] init];
            model.isPush = NO;
            model.text = temp[j];
            [section addObject:model];
        }
        [self.section addObject:section];
    }
}

- (void)searchBarSearchButtonClicked:(UISearchBar *)searchBar {
    [searchBar resignFirstResponder];
    SearchResultViewController *searchResult = [[SearchResultViewController alloc] init];
    searchResult.placeHolder = self.searchBar.text;
    searchResult.delegate = self;
    [self.navigationController pushViewController:searchResult animated:YES];
}

- (void)reSearchWithHolder:(NSString *)holder {
    SearchResultViewController *searchResult = [[SearchResultViewController alloc] init];
    searchResult.placeHolder = holder;
    self.searchBar.text = holder;
    searchResult.delegate = self;
    [self.navigationController popViewControllerAnimated:NO];
    [self.navigationController pushViewController:searchResult animated:YES];
}

@end
