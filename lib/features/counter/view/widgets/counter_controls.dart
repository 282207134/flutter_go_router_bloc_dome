import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/counter_bloc.dart';
import '../../bloc/counter_event.dart';

/// 计数器控制面板，包含加一、减一与重置三个操作按钮。
class CounterControls extends StatelessWidget {
  const CounterControls({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<CounterBloc>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        FilledButton(
          onPressed: () => bloc.add(const CounterDecrementPressed()),
          child: const Text('减一'),
        ),
        FilledButton(
          onPressed: () => bloc.add(const CounterResetPressed()),
          child: const Text('重置'),
        ),
        FilledButton(
          onPressed: () => bloc.add(const CounterIncrementPressed()),
          child: const Text('加一'),
        ),
      ],
    );
  }
}
