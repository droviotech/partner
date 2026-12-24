import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';
import 'package:partner/contracts/auth/auth_api.dart';
import 'package:partner/contracts/auth/auth_models.dart';
import 'package:partner/contracts/auth/http_auth_repository.dart';
import 'package:partner/core/api/api_client.dart';
import 'package:partner/core/api/api_config.dart';
import 'package:partner/core/auth/session_store.dart';

void main() {
  late Dio dio;
  late DioAdapter adapter;
  late SecureSessionStore sessionStore;
  late HttpAuthRepository repository;

  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    dio = Dio(BaseOptions());
    adapter = DioAdapter(dio: dio);
    final client = ApiClient(
      config: const ApiConfig(
        baseUrl: 'https://dev.drovio.ai/api',
        projectPrefix: '/partner/',
      ),
      dio: dio,
    );
    sessionStore = SecureSessionStore(storage: const FlutterSecureStorage());
    repository = HttpAuthRepository(
      authApi: AuthApi(client: client),
      sessionStore: sessionStore,
    );
  });

  test('登录成功保存 token 与主体 ID 并返回合作方档案', () async {
    adapter.onPost(
      'https://dev.drovio.ai/api/partner/auth/login',
      data: {'login_account': 'own001', 'password': 'secret'},
      (server) => server.reply(200, {
        'token': 't1',
        'partner': {
          'id': 7,
          'code': 'OWN-001',
          'type': 'owner',
          'name': '测试机主',
          'phone': '0800000000',
          'status': 'enabled',
          'login_account': 'own001',
        },
      }),
    );

    final profile = await repository.login(
      loginAccount: 'own001',
      password: 'secret',
    );

    expect(profile.id, 7);
    expect(profile.code, 'OWN-001');
    expect(profile.type, PartnerType.owner);
    expect(await repository.accessToken(), 't1');
    expect(await sessionStore.readSubjectId(), 7);
  });

  test('loadProfile 读取当前合作方档案', () async {
    adapter.onGet(
      'https://dev.drovio.ai/api/partner/auth/me',
      (server) => server.reply(200, {
        'id': 8,
        'code': 'AGE-001',
        'type': 'agent',
        'name': '测试代理商',
        'phone': '',
        'status': 'enabled',
      }),
    );
    final profile = await repository.loadProfile();
    expect(profile.type, PartnerType.agent);
    expect(profile.code, 'AGE-001');
  });

  test('changePassword 提交当前密码与新密码', () async {
    adapter.onPost(
      'https://dev.drovio.ai/api/partner/auth/password',
      data: {'old_password': 'OldPassw0rd!', 'new_password': 'NewPassw0rd!'},
      (server) => server.reply(204, null),
    );

    await repository.changePassword(
      oldPassword: 'OldPassw0rd!',
      newPassword: 'NewPassw0rd!',
    );
  });
}
