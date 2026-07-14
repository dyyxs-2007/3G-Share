//
//  SharePushTableViewCell.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/16.
//

#import "SharePushTableViewCell.h"
#import <Masonry/Masonry.h>

@interface SharePushTableViewCell ()
@property (nonatomic, strong) UILabel *labelText;
@end

@implementation SharePushTableViewCell


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.labelText = [[UILabel alloc] init];
    [self.contentView addSubview:self.labelText];
    [self.labelText mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.contentView).offset(4);
        make.centerY.equalTo(self.contentView);
    }];
}

- (void)configWithTitle:(NSString *)titleText {
    self.labelText.text = titleText;
}

- (void)awakeFromNib {
    [super awakeFromNib];
}
- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}
@end
