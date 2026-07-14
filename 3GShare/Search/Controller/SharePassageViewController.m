//
//  SharePassageViewController.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/11.
//

#import "SearchItemsCollectionViewCell.h"
#import "SharePassageViewController.h"
#import "LabelSectionModel.h"
#import "SharePushHeaderFooterView.h"
#import "ChoosingPictureViewController.h"
#import "SelectPicture.h"
#import "SharePushTableViewCell.h"
#import <Masonry/Masonry.h>

@interface SharePassageViewController () <UICollectionViewDelegate, UICollectionViewDataSource, UITextViewDelegate, UITableViewDelegate, UITableViewDataSource, ChoosePictureDelegate>
@property (nonatomic, strong) NSMutableArray *section;
@property (nonatomic, strong) NSMutableArray *photos;
@property (nonatomic, strong) UIImageView *picture;
@property (nonatomic, strong) UILabel *noPhoto;
@property (nonatomic, strong) UILabel *loca;
@property (nonatomic, strong) UIImageView *locaLogo;
@property (nonatomic, strong) UIView *blackLine;
@property (nonatomic, strong) UICollectionView *collectionView;

@property (nonatomic, strong) UITextField *textField;
@property (nonatomic, strong) UILabel *placeHolder;
@property (nonatomic, strong) UITextView *textView;
@property (nonatomic, strong) UIButton *pushUpBtn;

@property (nonatomic, strong) UIButton *autoBtn;

@property (nonatomic, strong) NSMutableArray *Folder;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, copy) NSString *curr;
@property (nonatomic, assign) BOOL isFold;
@property (nonatomic, strong) UILabel *count;
@end

@implementation SharePassageViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupBack];
    [self setupData];
    [self setupUI];
}

