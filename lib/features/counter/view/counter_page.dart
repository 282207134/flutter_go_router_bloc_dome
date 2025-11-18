import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/app_router.dart';
import '../bloc/counter_bloc.dart';
import '../bloc/counter_state.dart';
import 'widgets/counter_controls.dart';

/// 计数器页面，展示 Bloc 状态并提供路由跳转入口。
class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 使用 BlocBuilder 监听 CounterBloc 的状态变化。
    return BlocBuilder<CounterBloc, CounterState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('计数器示例（Bloc + go_router）'),
          ),
          body: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 16),
                Text(
                  '当前计数值：',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  state.value.toString(),
                  style: Theme.of(context).textTheme.displayMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  state.status,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 32),
                // 复用独立的按钮控件，展示组件拆分与事件派发。
                const CounterControls(),
                const SizedBox(height: 32),
                FilledButton.icon(
                  onPressed: () {
                    // 使用命名路由跳转到设置页。
                    context.goNamed(AppRoute.settings.name);
                  },
                  icon: const Icon(Icons.settings),
                  label: const Text('前往设置页（GoRouter）'),
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: () {
                    // 带参数跳转到关于页，演示 queryParameters + extra 的差异。
                    context.goNamed(
                      AppRoute.about.name,
                      queryParameters: {
                        'message': '通过 query 参数传递的问候语',
                      },
                      extra: AppRoute.home.name,
                    );
                  },
                  icon: const Icon(Icons.info_outline),
                  label: const Text('了解更多（跳转关于页）'),
                ),
                const Spacer(),
                Text(
                  '提示：在终端查看 BlocObserver 打印，可观察状态流转。',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
