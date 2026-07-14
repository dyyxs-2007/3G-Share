//
//  FollowFocusCell.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/14.
//

#import "FollowFocusCell.h"
#import <Masonry/Masonry.h>

@interface FollowFocusCell ()
@property (nonatomic, strong) PeopleMessegeModel *model;
@property (nonatomic, strong) UIImageView *photo;
@property (nonatomic, strong) UILabel *name;
@property (nonatomic, strong) UIImageView *Follow;
@end

@implementation FollowFocusCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.photo = [[UIImageView alloc] init];
    self.photo.clipsToBounds = YES;
    self.photo.layer.cornerRadius = 6;
    [self.contentView addSubview:self.photo];
    [self.photo mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.contentView).offset(20);
        make.height.width.mas_equalTo(60);
        make.centerY.equalTo(self.contentView);
    }];
    
    self.name = [[UILabel alloc] init];
    self.name.font = [UIFont systemFontOfSize:19];
    [self.contentView addSubview:self.name];
    [self.name mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.photo.mas_right).offset(12);
        make.centerY.equalTo(self.contentView);
    }];
    
    self.Follow = [[UIImageView alloc] init];
    [self.contentView addSubview:self.Follow];
    [self.Follow mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.contentView).offset(-20);
        make.centerY.equalTo(self.contentView);
        make.width.mas_equalTo(72);
        make.height.mas_equalTo(32);
    }];
}

- (void)awakeFromNib {
    [super awakeFromNib];
}
- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}

- (void)configWithModel:(PeopleMessegeModel *)model {
    self.model = model;
    self.photo.image = [[UIImage imageNamed:model.photo] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    self.name.text = model.name;
    self.Follow.image = [model.isFollow ? [UIImage imageNamed:@"guanzhu_pressed"] : [UIImage imageNamed:@"guanzhu_normal"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
}

@end