- (void)setupUI {
    self.picture = [[UIImageView alloc] initWithImage:nil];
    self.picture.layer.cornerRadius = 5;
    self.picture.clipsToBounds = YES;
    self.picture.userInteractionEnabled = YES;
    self.picture.image = nil;
    [self.view addSubview:self.picture];
    self.picture.backgroundColor = [UIColor systemGray4Color];
    [self.picture mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(16);
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop).offset(16);
        make.height.mas_equalTo(140);
        make.width.mas_equalTo(220);
    }];
    
    UITapGestureRecognizer *tapPicture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(choosePictures)];
    [self.picture addGestureRecognizer:tapPicture];
    
    self.loca = [[UILabel alloc] init];
    self.loca.text = @"陕西省,西安市";
    self.loca.font = [UIFont systemFontOfSize:12 weight:UIFontWeightRegular];
    self.loca.textColor = [UIColor whiteColor];
    self.loca.backgroundColor = [UIColor systemCyanColor];
    self.loca.clipsToBounds = YES;
    self.loca.layer.cornerRadius = 12;
    self.loca.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:self.loca];
    [self.loca mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(26);
        make.centerX.equalTo(self.picture.mas_right).offset(90);
        make.centerY.equalTo(self.picture).offset(-18);
        make.width.mas_equalTo(92);
    }];
    
    self.locaLogo = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"location.fill"]];
    [self.view addSubview:self.locaLogo];
    [self.locaLogo mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.loca.mas_left).offset(-2);
        make.centerY.equalTo(self.loca);
        make.height.width.mas_equalTo(self.loca.mas_height).offset(2);
    }];
    
    self.noPhoto = [[UILabel alloc] init];
    self.noPhoto.text = @"选择图片";
    self.noPhoto.font = [UIFont systemFontOfSize:16 weight:UIFontWeightRegular];
    self.noPhoto.textColor = [UIColor whiteColor];
    [self.picture addSubview:self.noPhoto];
    [self.noPhoto mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self.picture);
    }];
    
    self.blackLine = [[UIView alloc] init];
    self.blackLine.backgroundColor = [UIColor systemGray3Color];
    [self.view addSubview:self.blackLine];
    [self.blackLine mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.view);
        make.height.mas_equalTo(1);
        make.bottom.equalTo(self.picture).offset(16);
    }];
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.minimumLineSpacing = 24;
    layout.minimumInteritemSpacing = 16;
    layout.estimatedItemSize = CGSizeMake(60, 30);
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    self.collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    [self.collectionView registerClass:[SearchItemsCollectionViewCell class] forCellWithReuseIdentifier:@"cell"];
    self.collectionView.dataSource = self;
    self.collectionView.delegate = self;
    self.collectionView.backgroundColor = [UIColor clearColor];
    [self.view addSubview:self.collectionView];
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.height.mas_equalTo(100);
        make.left.equalTo(self.view).offset(16);
        make.top.equalTo(self.blackLine.mas_bottom).offset(16);
    }];
    
    self.textField = [[UITextField alloc] init];
    self.textField.placeholder = @"  作品名称";
    self.textField.borderStyle = UITextBorderStyleNone;
    self.textField.backgroundColor = [UIColor whiteColor];
    self.textField.clipsToBounds = YES;
    self.textField.clearButtonMode = UITextFieldViewModeWhileEditing;
    self.textField.layer.cornerRadius = 6;
    [self.view addSubview:self.textField];
    [self.textField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.collectionView.mas_bottom).offset(8);
        make.left.right.equalTo(self.collectionView);
        make.height.mas_equalTo(36);
    }];
    
    self.textView = [[UITextView alloc] init];
    self.textView.backgroundColor = [UIColor whiteColor];
    self.textView.clipsToBounds = YES;
    self.textView.font = [UIFont systemFontOfSize:16];
    self.textView.layer.cornerRadius = 6;
    [self.view addSubview:self.textView];
    [self.textView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.textField.mas_bottom).offset(12);
        make.left.right.equalTo(self.textField);
        make.height.mas_equalTo(108);
    }];
    self.textView.delegate = self;
    
    self.placeHolder = [[UILabel alloc] init];
    self.placeHolder.text = @"  请添加作品说明/文章内容......";
    self.placeHolder.font = [UIFont systemFontOfSize:17];
    self.placeHolder.textColor = [UIColor systemGray3Color];
    [self.textView addSubview:self.placeHolder];
    [self.placeHolder mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.textView);
        make.top.equalTo(self.textView).offset(8);
    }];
    
    self.pushUpBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    [self.pushUpBtn setImage:[[UIImage imageNamed:@"background_main"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal] forState:UIControlStateNormal];
    self.pushUpBtn.clipsToBounds = YES;
    self.pushUpBtn.layer.cornerRadius = 6;
    [self.pushUpBtn addTarget:self action:@selector(pushOutCommit) forControlEvents:UIControlEventTouchUpInside];
    [self.pushUpBtn setTitle:@"发布" forState:UIControlStateNormal];
    [self.view addSubview:self.pushUpBtn];
    [self.pushUpBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.textView);
        make.top.equalTo(self.textView.mas_bottom).offset(12);
        make.height.mas_equalTo(64);
    }];
    
    UILabel *label = [[UILabel alloc] init];
    label.text = @"发布";
    label.font = [UIFont systemFontOfSize:24];
    label.textColor = [UIColor whiteColor];
    [self.pushUpBtn addSubview:label];
    [label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self.pushUpBtn);
    }];
    
    self.autoBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    [self.autoBtn setImage:[UIImage imageNamed:@"checkbox_unchecked"] forState:UIControlStateNormal];
    self.autoBtn.tag = 101;
    [self.autoBtn addTarget:self action:@selector(autoCheckout) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.autoBtn];
    [self.autoBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.pushUpBtn);
        make.height.width.mas_equalTo(20);
        make.top.equalTo(self.pushUpBtn.mas_bottom).offset(14);
    }];
    UILabel *label1 = [[UILabel alloc] init];
    label1.text = @"禁止下载";
    label1.font = [UIFont systemFontOfSize:14];
    label1.textColor = [UIColor labelColor];
    [self.view addSubview:label1];
    [label1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.autoBtn.mas_right).offset(4);
        make.centerY.equalTo(self.autoBtn);
    }];
    
    self.tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleGrouped];
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    self.tableView.showsVerticalScrollIndicator = NO;
    self.tableView.bounces = NO;
    self.tableView.backgroundColor = [UIColor whiteColor];
    self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.tableView.layer.cornerRadius = 4;
    self.tableView.clipsToBounds = YES;
    [self.tableView registerClass:[SharePushTableViewCell class] forCellReuseIdentifier:@"cell"];
    [self.tableView registerClass:[SharePushHeaderFooterView class] forHeaderFooterViewReuseIdentifier:@"view"];
    [self.view addSubview:self.tableView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.locaLogo).offset(8);
        make.right.equalTo(self.loca);
        make.top.equalTo(self.locaLogo.mas_bottom).offset(20);
        make.height.mas_equalTo(26);
    }];
    
    self.count = [[UILabel alloc] init];
    self.count.font = [UIFont systemFontOfSize:13 weight:UIFontWeightMedium];
    self.count.backgroundColor = [UIColor systemTealColor];
    self.count.textColor = [UIColor whiteColor];
    self.count.clipsToBounds = YES;
    self.count.layer.cornerRadius = 2;
    [self.view addSubview:self.count];
    [self.count mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.picture).offset(-4);
        make.top.equalTo(self.picture).offset(4);
    }];
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    SharePushHeaderFooterView *view = [tableView dequeueReusableHeaderFooterViewWithIdentifier:@"view"];
    __weak typeof(self) weakSelf = self;
    view.changeHead = ^(BOOL isFold) {
        weakSelf.isFold = isFold;
        CGFloat newHeight = isFold ? 26 : 26 + weakSelf.Folder.count * 26;
            [weakSelf.tableView mas_updateConstraints:^(MASConstraintMaker *make) {
                make.height.mas_equalTo(newHeight);
            }];
            [weakSelf.view layoutIfNeeded];
        NSIndexSet *set = [NSIndexSet indexSetWithIndex:0];
        [weakSelf.tableView reloadSections:set withRowAnimation:UITableViewRowAnimationFade];
    };
    [view configWithTitle:self.curr andMode:self.isFold];
    return view;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    SharePushTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"cell" forIndexPath:indexPath];
    [cell configWithTitle:self.Folder[indexPath.row]];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    NSString *temp = self.curr;
    self.curr = self.Folder[indexPath.row];
    NSInteger index = [self.Folder indexOfObject:self.curr];
    self.Folder[index] = temp;
    self.isFold = !self.isFold;
    CGFloat height = 26 + (self.isFold ? 0 : 26 * self.Folder.count);
    [self.tableView mas_updateConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(height);
    }];
    [tableView reloadData];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.isFold ? 0 : self.Folder.count;
}

