//
//  SearchItemsCollectionViewCell.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/11.
//

#import "SearchItemsCollectionViewCell.h"
#import <Masonry/Masonry.h>

@interface SearchItemsCollectionViewCell ()
@property (nonatomic, strong) UIView *card;
@property (nonatomic, strong) UILabel *label;
@property (nonatomic, strong) LabelSectionModel *model;
@end

@implementation SearchItemsCollectionViewCell

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.card = [[UIView alloc] init];
    self.card.backgroundColor = [UIColor whiteColor];
    self.card.clipsToBounds = YES;
    self.card.layer.cornerRadius = 12;
    [self.contentView addSubview:self.card];
    [self.card mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.contentView);
    }];
    
    self.label = [[UILabel alloc] init];
    self.label.numberOfLines = 1;
    [self.label sizeToFit];
    [self.card addSubview:self.label];
    [self.label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.card).inset(4);
        make.bottom.top.equalTo(self.card).inset(8);
    }];
}

- (void)configWithModel:(LabelSectionModel *)model {
    self.model = model;
    self.label.text = model.text;
    self.card.backgroundColor = self.model.isPush ? [UIColor systemCyanColor] : [UIColor whiteColor];
}

@end
