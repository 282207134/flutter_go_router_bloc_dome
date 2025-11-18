import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app.dart';
import 'app_bloc_observer.dart';

/// 应用程序入口，负责初始化 Flutter 环境与 Bloc 观察者。
void main() {
  // 确保 Flutter 框架完成初始化，避免在运行前出现绑定错误。
  WidgetsFlutterBinding.ensureInitialized();

  // 使用自定义的 Bloc 观察者，便于在调试时打印事件与状态流转。
  Bloc.observer = AppBlocObserver();

  // 启动根组件。
  runApp(const GoRouterBlocApp());
}