- (void)pushOutCommit {
    UIAlertController *alertController = [UIAlertController alertControllerWithTitle:@"提示" message:@"已成功发布" preferredStyle:UIAlertControllerStyleAlert];
    UIAlertAction *cancel = [UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleCancel handler:^(UIAlertAction * _Nonnull action) {
        [self.navigationController popViewControllerAnimated:YES];
    }];
    [alertController addAction:cancel];
    [self presentViewController:alertController animated:YES completion:nil];
}

- (void)autoCheckout {
    self.autoBtn.tag == 101 ? (self.autoBtn.tag = 102) : (self.autoBtn.tag = 101);
    [self.autoBtn setImage:[UIImage imageNamed:(self.autoBtn.tag == 101 ? @"checkbox_unchecked" : @"checkbox_checked")] forState:UIControlStateNormal];
}

- (void)textViewDidChange:(UITextView *)textView {
    self.placeHolder.hidden = textView.text.length > 0;
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [self.view endEditing:YES];
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    LabelSectionModel *model = self.section[indexPath.item];
    model.isPush = !model.isPush;
    [collectionView reloadData];
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    SearchItemsCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"cell" forIndexPath:indexPath];
    [cell configWithModel:self.section[indexPath.item]];
    return cell;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.section.count;
}

- (void)setupData {
    self.photos = [NSMutableArray array];
    self.section = [NSMutableArray array];
    NSArray *arr = @[
        @"平面设计", @"网页设计", @"UI/icon", @"插画/手绘", @"虚拟与设计", @"影视", @"摄影", @"其他"
    ];
    for (int i = 0; i < arr.count; i++) {
        LabelSectionModel *model = [[LabelSectionModel alloc] init];
        model.isPush = NO;
        model.text = arr[i];
        [self.section addObject:model];
    }
    
    self.Folder = [NSMutableArray array];
    NSArray *arr0 = @[
        @"设计资料",
        @"设计师观点",
        @"设计教程"
    ];
    [self.Folder addObjectsFromArray:arr0];
    self.curr = @"原创作品";
    self.isFold = YES;
}

- (void)setupBack {
    self.view.backgroundColor = [UIColor secondarySystemBackgroundColor];
    UIImage *img = [[UIImage imageNamed:@"back_img"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIGraphicsBeginImageContextWithOptions(CGSizeMake(24, 24), NO, 0);
    [img drawInRect:CGRectMake(0, 0, 24, 24)];
    UIImage *resized = [UIGraphicsGetImageFromCurrentImageContext() imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIGraphicsEndImageContext();

    UIBarButtonItem *item = [[UIBarButtonItem alloc] initWithImage:resized style:UIBarButtonItemStylePlain target:self action:@selector(back)];
    UIBarButtonItem *upData = [[UIBarButtonItem alloc] initWithTitle:@"上传" style:UIBarButtonItemStylePlain target:nil action:nil];
    upData.tintColor = [UIColor whiteColor];
    [upData setTitleTextAttributes:@{
        NSFontAttributeName : [UIFont systemFontOfSize:20 weight:UIFontWeightRegular]
    } forState:UIControlStateNormal];
    self.navigationItem.leftBarButtonItems = @[item, upData];
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return 26;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 26;
}

- (void)back {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)viewWillAppear:(BOOL)animated {
    [self.tabBarController setTabBarHidden:YES animated:NO];
}

- (void)viewWillDisappear:(BOOL)animated {
    [self.tabBarController setTabBarHidden:NO animated:NO];
}

- (void)reloadPicture {
    if (self.photos.count == 0) {
        self.noPhoto.hidden = NO;
        self.picture.image = nil;
        self.count.hidden = YES;
        return;
    }
    SelectPicture *model = [self.photos firstObject];
    NSString *showPic = model.pictureName;
    self.picture.image = [[UIImage imageNamed:showPic] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    self.noPhoto.hidden = YES;
    self.count.hidden = NO;
    
    self.count.text = [NSString stringWithFormat:@" %lu ", self.photos.count];
}

- (void)choosePictures {
    ChoosingPictureViewController *chooseVC = [[ChoosingPictureViewController alloc] init];
    [chooseVC configWithPictures:self.photos];
    chooseVC.delegate = self;
    [self.navigationController pushViewController:chooseVC animated:YES];
}

- (void)changeCurrPicture:(NSArray *)arr {
    self.photos = [arr mutableCopy];
    [self reloadPicture];
}

@end
