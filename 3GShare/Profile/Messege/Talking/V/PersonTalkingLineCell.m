//
//  PersonTalkingLineCell.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/14.
//

#import "PersonTalkingLineCell.h"
#import <Masonry/Masonry.h>

@interface PersonTalkingLineCell ()
@property (nonatomic, strong) TalkingPersonModel *model;
@property (nonatomic, strong) UIImageView *photo;
@property (nonatomic, strong) UILabel *name;
@property (nonatomic, strong) UILabel *lastStr;
@property (nonatomic, strong) UILabel *time;
@end

@implementation PersonTalkingLineCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.photo = [[UIImageView alloc] init];
    [self.contentView addSubview:self.photo];
    self.photo.clipsToBounds = YES;
    self.photo.layer.cornerRadius = 6;
    [self.photo mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.contentView).offset(28);
        make.width.height.mas_equalTo(60);
        make.centerY.equalTo(self.contentView);
    }];
    
    self.name = [[UILabel alloc] init];
    self.name.font = [UIFont systemFontOfSize:19];
    [self.contentView addSubview:self.name];
    [self.name mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.photo).offset(4);
        make.left.equalTo(self.photo.mas_right).offset(16);
    }];
    
    self.time = [[UILabel alloc] init];
    self.time.textColor = [UIColor systemGrayColor];
    self.time.font = [UIFont systemFontOfSize:14 weight:UIFontWeightLight];
    [self.contentView addSubview:self.time];
    [self.time mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.photo);
        make.right.equalTo(self.contentView).offset(-20);
    }];
    
    self.lastStr = [[UILabel alloc] init];
    self.lastStr.font = [UIFont systemFontOfSize:16];
    self.lastStr.textColor = [UIColor systemCyanColor];
    [self.contentView addSubview:self.lastStr];
    [self.lastStr mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.name);
        make.bottom.equalTo(self.photo);
        make.height.mas_equalTo(14);
        make.right.equalTo(self.contentView).offset(-64);
    }];
}

- (void)awakeFromNib {
    [super awakeFromNib];
}
- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}

- (void)configWithModel:(TalkingPersonModel *)model {
    self.model = model;
    self.photo.image = [[UIImage imageNamed:model.photo] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    self.name.text = model.name;
    self.time.text = model.time;
    BubbleModel *bubbleModel = [model.bubble lastObject];
    self.lastStr.text = bubbleModel.context;
}

@end
