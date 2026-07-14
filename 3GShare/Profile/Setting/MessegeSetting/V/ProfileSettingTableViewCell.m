//
//  ProfileSettingTableViewCell.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/13.
//

#import "ProfileSettingTableViewCell.h"
#import <Masonry/Masonry.h>

@interface ProfileSettingTableViewCell ()
@property (nonatomic, strong) SettingTempModel *model;
@property (nonatomic, strong) UILabel *label;
@property (nonatomic, strong) UIImageView *img;
@end

@implementation ProfileSettingTableViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.label = [[UILabel alloc] init];
    self.label.font = [UIFont systemFontOfSize:17];
    [self.contentView addSubview:self.label];
    [self.label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.contentView).offset(36);
        make.centerY.equalTo(self.contentView);
    }];
    
    self.img = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"checkmark.circle.fill"]];
    [self.contentView addSubview:self.img];
    [self.img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentView);
        make.width.height.mas_equalTo(18);
        make.right.equalTo(self.contentView).offset(-24);
    }];
}

- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}

- (void)configWithModel:(SettingTempModel *)model {
    self.model = model;
    self.label.text = model.titleText;
    self.img.tintColor = model.isOpen ? [UIColor systemCyanColor] : [UIColor systemGrayColor];
}

@end
