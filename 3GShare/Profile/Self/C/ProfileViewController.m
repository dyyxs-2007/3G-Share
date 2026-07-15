//
//  ProfileViewController.m
//  3GShare
//
//  Created by 秋雨梧桐叶落莳 on 2026/6/7.
//

#import "ProfileViewController.h"
#import "SuggestViewController.h"
#import "ProfileMainModel.h"
#import "SettingViewController.h"
#import "MessegeViewController.h"
#import "ProfileMainCell.h"
#import "PeopleMessegeModel.h"
#import "LaunchScreenViewController.h"
#import "RegisterViewController.h"
#import "UpDataViewController.h"
#import <Masonry/Masonry.h>

@interface ProfileViewController () <UITableViewDelegate, UITableViewDataSource>
@property (nonatomic, strong) UIView *Card;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *section;
@property (nonatomic, strong) MessegeViewController *messege;
@property (nonatomic, strong) SettingViewController *settingVC;
@end

@implementation ProfileViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupData];
    [self setupBar];
    [self setupHead];
    [self setupTableView];
}

- (void)setupTableView {
    self.tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleInsetGrouped];
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    self.tableView.showsVerticalScrollIndicator = NO;
    self.tableView.tintColor = [UIColor systemGroupedBackgroundColor];
    self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [self.tableView registerClass:[ProfileMainCell class] forCellReuseIdentifier:@"cell"];
    [self.view addSubview:self.tableView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(self.view);
        make.top.equalTo(self.Card.mas_bottom);
    }];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    ProfileMainModel *model = self.section[indexPath.row];
    int index = model.index;
    if (index == 0) {
        UpDataViewController *updata = [[UpDataViewController alloc] init];
        [self.navigationController pushViewController:updata animated:YES];
    } else if (index == 1) {
        if (!self.messege) {
            self.messege = [[MessegeViewController alloc] init];
        }
        [self.navigationController pushViewController:self.messege animated:YES];
    } else if (index == 2) {
        SuggestViewController *suggest = [[SuggestViewController alloc] init];
        [self.navigationController pushViewController:suggest animated:YES];
    } else if (index == 3) {
        [self alert];
    } else if (index == 4) {
        if (!self.settingVC) {
            self.settingVC = [[SettingViewController alloc] init];
        }
        [self.settingVC configWithModel:model.arr];
        [self.navigationController pushViewController:self.settingVC animated:YES];
    } else if (index == 5) {
        [UIView transitionWithView:self.view.window duration:0.5 options:UIViewAnimationOptionTransitionCrossDissolve animations:^{
            UINavigationController *Nav = [[UINavigationController alloc] initWithRootViewController:[[RegisterViewController alloc] init]];
            self.view.window.rootViewController = Nav;
        } completion:nil];
    }
}

- (void)alert {
    UIAlertController *alertController = [UIAlertController alertControllerWithTitle:nil message:@"暂无消息" preferredStyle:UIAlertControllerStyleAlert];
    [self presentViewController:alertController animated:YES completion:nil];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.7 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self dismissViewControllerAnimated:YES completion:nil];
    });
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.section.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    ProfileMainCell *cell = [tableView dequeueReusableCellWithIdentifier:@"cell" forIndexPath:indexPath];
    [cell configWithModel:self.section[indexPath.row]];
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 56;
}

