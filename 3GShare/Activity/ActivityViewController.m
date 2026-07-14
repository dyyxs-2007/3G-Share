//
//  ActivityViewController.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/7.
//

#import "ActivityViewController.h"
#import <Masonry/Masonry.h>

@interface ActivityViewController ()
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UIView *contentView;
@property (nonatomic, strong) NSArray *photos;
@property (nonatomic, strong) NSArray *desc;
@property (nonatomic, strong) NSArray *mode;
@end

@implementation ActivityViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupBar];
    [self setupData];
    [self setupUI];
}

- (void)setupUI {
    self.scrollView = [[UIScrollView alloc] init];
    self.scrollView.showsVerticalScrollIndicator = NO;
    [self.view addSubview:self.scrollView];
    [self.scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
        make.left.equalTo(self.view).offset(8);
        make.centerX.equalTo(self.view);
    }];
    self.contentView = [[UIView alloc] init];
    [self.scrollView addSubview:self.contentView];
    [self.contentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.scrollView);
        make.width.equalTo(self.scrollView);
    }];
    
    UIView *prev = nil;
    for (int i = 0; i < self.photos.count; i++) {
        UIView *card = [[UIView alloc] init];
        card.layer.cornerRadius = 4;
        card.clipsToBounds = YES;
        [self.contentView addSubview:card];
        [card mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self.contentView);
            if (i == 0) {
                make.top.equalTo(self.contentView).offset(8);
            } else if (i == self.photos.count - 1) {
                make.bottom.equalTo(self.contentView);
                make.top.equalTo(prev.mas_bottom).offset(12);
            } else {
                make.top.equalTo(prev.mas_bottom).offset(12);
            }
            make.height.mas_equalTo(220);
        }];
        UIImageView *pic = [[UIImageView alloc] initWithImage:[[UIImage imageNamed:self.photos[i]] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal]];
        [card addSubview:pic];
        [pic mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.left.right.equalTo(card);
            make.bottom.equalTo(card).offset(-24);
        }];
        UILabel *label = [[UILabel alloc] init];
        label.text = [NSString stringWithFormat:@"  %@", self.desc[i]];
        label.textColor = [UIColor labelColor];
        label.font = [UIFont systemFontOfSize:16 weight:UIFontWeightMedium];
        label.backgroundColor = [UIColor whiteColor];
        [card addSubview:label];
        [label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.equalTo(card);
            make.top.equalTo(pic.mas_bottom);
        }];
        
        NSInteger day = [self.mode[i] intValue];
        UIView *tag = [[UIView alloc] init];
        tag.backgroundColor = day > 0 ? [UIColor systemGreenColor] : [UIColor systemRedColor];
        [card addSubview:tag];
        tag.clipsToBounds = YES;
        tag.layer.cornerRadius = 4;
        [tag mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(card);
            make.width.mas_equalTo(36);
            make.height.mas_equalTo(48);
            make.right.equalTo(card);
        }];
        UILabel *line1 = [[UILabel alloc] init];
        line1.font = [UIFont systemFontOfSize:16];
        line1.textColor = [UIColor whiteColor];
        line1.text = day > 0 ? @"距" : @"已";
        [tag addSubview:line1];
        [line1 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(tag);
            make.top.equalTo(tag).offset(8);
        }];
        
        UILabel *line2 = [[UILabel alloc] init];
        line2.font = [UIFont systemFontOfSize:13];
        line2.textColor = [UIColor whiteColor];
        line2.text = day > 0 ? [NSString stringWithFormat:@"%lu天", day] : @"结束";
        [tag addSubview:line2];
        [line2 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(tag);
            make.top.equalTo(line1.mas_bottom).offset(1);
        }];
        prev = card;
    }
}

- (void)setupData {
    self.photos = @[@"IMG_3545", @"IMG_3546", @"IMG_3547", @"IMG_3548"];
    self.desc = @[@"二游音乐演唱会周边上线", @"偶像梦幻祭2 X 3G", @"线条小狗联名周边上线", @"盛世天下女帝篇满月礼"];
    self.mode = @[@20, @0, @0, @14];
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
    label.text = @"活动";
    label.textColor = [UIColor whiteColor];
    label.font = [UIFont systemFontOfSize:23 weight:UIFontWeightRegular];
    self.navigationItem.titleView = label;
}
@end
