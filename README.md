# go_router + BLoC 学习项目

该示例项目演示了如何在 Flutter 应用中同时使用 [go_router](https://pub.dev/packages/go_router) 和 [flutter_bloc](https://pub.dev/packages/flutter_bloc) 来管理路由与业务状态。所有核心文件均包含中文注释，帮助你快速理解每一段代码的作用。

## 项目特点

- ✅ 使用 `GoRouter` 管理多页面导航与深度链接
- ✅ 使用 `Bloc` 管理业务状态，示例包含计数器与设置页
- ✅ 统一的主题与国际化基础配置
- ✅ 详细的中文文档（见 `docs/项目说明.md`）和代码注释

## 目录结构

```
lib/
├── app.dart                # 顶层应用组件
├── app_bloc_observer.dart  # 观察 Bloc 变化，便于调试
├── main.dart               # 入口文件
├── routes/
│   └── app_router.dart     # GoRouter 路由表
└── features/
    ├── counter/            # 计数器功能模块
    │   ├── bloc/
    │   │   ├── counter_bloc.dart
    │   │   ├── counter_event.dart
    │   │   └── counter_state.dart
    │   └── view/
    │       ├── counter_page.dart
    │       └── widgets/
    │           └── counter_controls.dart
    ├── settings/
    │   └── view/
    │       └── settings_page.dart
    └── about/
        └── view/
            └── about_page.dart
```

## 快速开始

1. 确保已经安装 Flutter SDK（版本 `3.13.0` 或以上）。
2. 在项目根目录执行 `flutter pub get` 安装依赖。
3. 连接模拟器或真机，执行 `flutter run` 启动应用。

启动后你将看到一个带有底部导航的页面，可以体验：

- 计数器页：演示 Bloc 的 `Event` → `State` 流程。
- 设置页：演示 `GoRouter` 的命名路由跳转。
- 关于页：展示路由参数与查询字符串解析。

## 参考文档

- [docs/项目说明.md](docs/%E9%A1%B9%E7%9B%AE%E8%AF%B4%E6%98%8E.md)：项目设计与学习路线指南。
- Flutter 官方文档：[https://flutter.dev](https://flutter.dev)
- go_router 指南：[https://pub.dev/packages/go_router](https://pub.dev/packages/go_router)
- flutter_bloc 文档：[https://bloclibrary.dev](https://bloclibrary.dev)

---

如需进一步扩展该示例，可在 `features/` 目录下新增业务模块，并在 `app_router.dart` 中注册对应路由。