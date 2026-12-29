# 3G-Share · iOS 社交分享客户端仿写

> 基于 **Objective-C + UIKit** 纯代码构建的原创内容与灵感分享类 iOS 客户端仿写项目。  
> 按功能模块划分 MVC 结构，完整覆盖启动登录、首页信息流与双向点赞、搜索标签与作品上传、多选照片墙以及仿微信自适应气泡私信聊天等核心交互场景。

![Platform](https://img.shields.io/badge/Platform-iOS%2018.0%2B-2F5D46?style=flat-square)
![Language](https://img.shields.io/badge/Language-Objective--C-8C4A6A?style=flat-square)
![Architecture](https://img.shields.io/badge/Architecture-MVC%20%2B%20Masonry-575046?style=flat-square)
![Dependency](https://img.shields.io/badge/Deps-CocoaPods-4A5568?style=flat-square)

---

## 功能模块

- **启动页与登录注册（`Register`）**：启动封面经 GCD 延迟 `0.3s` 后以 `CrossDissolve` 淡入切换至登录注册流；支持新账号注册、登录校验与键盘弹出防遮挡上移。
- **首页信息流（`Home`）**：顶部无限轮播 Banner（`tableHeaderView`）+ 作品卡片列表；支持点击进入详情页并累加浏览量，详情页点赞通过共享模型与 Block 回调双向同步至首页列表。
- **搜索与作品上传（`Search`）**：
  - 搜索主页基于多组 `UICollectionView` 管理分类、推荐与时间标签；
  - 上传页实现可点击展开/折叠的下拉分类菜单（动态更新 `UITableView` 高度约束）；
  - 集成多选照片墙（`PhotoWall`），选中项高亮清晰显示并回传首图作为发布封面。
- **文章与活动（`Passage` / `Activity`）**：多频道图文内容流与活动列表展示。
- **个人中心与私信（`Profile`）**：
  - 包含我的上传、消息通知、新关注列表、私信对话及多项设置（资料编辑、密码修改、消息提醒）；
  - 私信聊天室实现**仿微信自适应左右消息气泡**，支持键盘弹出时基于 `UIKeyboardFrameEndUserInfoKey` 动态调整输入框约束并自动滚至最新消息。

---

## 核心技术亮点

- **自适应左右消息气泡（`BubbleTableViewCell`）**：单套自定义 Cell 根据 `BubbleModel.isSender` 调用 `leftMasonry` / `rightMasonry` 重建 Masonry 约束，由多行 `UILabel` 内容撑开气泡容器并限制最大宽度（屏幕宽度 65%）。
- **键盘联动布局优化**：相比直接修改 `view.bounds`，私信页通过监听 `UIKeyboardWillShowNotification` / `UIKeyboardWillHideNotification` 实时更新底部输入卡片约束，兼顾 `UITableView` 自动压缩与滚底动画。
- **折叠式下拉选择器**：结合 `UITableViewHeaderFooterView` 点击手势、布尔折叠状态 `isFold` 与 `mas_updateConstraints` 实时平滑变更表格高度。
- **多页状态保持**：在用户数据单例 `UserInstance` 之外，在个人中心对次级设置/关注页采用控制器实例持有策略，保证无持久化场景下反复进出页面仍保留操作状态。

---

## 目录结构

```text
3G-Share/
├── Podfile
├── 3GShare.xcworkspace
└── 3GShare/
    ├── SceneDelegate.{h,m}            # 启动页过渡与主 TabBar 容器装配
    ├── Instance/                      # UserInstance 全局用户状态单例
    ├── Register/                      # 启动页、登录/注册与用户账号模型
    ├── Home/                          # 首页信息流、轮播头图与详情页双向点赞
    ├── Search/                        # 多组标签搜索、作品发布折叠菜单与 PhotoWall 多选相册
    ├── Passage/                       # 文章频道页面
    ├── Activity/                      # 活动展示页面
    └── Profile/
        ├── Self/                      # 个人中心主页
        ├── UpData/                    # 我的上传
        ├── Notice/                    # 推荐/通知
        ├── Messege/                   # 新关注列表与仿微信私信气泡聊天室（Talking）
        └── Setting/                   # 基本资料、修改密码与消息设置
```

---

## 运行方式

1. 确保已安装 **Xcode**（Deployment Target 为 iOS 18.6）与 **CocoaPods**。
2. 如需重新安装依赖，在项目根目录执行：
   ```bash
   pod install
   ```
3. 使用 Xcode 打开 **`3GShare.xcworkspace`**（请勿打开 `.xcodeproj`），选择 iOS 18+ 模拟器按 `Cmd + R` 运行。

---

<sub>Early iOS UIKit Practice · by [@dyyxs-2007](https://github.com/dyyxs-2007)</sub>
