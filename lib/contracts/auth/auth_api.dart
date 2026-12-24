import 'package:injectable/injectable.dart';
import 'package:partner/core/api/api_client.dart';
import 'auth_models.dart';

@singleton
class AuthApi {
  AuthApi({required ApiClient client}) : _client = client;

  final ApiClient _client;

  Future<AuthSessionDto> login({
    required String loginAccount,
    required String password,
  }) => _client.post<AuthSessionDto>(
    'auth/login',
    body: {'login_account': loginAccount, 'password': password},
    decode: (json) => AuthSessionDto.fromJson(json as Map<String, dynamic>),
  );

  Future<PartnerProfileDto> me() => _client.get<PartnerProfileDto>(
    'auth/me',
    decode: (json) => PartnerProfileDto.fromJson(json as Map<String, dynamic>),
  );

  Future<dynamic> logout() => _client.post<dynamic>('auth/logout');

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) => _client.post<dynamic>(
    'auth/password',
    body: {'old_password': oldPassword, 'new_password': newPassword},
  );
}
