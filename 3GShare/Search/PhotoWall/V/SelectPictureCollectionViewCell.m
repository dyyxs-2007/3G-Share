//
//  SelectPictureCollectionViewCell.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/17.
//

#import "SelectPictureCollectionViewCell.h"
#import <Masonry/Masonry.h>

@interface SelectPictureCollectionViewCell ()
@property (nonatomic, strong) SelectPicture *model;
@property (nonatomic, strong) UIImageView *picture;
@property (nonatomic, strong) UIImageView *selectView;
@end

@implementation SelectPictureCollectionViewCell

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupData];
    }
    return self;
}

- (void)setupData {
    self.contentView.clipsToBounds = YES;
    self.contentView.layer.cornerRadius = 2;
    
    self.picture = [[UIImageView alloc] init];
    [self.contentView addSubview:self.picture];
    [self.picture mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.contentView);
    }];
    
    self.selectView = [[UIImageView alloc] init];
    self.selectView.backgroundColor = [UIColor clearColor];
    self.selectView.tintColor = [UIColor systemGreenColor];
    self.selectView.alpha = 0.8;
    [self.picture addSubview:self.selectView];
    [self.selectView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.contentView).offset(-2);
        make.top.equalTo(self.contentView).offset(2);
        make.height.width.mas_equalTo(28);
    }];
}
//circle
- (void)configWithModel:(SelectPicture *)model {
    self.model = model;
    self.picture.image = [UIImage imageNamed:model.pictureName];
    self.selectView.image = model.isChoose ? [UIImage systemImageNamed:@"checkmark.circle.fill"] : [UIImage systemImageNamed:@"circle"];
    self.picture.alpha = model.isChoose ? 1 : 0.6;
}

@end