- (void)setupHead {
    UIView *card = [[UIView alloc] init];
    self.Card = card;
    card.backgroundColor = [UIColor whiteColor];
    [self.view addSubview:card];
    [card mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.view);
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop);
        make.height.mas_equalTo(180);
    }];
    UIImageView *head = [[UIImageView alloc] initWithImage:[[UIImage imageNamed:@"works_head"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal]];
    head.clipsToBounds = YES;
    head.layer.cornerRadius = 6;
    [card addSubview:head];
    [head mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(card);
        make.height.width.mas_equalTo(120);
        make.left.equalTo(card).offset(25);
    }];
    
    UILabel *name = [[UILabel alloc] init];
    name.text = @"share小荣";
    name.font = [UIFont systemFontOfSize:20];
    [card addSubview:name];
    [name mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(head.mas_right).offset(20);
        make.top.equalTo(head).offset(4);
    }];
    
    UILabel *file = [[UILabel alloc] init];
    file.text = @"编程/技术爱好者";
    file.font = [UIFont systemFontOfSize:16];
    [card addSubview:file];
    [file mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(head.mas_right).offset(20);
        make.top.equalTo(name.mas_bottom).offset(6);
    }];
    
    UILabel *desc = [[UILabel alloc] init];
    desc.text = @"开心了就笑，不开心了就过会再笑";
    desc.font = [UIFont systemFontOfSize:14 weight:UIFontWeightMedium];
    [card addSubview:desc];
    [desc mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(head.mas_right).offset(20);
        make.top.equalTo(file.mas_bottom).offset(8);
    }];
    
    UIImageView *img1 = [[UIImageView alloc] initWithImage:[[UIImage imageNamed:@"img1"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal]];
    [card addSubview:img1];
    [img1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(name);
        make.height.mas_equalTo(20);
        make.width.mas_equalTo(20);
        make.bottom.equalTo(head).offset(-4);
    }];
    
    UILabel *num1 = [[UILabel alloc] init];
    num1.text = @"15";
    num1.textColor = [UIColor systemCyanColor];
    [card addSubview:num1];
    [num1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(img1.mas_right).offset(6);
        make.centerY.equalTo(img1);
    }];
    
    UIImageView *img2 = [[UIImageView alloc] initWithImage:[[UIImage imageNamed:@"button_zan"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal]];
    [card addSubview:img2];
    [img2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(img1.mas_right).offset(48);
        make.height.mas_equalTo(20);
        make.width.mas_equalTo(20);
        make.bottom.equalTo(head).offset(-4);
    }];
    
    UILabel *num2 = [[UILabel alloc] init];
    num2.text = @"120";
    num2.textColor = [UIColor systemCyanColor];
    [card addSubview:num2];
    [num2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(img2.mas_right).offset(6);
        make.centerY.equalTo(img2);
    }];
    
    UIImageView *img3 = [[UIImageView alloc] initWithImage:[[UIImage imageNamed:@"button_guanzhu"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal]];
    [card addSubview:img3];
    [img3 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(img2.mas_right).offset(56);
        make.height.mas_equalTo(18);
        make.width.mas_equalTo(20);
        make.bottom.equalTo(head).offset(-4);
    }];
    
    UILabel *num3 = [[UILabel alloc] init];
    num3.text = @"89";
    num3.textColor = [UIColor systemCyanColor];
    [card addSubview:num3];
    [num3 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(img3.mas_right).offset(6);
        make.centerY.equalTo(img3);
    }];
    
}

- (void)setupBar {
    UINavigationBarAppearance *apperance = [[UINavigationBarAppearance alloc] init];
    apperance.backgroundImage = [[UIImage imageNamed:@"background_main"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    apperance.shadowColor = nil;
    apperance.shadowImage = nil;
    self.navigationController.navigationBar.standardAppearance = apperance;
    self.navigationController.navigationBar.scrollEdgeAppearance = apperance;
    self.view.backgroundColor = [UIColor secondarySystemBackgroundColor];
    UILabel *label = [[UILabel alloc] init];
    label.text = @"个人信息";
    label.textColor = [UIColor whiteColor];
    label.font = [UIFont systemFontOfSize:23 weight:UIFontWeightRegular];
    self.navigationItem.titleView = label;
}

- (void)setupData {
    self.section = [NSMutableArray array];
    NSArray *arr1 = @[
        @"我上传的",
        @"我的信息",
        @"我推荐的",
        @"院系通知",
        @"设置",
        @"退出"
    ];
    NSArray *photo = @[
        @"img2",
        @"img4",
        @"button_zan",
        @"img5",
        @"img6",
        @"img7"
    ];
    NSArray *arr2 = @[
        @"接收新消息通知",
        @"通知显示栏",
        @"声音",
        @"震动",
        @"关注更新",
    ];
    for (int i = 0; i < arr1.count; i++) {
        ProfileMainModel *model = [[ProfileMainModel alloc] init];
        model.photo = photo[i];
        model.titleText = arr1[i];
        model.index = i;
        model.arr = [NSMutableArray array];
        for (int j = 0; j < arr2.count; j++) {
            SettingTempModel *temp = [[SettingTempModel alloc] init];
            temp.titleText = arr2[j];
            temp.isOpen = NO;
            [model.arr addObject:temp];
        }
        [self.section addObject:model];
    }
    
}

@end
