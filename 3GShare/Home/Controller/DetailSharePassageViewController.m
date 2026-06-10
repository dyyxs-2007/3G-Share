//
//  DetailSharePassageViewController.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/9.
//

#import "DetailSharePassageViewController.h"
#import <Masonry/Masonry.h>

@interface DetailSharePassageViewController ()
@property (nonatomic, strong) SharePassageModel *model;
@property (nonatomic, strong) UIImageView *picture;
@property (nonatomic, strong) UILabel *titlePassage;
@property (nonatomic, strong) UILabel *author;
@property (nonatomic, strong) UILabel *time;
@property (nonatomic, strong) UIButton *heartView;
@property (nonatomic, strong) UILabel *heart;
@property (nonatomic, strong) UILabel *eye;
@property (nonatomic, strong) UILabel *other;
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UIView *contentView;
@end

@implementation DetailSharePassageViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupBar];
    [self setupUI];
    [self setupScrollView];
}

- (void)setupScrollView {
    self.scrollView = [[UIScrollView alloc] init];
    self.scrollView.showsVerticalScrollIndicator = NO;
    self.scrollView.bounces = NO;
    [self.view addSubview:self.scrollView];
    [self.scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.picture.mas_bottom).offset(34);
        make.left.equalTo(self.picture);
        make.right.equalTo(self.time);
        make.bottom.equalTo(self.view);
    }];
    
    self.contentView = [[UIView alloc] init];
    [self.scrollView addSubview:self.contentView];
    [self.contentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.scrollView);
        make.width.equalTo(self.scrollView);
    }];
    
    UILabel *para = [[UILabel alloc] init];
    para.text = @"究竟怎样的结局，才对得起这一路上的颠沛流离。";
    para.font = [UIFont systemFontOfSize:16 weight:UIFontWeightRegular];
    [self.contentView addSubview:para];
    [para mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.equalTo(self.contentView);
    }];
    
    UIImageView *img1 = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"BaiZi"]];
    [self.contentView addSubview:img1];
    [img1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(para.mas_bottom).offset(4);
        make.left.right.equalTo(self.contentView);
        make.height.mas_equalTo(300);
    }];
    
    UIImageView *img2 = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"IMG_3165"]];
    [self.contentView addSubview:img2];
    [img2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(img1.mas_bottom).offset(6);
        make.left.equalTo(self.contentView);
        make.right.equalTo(self.contentView.mas_centerX);
        make.height.mas_equalTo(240);
    }];
    
    UIImageView *img3 = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"Rain Love"]];
    [self.contentView addSubview:img3];
    [img3 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(img2.mas_right);
        make.top.equalTo(img2);
        make.right.equalTo(self.contentView);
        make.height.equalTo(img2);
    }];
    
    UIImageView *img4 = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"IMG_2664"]];
    [self.contentView addSubview:img4];
    [img4 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(self.contentView);
        make.top.equalTo(img3.mas_bottom).offset(6);
        make.height.mas_equalTo(200);
    }];
}

