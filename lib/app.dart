import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';

import 'features/counter/bloc/counter_bloc.dart';
import 'routes/app_router.dart';

/// 应用的根组件，负责提供全局 Bloc 与路由配置。
class GoRouterBlocApp extends StatefulWidget {
  const GoRouterBlocApp({super.key});

  @override
  State<GoRouterBlocApp> createState() => _GoRouterBlocAppState();
}

class _GoRouterBlocAppState extends State<GoRouterBlocApp> {
  late final CounterBloc _counterBloc;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    // 初始化计数器 Bloc，供全局页面共享。
    _counterBloc = CounterBloc();
    // 生成全局路由对象，集中管理所有页面。
    _router = createAppRouter();
  }

  @override
  void dispose() {
    // 退出时及时释放 Bloc，避免内存泄漏。
    _counterBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _counterBloc,
      // MaterialApp.router 是结合 go_router 的推荐写法。
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'go_router + Bloc 学习项目',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        routerConfig: _router,
        // 默认使用中文，方便学习者理解。
        locale: const Locale('zh', 'CN'),
        supportedLocales: const [
          Locale('zh', 'CN'),
          Locale('en', 'US'),
        ],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
      ),
    );
  }
}
