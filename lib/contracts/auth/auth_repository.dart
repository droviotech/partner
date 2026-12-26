import 'auth_models.dart';

abstract class AuthRepository {
  Future<String?> accessToken();
  Future<PartnerProfileDto> login({
    required String loginAccount,
    required String password,
  });
  Future<PartnerProfileDto> loadProfile();
  Future<void> logout();
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  });
}
