import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// 关于页面，根据路由传入的参数展示不同文案。
class AboutPage extends StatelessWidget {
  const AboutPage({
    super.key,
    required this.message,
    this.from,
  });

  /// 外部传入的问候语，通过路由 query 参数获得。
  final String message;

  /// 用于展示导航来源（通过 extra 传递），帮助理解参数传递方式。
  final String? from;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('关于本示例'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '项目简介',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            const Text(
              '本页展示如何通过 go_router 接收页面参数，并结合 Bloc 完成全局状态管理。',
            ),
            const SizedBox(height: 24),
            Text(
              '路由消息：$message',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            if (from != null) ...[
              const SizedBox(height: 12),
              Text('来源页面：$from'),
            ],
            const Spacer(),
            FilledButton.icon(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back),
              label: const Text('返回上一页'),
            ),
          ],
        ),
      ),
    );
  }
}
