# HarmonyOS 3.0 聊天应用

这是一个基于鸿蒙3.0系统开发的聊天应用，包含用户信息管理和聊天室功能，支持发送表情。

## 功能特性

### 1. 用户信息管理
- 设置用户头像
- 修改用户昵称
- 查看用户状态

### 2. 聊天室功能
- 发送和接收文本消息
- 支持发送表情
- 消息时间显示
- 消息气泡样式区分

### 3. 表情功能
- 集成自定义表情库
- 支持最近使用表情
- 支持表情分类查看

## 技术架构

- **开发语言**: ArkTS
- **开发框架**: HarmonyOS 3.0
- **UI框架**: ArkUI
- **构建工具**: DevEco Studio

## 项目结构

```
harmony-chat-app/
├── entry/
│   ├── src/
│   │   ├── main/
│   │   │   ├── ets/
│   │   │   │   ├── EntryAbility.ts
│   │   │   │   ├── model/
│   │   │   │   │   ├── UserInfo.ts
│   │   │   │   │   └── ChatMessage.ts
│   │   │   │   ├── pages/
│   │   │   │   │   ├── Index.ets
│   │   │   │   │   ├── UserInfoPage.ets
│   │   │   │   │   └── ChatRoomPage.ets
│   │   │   │   ├── components/
│   │   │   │   │   └── EmojiPicker.ets
│   │   │   │   └── common/
│   │   │   │       └── CommonConstants.ts
│   │   │   ├── resources/
│   │   │   │   └── base/
│   │   │   │       ├── media/
│   │   │   │       │   ├── media.json
│   │   │   │       │   └── *.png
│   │   │   │       └── string/
│   │   │   └── config.json
│   │   └── test/
│   ├── hvigorfile.ts
│   └── tsconfig.json
├── library/
│   ├── src/
│   │   └── main/
│   │       ├── java/
│   │       │   └── com/tb/emoji/
│   │       │       ├── Emoji.java
│   │       │       ├── EmojiUtil.java
│   │       │       ├── EmojiIndicatorView.java
│   │       │       ├── FaceFragment.java
│   │       │       └── RecentEmojiManager.java
│   │       ├── res/
│   │       │   └── drawable/
│   │       └── AndroidManifest.xml
│   └── build.gradle
├── hvigorfile.ts
├── oh-package.json5
└── .gitignore
```

## 安装和运行

### 环境要求
- DevEco Studio 3.0 或以上版本
- HarmonyOS SDK 3.0 或以上版本
- JDK 1.8 或以上版本

### 安装步骤

1. 克隆项目到本地
```bash
git clone <项目地址>
```

2. 打开DevEco Studio，导入项目

3. 配置HarmonyOS SDK路径

4. 连接鸿蒙设备或启动模拟器

5. 编译并运行项目

## 使用说明

### 1. 用户信息管理
- 点击主页面的"用户信息管理"按钮
- 点击头像区域可以更换头像
- 在输入框中输入新的昵称，点击保存按钮

### 2. 聊天室功能
- 点击主页面的"进入聊天室"按钮
- 在输入框中输入消息内容
- 点击表情图标可以选择表情
- 点击发送按钮发送消息

### 3. 表情功能
- 点击表情图标打开表情选择器
- 选择表情后，表情会自动插入到输入框中
- 点击删除按钮可以删除输入框中的内容

## 开发说明

### 1. 表情库集成
- 表情库位于`library/`目录下
- 表情图片资源位于`library/src/main/res/drawable/`目录下
- 表情文本对应关系定义在`EmojiUtil.java`文件中

### 2. 数据管理
- 用户信息使用单例模式管理
- 聊天消息使用单例模式管理
- 最近使用表情使用SharedPreferences存储

### 3. UI组件
- 使用ArkUI的声明式UI框架
- 自定义表情选择器组件
- 支持响应式布局

## 版本历史

- v1.0.0 (2023-10-01): 初始版本，包含基本的聊天功能和表情支持

## 许可证

MIT License

## 作者

...