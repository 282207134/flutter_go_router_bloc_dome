import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/app_router.dart';
import '../../counter/bloc/counter_bloc.dart';
import '../../counter/bloc/counter_event.dart';

/// 设置页面，展示如何在业务逻辑之外触发 Bloc 事件与路由跳转。
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final counterBloc = context.read<CounterBloc>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('设置页'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            '全局操作',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.home),
              title: const Text('返回计数器'),
              subtitle: const Text('利用 go_router 返回首页并保留当前状态'),
              onTap: () => context.goNamed(AppRoute.home.name),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.restart_alt),
              title: const Text('重置计数器'),
              subtitle: const Text('通过 Bloc 派发事件，让全局计数器归零'),
              onTap: () => counterBloc.add(const CounterResetPressed()),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.info),
              title: const Text('跳转到关于页'),
              subtitle: const Text('演示 query 参数与 extra 传参方式'),
              onTap: () {
                context.goNamed(
                  AppRoute.about.name,
                  queryParameters: {
                    'message': '来自设置页的问候，祝学习顺利！',
                  },
                  extra: AppRoute.settings.name,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
