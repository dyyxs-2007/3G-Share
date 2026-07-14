//
//  SharePushHeaderFooterView.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/16.
//

#import "SharePushHeaderFooterView.h"
#import <Masonry/Masonry.h>

@interface SharePushHeaderFooterView ()
@property (nonatomic, strong) UILabel *labelText;
@property (nonatomic, assign) BOOL isFold;
@property (nonatomic, strong) UIImageView *arrow;
@end

@implementation SharePushHeaderFooterView

- (instancetype)initWithReuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithReuseIdentifier:reuseIdentifier];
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
    
    self.arrow = [[UIImageView alloc] init];
    self.arrow.image = [UIImage systemImageNamed:@"arrow.right"];
    [self.contentView addSubview:self.arrow];
    [self.arrow mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.contentView).offset(-6);
        make.centerY.equalTo(self.contentView);
    }];
    
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tapped)];
    [self addGestureRecognizer:tap];
}

- (void)configWithTitle:(NSString *)title andMode:(BOOL)isFlod {
    self.labelText.text = title;
    self.isFold = isFlod;
    self.arrow.transform = self.isFold ? CGAffineTransformIdentity : CGAffineTransformMakeRotation(M_PI_2);
}

- (void)tapped {
    if (self.changeHead) {
        self.isFold = !self.isFold;
        [UIView animateWithDuration:0.25 animations:^{
                self.arrow.transform = self.isFold ? CGAffineTransformIdentity : CGAffineTransformMakeRotation(M_PI_2);
            }];
        self.changeHead(self.isFold);
    }
}

@end
