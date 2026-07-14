//
//  BubbleTableViewCell.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/7/14.
//

#import "BubbleTableViewCell.h"
#import <Masonry/Masonry.h>

@interface BubbleTableViewCell ()
@property (nonatomic, strong) BubbleModel *model;
@property (nonatomic, strong) UIImageView *photo;
@property (nonatomic, strong) UIView *bubbleView;
@property (nonatomic, strong) UILabel *label;
@end

@implementation BubbleTableViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.backgroundColor = [UIColor secondarySystemBackgroundColor];
    self.photo = [[UIImageView alloc] init];
    self.photo.clipsToBounds = YES;
    self.photo.layer.cornerRadius = 4;
    [self.contentView addSubview:self.photo];
    [self.photo mas_makeConstraints:^(MASConstraintMaker *make) {
    }];
    
    self.bubbleView = [[UIView alloc] init];
    self.bubbleView.backgroundColor = [UIColor systemBackgroundColor];
    self.bubbleView.clipsToBounds = YES;
    self.bubbleView.layer.cornerRadius = 5;
    [self.contentView addSubview:self.bubbleView];
    [self.bubbleView mas_makeConstraints:^(MASConstraintMaker *make) {
    }];
    
    self.label = [[UILabel alloc] init];
    self.label.font = [UIFont systemFontOfSize:16];
    self.label.textColor = [UIColor labelColor];
    self.label.numberOfLines = 0;
    [self.bubbleView addSubview:self.label];
    [self.label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.bubbleView).offset(10);
        make.bottom.equalTo(self.bubbleView).offset(-10);
        make.left.equalTo(self.bubbleView).offset(12);
        make.right.equalTo(self.bubbleView).offset(-12);
    }];
}

- (void)awakeFromNib {
    [super awakeFromNib];
}
- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}

- (void)configWithModel:(BubbleModel *)model {
    self.model = model;
    self.photo.image = [[UIImage imageNamed:model.photo] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    self.label.text = model.context;
    model.isSender ? [self rightMasonry] : [self leftMasonry];
}

- (void)leftMasonry {
    [self.photo mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.height.width.mas_equalTo(45);
        make.top.equalTo(self.contentView).offset(10);
        make.left.equalTo(self.contentView).offset(14);
    }];
    [self.bubbleView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.photo.mas_right).offset(12);
        make.top.equalTo(self.contentView).offset(10);
        make.bottom.equalTo(self.contentView).offset(-10);
        make.width.mas_lessThanOrEqualTo(self.bounds.size.width * 0.65);
    }];
    self.bubbleView.backgroundColor = [UIColor systemBackgroundColor];
    self.bubbleView.alpha = 1;
}

- (void)rightMasonry {
    [self.photo mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.height.width.mas_equalTo(45);
        make.top.equalTo(self.contentView).offset(10);
        make.right.equalTo(self.contentView).offset(-14);
    }];
    [self.bubbleView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.photo.mas_left).offset(-12);
        make.top.equalTo(self.contentView).offset(10);
        make.bottom.equalTo(self.contentView).offset(-10);
        make.width.mas_lessThanOrEqualTo(UIScreen.mainScreen.bounds.size.width * 0.65);
    }];
    self.bubbleView.backgroundColor = [UIColor systemGreenColor];
    self.bubbleView.alpha = 0.8;
}

@end
