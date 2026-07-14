//
//  OutMessegeCell.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/14.
//

#import "OutMessegeCell.h"
#import <Masonry/Masonry.h>

@interface OutMessegeCell ()
@property (nonatomic, copy) NSString *titleText;
@property (nonatomic, strong) UILabel *label;
@end

@implementation OutMessegeCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    UILabel *label = [[UILabel alloc] init];
    self.label = label;
    label.font = [UIFont systemFontOfSize:18];
    [self.contentView addSubview:label];
    [label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.contentView).offset(16);
        make.centerY.equalTo(self.contentView);
    }];
    UIImageView *right = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"chevron.right"]];
    [self.contentView addSubview:right];
    [right mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentView);
        make.width.mas_equalTo(12);
        make.height.mas_equalTo(16);
        make.right.equalTo(self.contentView).offset(-24);
    }];
}

- (void)configWithModel:(NSString *)str {
    self.titleText = str;
    self.label.text = str;
}

- (void)awakeFromNib {
    [super awakeFromNib];
}
- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}

@end
