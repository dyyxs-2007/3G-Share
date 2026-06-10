//
//  SharePassageModelTableViewCell.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/9.
//

#import "SharePassageModelTableViewCell.h"
#import <Masonry/Masonry.h>

@interface SharePassageModelTableViewCell ()
@property (nonatomic, strong) SharePassageModel *model;
@property (nonatomic, strong) UIView *card;
@property (nonatomic, strong) UIImageView *picture;
@property (nonatomic, strong) UILabel *title;
@property (nonatomic, strong) UILabel *author;
@property (nonatomic, strong) UILabel *desc;
@property (nonatomic, strong) UILabel *time;
@property (nonatomic, strong) UILabel *heart;
@property (nonatomic, strong) UILabel *eye;
@property (nonatomic, strong) UILabel *other;
@property (nonatomic, strong) UIButton *heartView;
@end

@implementation SharePassageModelTableViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.card = [[UIView alloc] init];
    self.card.clipsToBounds = YES;
    self.card.layer.cornerRadius = 4;
    [self.contentView addSubview:self.card];
    [self.card mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.contentView).offset(12);
        make.left.right.bottom.equalTo(self.contentView);
    }];
    UIView *bcView = [[UIView alloc] init];
    bcView.backgroundColor = [UIColor secondarySystemBackgroundColor];
    [self.contentView addSubview:bcView];
    [bcView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.contentView);
        make.bottom.equalTo(self.card.mas_top);
    }];
    
    self.picture = [[UIImageView alloc] init];
    [self.card addSubview:self.picture];
    [self.picture mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.bottom.equalTo(self.card);
        make.right.equalTo(self.card.mas_centerX);
    }];
    
    self.title = [[UILabel alloc] init];
    [self.card addSubview:self.title];
    self.title.numberOfLines = 0;
    self.title.font = [UIFont systemFontOfSize:18 weight:UIFontWeightMedium];
    [self.title mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.picture.mas_right).offset(20);
        make.right.equalTo(self.card).offset(-8);
        make.top.equalTo(self.card).offset(16);
    }];
    
    self.author = [[UILabel alloc] init];
    [self.card addSubview:self.author];
    self.author.font = [UIFont systemFontOfSize:16 weight:UIFontWeightRegular];
    [self.author mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.title);
        make.top.equalTo(self.title.mas_bottom).offset(4);
    }];
    
    self.desc = [[UILabel alloc] init];
    [self.card addSubview:self.desc];
    self.desc.font = [UIFont systemFontOfSize:14 weight:UIFontWeightRegular];
    [self.desc mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.title);
        make.top.equalTo(self.author.mas_bottom).offset(4);
    }];
    
    self.time = [[UILabel alloc] init];
    self.time.font = [UIFont systemFontOfSize:13 weight:UIFontWeightRegular];
    [self.card addSubview:self.time];
    [self.time mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.title);
        make.centerY.equalTo(self.author);
    }];
    
    self.heartView = [UIButton buttonWithType:UIButtonTypeSystem];
    [self.heartView addTarget:self action:@selector(pressHeartButton:) forControlEvents:UIControlEventTouchUpInside];
    [self.card addSubview:self.heartView];
    [self.heartView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.title);
        make.bottom.equalTo(self.card).offset(-12);
        make.height.mas_equalTo(18);
        make.width.mas_equalTo(20);
    }];
    
    self.heart = [[UILabel alloc] init];
    [self.card addSubview:self.heart];
    self.heart.font = [UIFont systemFontOfSize:14 weight:UIFontWeightRegular];
    [self.heart mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.heartView.mas_right);
        make.centerY.equalTo(self.heartView);
    }];
    
    UIImageView *eyeView = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"eye.fill"]];
    [self.card addSubview:eyeView];
    [eyeView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.card).offset(-12);
        make.height.mas_equalTo(18);
        make.width.mas_equalTo(20);
        make.left.equalTo(self.heartView.mas_right).offset(42);
    }];
    
    self.eye = [[UILabel alloc] init];
    [self.card addSubview:self.eye];
    self.eye.font = [UIFont systemFontOfSize:14 weight:UIFontWeightRegular];
    [self.eye mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(eyeView.mas_right);
        make.centerY.equalTo(eyeView);
    }];
    
    UIImageView *otherView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"button_share.png"]];
    [self.card addSubview:otherView];
    [otherView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.card).offset(-12);
        make.height.mas_equalTo(18);
        make.width.mas_equalTo(20);
        make.right.equalTo(self.card).offset(-24);
    }];
    
    self.other = [[UILabel alloc] init];
    self.other.font = [UIFont systemFontOfSize:14 weight:UIFontWeightRegular];
    [self.card addSubview:self.other];
    [self.other mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(otherView.mas_right);
        make.centerY.equalTo(otherView);
    }];
}

- (void)pressHeartButton:(UIButton *)btn {
    if (btn.tag == 101) {
        btn.tag = 102;
        [btn setImage:[UIImage systemImageNamed:@"heart.fill"] forState:UIControlStateNormal];
        NSString *num =  self.heart.text;
        NSInteger count = [num intValue] + 1;
        self.model.heart++;
        self.model.isHeart = YES;
        self.heart.text = [NSString stringWithFormat:@"%lu", count];
    } else {
        btn.tag = 101;
        [btn setImage:[UIImage systemImageNamed:@"heart"] forState:UIControlStateNormal];
        NSString *num =  self.heart.text;
        NSInteger count = [num intValue] - 1;
        self.model.heart--;
        self.model.isHeart = NO;
        self.heart.text = [NSString stringWithFormat:@"%lu", count];
    }
}

- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}


- (void)configWithModel:(SharePassageModel *)model {
    self.model = model;
    self.title.text = model.title;
    self.picture.image = [UIImage imageNamed:model.picture];
    self.author.text = model.author;
    self.desc.text = model.desc;
    self.time.text = model.time;
    self.heart.text = [NSString stringWithFormat:@"%lu", model.heart];
    self.eye.text = [NSString stringWithFormat:@"%lu", model.eye];
    self.other.text = [NSString stringWithFormat:@"%lu", model.other];
    
    if (self.model.isHeart == NO) {
        self.heartView.tag = 101;
        [self.heartView setImage:[UIImage systemImageNamed:@"heart"] forState:UIControlStateNormal];
    } else {
        self.heartView.tag = 102;
        [self.heartView setImage:[UIImage systemImageNamed:@"heart.fill"] forState:UIControlStateNormal];
    }
}

@end
