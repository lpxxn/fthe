# course_demo 运行说明

## 环境要求

- 已安装 Flutter SDK
- 已完成 `flutter doctor`

## 启动项目

```bash
cd /Users/lipeng/go/src/github.com/lpxxn/flutter-demo/fthe/course_demo
flutter pub get
flutter run
```

## 查看可用设备

```bash
flutter devices
```

如果要指定设备运行，例如在 Chrome 中启动：

```bash
flutter run -d chrome
```

## 运行测试

```bash
cd /Users/lipeng/go/src/github.com/lpxxn/flutter-demo/fthe/course_demo
flutter test
```

## 入口文件

- 应用入口：`lib/main.dart`
- 首页课程目录：`lib/pages/course_home_page.dart`

## 页面说明

- 基础美化阶段：`lib/pages/foundation_showcase_page.dart`
- 常见控件美化：`lib/pages/components_showcase_page.dart`
- 主题系统与皮肤：`lib/pages/theme_showcase_page.dart`
- 开源资源与灵感：`lib/pages/resources_page.dart`
