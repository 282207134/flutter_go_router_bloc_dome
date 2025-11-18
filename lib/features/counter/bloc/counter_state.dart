import 'package:equatable/equatable.dart';

/// 计数器的状态，包含当前计数值与辅助的提示文本。
class CounterState extends Equatable {
  const CounterState({
    required this.value,
    required this.status,
  });

  /// 工厂方法：创建默认的初始状态。
  factory CounterState.initial() => const CounterState(
        value: 0,
        status: '点击加号按钮开始计数',
      );

  /// 当前计数值。
  final int value;

  /// 状态描述文字，展示在界面上帮助理解当前操作。
  final String status;

  /// 便于创建修改后的状态副本。
  CounterState copyWith({
    int? value,
    String? status,
  }) {
    return CounterState(
      value: value ?? this.value,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [value, status];

  @override
  String toString() => 'CounterState(value: $value, status: $status)';
}
