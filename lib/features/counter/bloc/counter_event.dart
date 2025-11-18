import 'package:equatable/equatable.dart';

/// 定义计数器可触发的所有事件，用于通知 Bloc 进行状态更新。
abstract class CounterEvent extends Equatable {
  const CounterEvent();

  @override
  List<Object?> get props => [];
}

/// 用户点击“加一”按钮时派发的事件。
class CounterIncrementPressed extends CounterEvent {
  const CounterIncrementPressed();
}

/// 用户点击“减一”按钮时派发的事件。
class CounterDecrementPressed extends CounterEvent {
  const CounterDecrementPressed();
}

/// 用户点击“重置”按钮时派发的事件，将计数器归零。
class CounterResetPressed extends CounterEvent {
  const CounterResetPressed();
}
