import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/auth/auth_models.dart';
import 'package:partner/contracts/auth/auth_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/features/profile/application/change_password_cubit.dart';

class _FakeAuthRepository implements AuthRepository {
  _FakeAuthRepository({this.error});

  final ApiException? error;
  String? lastOldPassword;
  String? lastNewPassword;
  int changePasswordCalls = 0;

  @override
  Future<String?> accessToken() async => null;

  @override
  Future<PartnerProfileDto> login({
    required String loginAccount,
    required String password,
  }) => throw UnimplementedError();

  @override
  Future<PartnerProfileDto> loadProfile() => throw UnimplementedError();

  @override
  Future<void> logout() async {}

  @override
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    changePasswordCalls += 1;
    lastOldPassword = oldPassword;
    lastNewPassword = newPassword;
    if (error != null) throw error!;
  }
}

void main() {
  test('提交成功返回 true 并记录提交的密码', () async {
    final repository = _FakeAuthRepository();
    final cubit = ChangePasswordCubit(repository: repository);
    addTearDown(cubit.close);

    final ok = await cubit.submit(
      oldPassword: 'OldPassw0rd!',
      newPassword: 'NewPassw0rd!',
    );

    expect(ok, isTrue);
    expect(repository.changePasswordCalls, 1);
    expect(repository.lastOldPassword, 'OldPassw0rd!');
    expect(repository.lastNewPassword, 'NewPassw0rd!');
    expect(cubit.state.submitting, isFalse);
    expect(cubit.state.error, isNull);
  });

  test('当前密码错误时返回后端业务码', () async {
    final cubit = ChangePasswordCubit(
      repository: _FakeAuthRepository(
        error: const ApiException(
          type: ApiErrorType.business,
          statusCode: 400,
          code: 'PARTNER_PASSWORD_INCORRECT',
          message: '当前密码不正确',
        ),
      ),
    );
    addTearDown(cubit.close);

    final ok = await cubit.submit(
      oldPassword: 'WrongPassw0rd!',
      newPassword: 'NewPassw0rd!',
    );

    expect(ok, isFalse);
    expect(cubit.state.error, 'PARTNER_PASSWORD_INCORRECT');
    expect(cubit.state.submitting, isFalse);
  });

  test('网络异常时以错误类型作为错误码', () async {
    final cubit = ChangePasswordCubit(
      repository: _FakeAuthRepository(
        error: const ApiException(type: ApiErrorType.network),
      ),
    );
    addTearDown(cubit.close);

    final ok = await cubit.submit(
      oldPassword: 'OldPassw0rd!',
      newPassword: 'NewPassw0rd!',
    );

    expect(ok, isFalse);
    expect(cubit.state.error, 'network');
  });
}
