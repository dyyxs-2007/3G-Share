//
//  ProfileMainCell.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/13.
//

#import "ProfileMainCell.h"
#import <Masonry/Masonry.h>

@interface ProfileMainCell ()
@property (nonatomic, strong) ProfileMainModel *model;
@property (nonatomic, strong) UIImageView *photo;
@property (nonatomic, strong) UIImageView *right;
@property (nonatomic, strong) UILabel *label;
@end

@implementation ProfileMainCell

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
    [self.photo mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentView);
        make.left.equalTo(self.contentView).offset(30);
        make.height.width.mas_equalTo(20);
    }];
    self.label = [[UILabel alloc] init];
    self.label.font = [UIFont systemFontOfSize:18];
    [self.contentView addSubview:self.label];
    [self.label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.photo);
        make.left.equalTo(self.photo.mas_right).offset(32);
    }];
    self.right = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"chevron.right"]];
    self.right.tintColor = [UIColor systemGray3Color];
    [self.contentView addSubview:self.right];
    [self.right mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentView);
        make.right.equalTo(self.contentView).offset(-16);
        make.width.mas_equalTo(12);
        make.height.mas_equalTo(16);
    }];
    
}

- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}

- (void)configWithModel:(ProfileMainModel *)model {
    self.model = model;
    self.label.text = model.titleText;
    self.photo.image = [[UIImage imageNamed:model.photo] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
}
@end
