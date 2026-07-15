//
//  ChoosingPictureViewController.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/17.
//

#import "ChoosingPictureViewController.h"
#import "SelectPicture.h"
#import <Masonry/Masonry.h>
#import "SelectPictureCollectionViewCell.h"

@interface ChoosingPictureViewController () <UICollectionViewDelegate, UICollectionViewDataSource>
@property (nonatomic, strong) NSMutableArray *photos;
@property (nonatomic, strong) UICollectionView *collectionView;
@end

@implementation ChoosingPictureViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupBar];
    [self setupUI];
}

- (void)setupUI {
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.minimumLineSpacing = 4;
    layout.minimumInteritemSpacing = 4;
    layout.itemSize = CGSizeMake(120, 120);
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    self.collectionView  = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    [self.collectionView registerClass:[SelectPictureCollectionViewCell class] forCellWithReuseIdentifier:@"cell"];
    self.collectionView.delegate = self;
    self.collectionView.dataSource = self;
    self.collectionView.showsVerticalScrollIndicator = NO;
    self.collectionView.bounces = NO;
    [self.view addSubview:self.collectionView];
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(8);
        make.centerX.equalTo(self.view);
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop);
        make.bottom.equalTo(self.view);
    }];
}

- (void)setupBar {
    self.view.backgroundColor = [UIColor secondarySystemBackgroundColor];
    UIImage *img = [[UIImage imageNamed:@"back_img"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIGraphicsBeginImageContextWithOptions(CGSizeMake(24, 24), NO, 0);
    [img drawInRect:CGRectMake(0, 0, 24, 24)];
    UIImage *resized = [UIGraphicsGetImageFromCurrentImageContext() imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIGraphicsEndImageContext();

    UIBarButtonItem *item = [[UIBarButtonItem alloc] initWithImage:resized style:UIBarButtonItemStylePlain target:self action:@selector(back)];
    UIBarButtonItem *upData = [[UIBarButtonItem alloc] initWithTitle:@"选择图片" style:UIBarButtonItemStylePlain target:nil action:nil];
    upData.tintColor = [UIColor whiteColor];
    [upData setTitleTextAttributes:@{
        NSFontAttributeName : [UIFont systemFontOfSize:20 weight:UIFontWeightRegular]
    } forState:UIControlStateNormal];
    self.navigationItem.leftBarButtonItems = @[item, upData];
    
    UIBarButtonItem *selectDone = [[UIBarButtonItem alloc] initWithTitle:@"上传" style:UIBarButtonItemStylePlain target:self action:@selector(checkConfirm)];
    [selectDone setTitleTextAttributes:@{
        NSFontAttributeName : [UIFont systemFontOfSize:20 weight:UIFontWeightRegular]
    } forState:UIControlStateNormal];
    self.navigationItem.rightBarButtonItem = selectDone;
}

- (void)checkConfirm {
    NSInteger count = 0;
    for (int i = 0; i < self.photos.count; i++) {
        SelectPicture *model = self.photos[i];
        if (model.isChoose) {
            count++;
        }
    }
    if (count > 9) {
        UIAlertController *alertControl = [UIAlertController alertControllerWithTitle:nil message:@"最多上传九张图片" preferredStyle:UIAlertControllerStyleAlert];
        [self presentViewController:alertControl animated:YES completion:nil];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self dismissViewControllerAnimated:YES completion:nil];
        });
        return;
    }
    [self alert];
}

- (void)alert {
    __weak typeof(self)weakSelf = self;
    UIAlertController *alertControl = [UIAlertController alertControllerWithTitle:@"提示" message:@"确定上传所选内容" preferredStyle:UIAlertControllerStyleAlert];
    UIAlertAction *confirm = [UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
        [weakSelf upDataToReturn];
    }];
    UIAlertAction *cancel = [UIAlertAction actionWithTitle:@"取消" style:UIAlertActionStyleCancel handler:^(UIAlertAction * _Nonnull action) {
        return;
    }];
    [alertControl addAction:confirm];
    [alertControl addAction:cancel];
    [self presentViewController:alertControl animated:YES completion:nil];
}

- (void)upDataToReturn {
    NSMutableArray *retArr = [NSMutableArray array];
    for (int i = 0; i < self.photos.count; i++) {
        SelectPicture *model = self.photos[i];
        if (model.isChoose == YES) {
            [retArr addObject:model];
        }
    }
    if ([self.delegate respondsToSelector:@selector(changeCurrPicture:)]) {
        [self.delegate changeCurrPicture:retArr];
    }
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)back {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)configWithPictures:(NSArray *)photos {
    NSMutableSet *set = [NSMutableSet set];
    [self setupData];
    for (int i = 0; i < photos.count; i++) {
        SelectPicture *model = photos[i];
        [set addObject:model.pictureName];
    }
    for (int i = 0; i < self.photos.count; i++) {
        SelectPicture *target = self.photos[i];
        if ([set containsObject:target.pictureName]) {
            target.isChoose = YES;
        } else {
            target.isChoose = NO;
        }
    }
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.photos.count;
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    SelectPictureCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"cell" forIndexPath:indexPath];
    SelectPicture *model = self.photos[indexPath.item];
    [cell configWithModel:model];
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    [collectionView deselectItemAtIndexPath:indexPath animated:YES];
    SelectPicture *model = self.photos[indexPath.item];
    model.isChoose = !model.isChoose;
    [self.collectionView reloadData];
}

- (void)setupData {
    self.photos = [NSMutableArray array];
    NSArray *arr = @[
        @"Cry For Me",
        @"奇妙能力歌",
        @"time machine (feat. aren park)",
        @"City",
        @"说了再见",
        @"最后告别 (prod by Lyoung)",
        @"Natural Cause",
        @"Reminiscences",
        @"灰烬之前",
        @"Here With Me (Lofi)",
        @"Lullaby",
        @"Pure Thoughts",
        @"safe again",
        @"Rain Love",
        @"IMG_2048",
        @"Forest",
        @"Flower",
        @"BaiZi",
        @"HeadPicture",
        @"IMG_0152",
        @"IMG_0154",
        @"IMG_0201",
        @"IMG_0202",
        @"IMG_0203",
        @"IMG_0204",
        @"IMG_0621",
        @"IMG_0584"
    ];
    for (int i = 0; i < arr.count; i++) {
        SelectPicture *picModel = [[SelectPicture alloc] init];
        picModel.pictureName = arr[i];
        [self.photos addObject:picModel];
    }
}

- (void)viewWillAppear:(BOOL)animated {
    [self.tabBarController setTabBarHidden:YES animated:NO];
}

- (void)viewWillDisappear:(BOOL)animated {
    [self.tabBarController setTabBarHidden:NO animated:NO];
}

@end
