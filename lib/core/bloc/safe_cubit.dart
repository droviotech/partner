import 'package:flutter_bloc/flutter_bloc.dart';

/// 页面销毁后在途请求返回时不再写状态，避免向已关闭的 Cubit 发状态。
abstract class SafeCubit<State> extends Cubit<State> {
  SafeCubit(super.initialState);

  @override
  void emit(State state) {
    if (isClosed) return;
    super.emit(state);
  }
}
