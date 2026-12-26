import 'package:injectable/injectable.dart';
import 'package:partner/core/auth/session_store.dart';
import 'auth_api.dart';
import 'auth_models.dart';
import 'auth_repository.dart';

@LazySingleton(as: AuthRepository)
class HttpAuthRepository implements AuthRepository {
  HttpAuthRepository({
    required AuthApi authApi,
    required SessionStore sessionStore,
  }) : _authApi = authApi,
       _sessionStore = sessionStore;

  final AuthApi _authApi;
  final SessionStore _sessionStore;

  @override
  Future<String?> accessToken() => _sessionStore.readToken();

  @override
  Future<PartnerProfileDto> login({
    required String loginAccount,
    required String password,
  }) async {
    final session = await _authApi.login(
      loginAccount: loginAccount,
      password: password,
    );
    await _sessionStore.writeToken(session.token);
    await _sessionStore.writeSubjectId(session.partner.id);
    return session.partner;
  }

  @override
  Future<PartnerProfileDto> loadProfile() => _authApi.me();

  @override
  Future<void> logout() async {
    try {
      await _authApi.logout();
    } finally {
      await _sessionStore.clear();
    }
  }

  @override
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) => _authApi.changePassword(
    oldPassword: oldPassword,
    newPassword: newPassword,
  );
}
