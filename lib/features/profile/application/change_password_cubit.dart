import 'package:injectable/injectable.dart';
import 'package:partner/contracts/auth/auth_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

class ChangePasswordState {
  const ChangePasswordState({this.submitting = false, this.error});

  final bool submitting;

  /// 失败时的错误码：后端业务码或 ApiErrorType 名称
  final String? error;
}

@injectable
class ChangePasswordCubit extends SafeCubit<ChangePasswordState> {
  ChangePasswordCubit({required AuthRepository repository})
    : _repository = repository,
      super(const ChangePasswordState());

  final AuthRepository _repository;

  /// 提交修改密码，成功返回 true。
  ///
  /// 服务端改密成功后该合作方全部旧会话立即失效（含当前会话），
  /// 调用方负责清理本地登录态并回到登录页。
  Future<bool> submit({
    required String oldPassword,
    required String newPassword,
  }) async {
    if (state.submitting) return false;
    emit(const ChangePasswordState(submitting: true));
    try {
      await _repository.changePassword(
        oldPassword: oldPassword,
        newPassword: newPassword,
      );
      emit(const ChangePasswordState());
      return true;
    } on ApiException catch (e) {
      emit(ChangePasswordState(error: e.code ?? e.type.name));
      return false;
    }
  }
}
