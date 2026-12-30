# 3G-Share · iOS 社交分享客户端仿写

> 基于 **Objective-C** 与 **UIKit** 纯代码编写的社交分享类 iOS 客户端仿写项目，采用 MVC 分模块组织代码。

![Platform](https://img.shields.io/badge/Platform-iOS%2018.0%2B-2F5D46?style=flat-square)
![Language](https://img.shields.io/badge/Language-Objective--C-8C4A6A?style=flat-square)
![Deps](https://img.shields.io/badge/Deps-Masonry%20%7C%20CocoaPods-575046?style=flat-square)

---

## 主要功能

- **启动页与登录注册**：启动画面短暂展示后淡入切换至登录注册页，支持键盘弹出防遮挡。
- **首页信息流**：顶部轮播图配合图文卡片列表；进入详情页后支持浏览计数与点赞状态双向同步。
- **搜索与发布**：多组分类标签检索；发布页支持下拉折叠分类菜单和多选照片墙。
- **文章与活动**：图文内容与活动列表展示。
- **个人中心与私信**：涵盖我的上传、关注列表、资料与密码设置，以及仿微信左右气泡布局的私信聊天室（支持键盘跟随与自动滚底）。

## 目录结构

```text
3G-Share/
├── Podfile
├── 3GShare.xcworkspace
└── 3GShare/
    ├── SceneDelegate.{h,m}        # 启动过渡与主 TabBar 装配
    ├── Instance/                  # 全局用户状态
    ├── Register/                  # 启动页、登录与注册
    ├── Home/                      # 首页信息流与详情页
    ├── Search/                    # 标签搜索、发布页与照片墙
    ├── Passage/ & Activity/       # 文章与活动页面
    └── Profile/                   # 个人主页、私信聊天室与设置
```

## 运行方式

1. 需要 **Xcode**（iOS 18+ SDK）与 **CocoaPods**。
2. 如需重新安装依赖，在项目根目录执行 `pod install`。
3. 使用 Xcode 打开 **`3GShare.xcworkspace`**，选择模拟器后 `Cmd + R` 运行。

---

<sub>Early iOS Practice · by [@dyyxs-2007](https://github.com/dyyxs-2007)</sub>
