import 'package:flutter_bloc/flutter_bloc.dart';

/// 自定义的 Bloc 观察者，用于追踪事件、状态与错误，帮助学习 Bloc 工作流程。
class AppBlocObserver extends BlocObserver {
  @override
  void onEvent(Bloc bloc, Object? event) {
    super.onEvent(bloc, event);
    // 打印 Bloc 名称与触发的事件，方便观察交互行为。
    // ignore: avoid_print
    print('[Bloc Event] ${bloc.runtimeType} -> $event');
  }

  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
    // 打印状态变化，从旧状态到新状态的完整信息。
    // ignore: avoid_print
    print('[Bloc Change] ${bloc.runtimeType} : ${change.currentState} => ${change.nextState}');
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    // 出现错误时打印详细堆栈，便于排查问题。
    // ignore: avoid_print
    print('[Bloc Error] ${bloc.runtimeType} : $error');
    super.onError(bloc, error, stackTrace);
  }
}
