import 'package:go_router/go_router.dart';

import '../features/about/view/about_page.dart';
import '../features/counter/view/counter_page.dart';
import '../features/settings/view/settings_page.dart';

/// 定义全局可用的路由名称，方便在页面中引用并保持一致。
enum AppRoute {
  home,
  settings,
  about,
}

/// 创建项目使用的 GoRouter 实例，集中管理所有页面跳转规则。
GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: '/',
        name: AppRoute.home.name,
        builder: (context, state) => const CounterPage(),
      ),
      GoRoute(
        path: '/settings',
        name: AppRoute.settings.name,
        builder: (context, state) => const SettingsPage(),
      ),
      GoRoute(
        path: '/about',
        name: AppRoute.about.name,
        builder: (context, state) {
          // 从查询参数或额外数据中读取要展示的信息。
          final message =
              state.uri.queryParameters['message'] ?? '欢迎来到学习示例！';
          final fromRoute = state.extra is String ? state.extra as String : null;
          return AboutPage(
            message: message,
            from: fromRoute,
          );
        },
      ),
    ],
  );
}
