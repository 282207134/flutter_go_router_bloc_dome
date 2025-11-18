import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_event.dart';
import 'counter_state.dart';

/// 计数器业务逻辑组件（Bloc），处理事件并产出新的状态。
class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState.initial()) {
    // 注册事件处理函数，每种事件对应一种状态变更。
    on<CounterIncrementPressed>(_onIncrement);
    on<CounterDecrementPressed>(_onDecrement);
    on<CounterResetPressed>(_onReset);
  }

  /// 处理“加一”事件：计数器值 +1，并更新提示文案。
  void _onIncrement(
    CounterIncrementPressed event,
    Emitter<CounterState> emit,
  ) {
    final nextValue = state.value + 1;
    emit(
      state.copyWith(
        value: nextValue,
        status: '已向上累加，当前值为 $nextValue',
      ),
    );
  }

  /// 处理“减一”事件：计数器值 -1，防止出现过低时给出提示。
  void _onDecrement(
    CounterDecrementPressed event,
    Emitter<CounterState> emit,
  ) {
    final nextValue = state.value - 1;
    emit(
      state.copyWith(
        value: nextValue,
        status: nextValue < 0 ? '数值小于 0，请注意！' : '已向下递减，当前值为 $nextValue',
      ),
    );
  }

  /// 处理“重置”事件：将计数器恢复至初始状态。
  void _onReset(
    CounterResetPressed event,
    Emitter<CounterState> emit,
  ) {
    emit(
      state.copyWith(
        value: 0,
        status: '已重置计数器，准备重新开始',
      ),
    );
  }
}
