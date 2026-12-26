import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

abstract class SessionStore {
  Future<String?> readToken();
  Future<void> writeToken(String token);
  Future<int?> readSubjectId();
  Future<void> writeSubjectId(int subjectId);
  Future<void> clear();
}

@LazySingleton(as: SessionStore)
class SecureSessionStore implements SessionStore {
  SecureSessionStore({FlutterSecureStorage? storage})
    : _storage = storage ?? FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  static const _tokenKey = 'auth_token';
  static const _subjectKey = 'auth_subject_id';

  @override
  Future<String?> readToken() => _storage.read(key: _tokenKey);

  @override
  Future<void> writeToken(String token) =>
      _storage.write(key: _tokenKey, value: token);

  @override
  Future<int?> readSubjectId() async {
    final raw = await _storage.read(key: _subjectKey);
    return raw == null ? null : int.tryParse(raw);
  }

  @override
  Future<void> writeSubjectId(int subjectId) =>
      _storage.write(key: _subjectKey, value: subjectId.toString());

  @override
  Future<void> clear() async {
    await _storage.delete(key: _tokenKey);
    await _storage.delete(key: _subjectKey);
  }
}