- (void)setupUI {
    self.picture = [[UIImageView alloc] init];
    self.titlePassage = [[UILabel alloc] init];
    self.author = [[UILabel alloc] init];
    self.time = [[UILabel alloc] init];
    self.heartView = [UIButton buttonWithType:UIButtonTypeSystem];
    self.heart = [[UILabel alloc] init];
    self.eye = [[UILabel alloc] init];
    self.other = [[UILabel alloc] init];
    
    self.titlePassage.text = self.model.title;
    self.picture.image = [UIImage imageNamed:@"avatar"];
    self.author.text = self.model.author;
    self.time.text = self.model.time;
    self.heart.text = [NSString stringWithFormat:@"%lu", self.model.heart];
    self.eye.text = [NSString stringWithFormat:@"%lu", self.model.eye];
    self.other.text = [NSString stringWithFormat:@"%lu", self.model.other];
    
    if (self.model.isHeart == NO) {
        self.heartView.tag = 101;
        [self.heartView setImage:[UIImage systemImageNamed:@"heart"] forState:UIControlStateNormal];
    } else {
        self.heartView.tag = 102;
        [self.heartView setImage:[UIImage systemImageNamed:@"heart.fill"] forState:UIControlStateNormal];
    }
    
    [self.view addSubview:self.picture];
    [self.picture mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(12);
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop).offset(16);
        make.height.width.mas_equalTo(56);
    }];
    
    [self.view addSubview:self.titlePassage];
    self.titlePassage.font = [UIFont systemFontOfSize:23 weight:UIFontWeightRegular];
    [self.titlePassage mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.picture.mas_right).offset(16);
        make.right.equalTo(self.view).offset(-120);
        make.top.equalTo(self.picture);
    }];
    
    [self.view addSubview:self.author];
    self.author.font = [UIFont systemFontOfSize:19 weight:UIFontWeightRegular];
    [self.author mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.picture.mas_right).offset(16);
        make.bottom.equalTo(self.picture);
    }];
    
    [self.view addSubview:self.time];
    self.time.font = [UIFont systemFontOfSize:14 weight:UIFontWeightRegular];
    [self.time mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.titlePassage);
        make.right.equalTo(self.view).offset(-12);
    }];
    
    [self.view addSubview:self.heartView];
    [self.heartView addTarget:self action:@selector(touchHeartBtn) forControlEvents:UIControlEventTouchUpInside];
    [self.heartView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view.mas_centerX).offset(24);
        make.centerY.equalTo(self.author);
        make.height.mas_equalTo(18);
        make.width.mas_equalTo(20);
    }];
    
    [self.view addSubview:self.heart];
    self.heart.font = [UIFont systemFontOfSize:14 weight:UIFontWeightRegular];
    [self.heart mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.heartView.mas_right);
        make.centerY.equalTo(self.heartView);
    }];
    
    UIImageView *eyeView = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"eye.fill"]];
    [self.view addSubview:eyeView];
    [eyeView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.heartView.mas_right).offset(42);
        make.height.mas_equalTo(18);
        make.width.mas_equalTo(20);
        make.centerY.equalTo(self.heartView);
    }];
    
    [self.view addSubview:self.eye];
    self.eye.font = [UIFont systemFontOfSize:14 weight:UIFontWeightRegular];
    [self.eye mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(eyeView.mas_right);
        make.centerY.equalTo(self.heartView);
    }];
    
    UIImageView *otherView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"button_share.png"]];
    [self.view addSubview:otherView];
    [otherView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(eyeView.mas_right).offset(42);
        make.centerY.equalTo(eyeView);
        make.height.mas_equalTo(18);
        make.width.mas_equalTo(20);
    }];
    
    [self.view addSubview:self.other];
    self.other.font = [UIFont systemFontOfSize:14 weight:UIFontWeightRegular];
    [self.other mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(otherView.mas_right);
        make.centerY.equalTo(otherView);
    }];
    
    UIView *separate = [[UIView alloc] init];
    separate.backgroundColor = [UIColor systemGray5Color];
    [self.view addSubview:separate];
    [separate mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.view);
        make.top.equalTo(self.picture.mas_bottom).offset(16);
        make.height.mas_equalTo(2);
    }];
}

- (void)configWithModel:(SharePassageModel *)model {
    self.model = model;
}

- (void)touchHeartBtn {
    if (self.heartView.tag == 101) {
        self.heartView.tag = 102;
        self.model.isHeart = YES;
        [self.heartView setImage:[UIImage systemImageNamed:@"heart.fill"] forState:UIControlStateNormal];
        self.model.heart++;
    } else {
        self.heartView.tag = 101;
        self.model.isHeart = NO;
        [self.heartView setImage:[UIImage systemImageNamed:@"heart"] forState:UIControlStateNormal];
        self.model.heart--;
    }
    self.heart.text = [NSString stringWithFormat:@"%lu", self.model.heart];
    if (self.pressedHeart) {
        self.pressedHeart();
    }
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

@end
