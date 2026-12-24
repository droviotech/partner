import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/auth/auth_models.dart';
import 'package:partner/contracts/auth/auth_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/auth/auth_token_provider.dart';
import 'package:partner/core/auth/session_events.dart';
import 'package:partner/core/auth/session_store.dart';
import 'package:partner/core/database/app_database.dart';
import 'package:partner/core/database/identity_cache_store.dart';
import 'package:partner/core/native/push_token_sync.dart';
import 'package:partner/features/auth/application/auth_cubit.dart';
import 'package:partner/features/auth/application/auth_state.dart';

class FakeTokenProvider implements AuthTokenProvider {
  FakeTokenProvider(this._store);
  final SessionStore _store;

  @override
  Future<String?> accessToken() => _store.readToken();

  @override
  Future<void> clear() => _store.clear();
}

class FakeSessionStore implements SessionStore {
  String? token;
  int? subjectId;

  @override
  Future<void> clear() async {
    token = null;
    subjectId = null;
  }

  @override
  Future<String?> readToken() async => token;

  @override
  Future<int?> readSubjectId() async => subjectId;

  @override
  Future<void> writeSubjectId(int value) async => subjectId = value;

  @override
  Future<void> writeToken(String value) async => token = value;
}

class FakePushTokenSync implements PushTokenSync {
  int registerCalls = 0;
  int unregisterCalls = 0;

  @override
  Future<void> register() async => registerCalls += 1;

  @override
  Future<void> unregister() async => unregisterCalls += 1;
}

class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({this.error, this.profile});

  final ApiException? error;
  PartnerProfileDto? profile;
  int logoutCalls = 0;

  PartnerProfileDto _defaultProfile() => const PartnerProfileDto(
    id: 7,
    code: 'OWN-001',
    type: PartnerType.owner,
    name: '测试机主',
    phone: '0800000000',
    status: 'enabled',
  );

  @override
  Future<String?> accessToken() async => null;

  @override
  Future<PartnerProfileDto> login({
    required String loginAccount,
    required String password,
  }) async {
    if (error != null) throw error!;
    return profile ??= _defaultProfile();
  }

  @override
  Future<PartnerProfileDto> loadProfile() async =>
      profile ??= _defaultProfile();

  @override
  Future<void> logout() async => logoutCalls += 1;

  String? lastOldPassword;
  String? lastNewPassword;
  int changePasswordCalls = 0;

  @override
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    changePasswordCalls += 1;
    lastOldPassword = oldPassword;
    lastNewPassword = newPassword;
  }
}

Future<List<AuthState>> runCubit(
  AuthCubit cubit,
  Future<void> Function(AuthCubit) act,
) async {
  final states = <AuthState>[];
  final subscription = cubit.stream.listen(states.add);
  await act(cubit);
  await Future<void>.delayed(Duration.zero);
  await subscription.cancel();
  await cubit.close();
  return states;
}

void main() {
  late SessionEvents sessionEvents;
  late FakeSessionStore sessionStore;
  late AppDatabase database;
  late IdentityCacheStore cache;
  late FakePushTokenSync pushSync;

  setUp(() {
    sessionEvents = SessionEvents();
    sessionStore = FakeSessionStore();
    database = AppDatabase(NativeDatabase.memory());
    cache = IdentityCacheStore(database: database, sessionStore: sessionStore);
    pushSync = FakePushTokenSync();
  });

  tearDown(() async {
    await database.close();
  });

  AuthCubit buildCubit(FakeAuthRepository repository) => AuthCubit(
    tokenProvider: FakeTokenProvider(sessionStore),
    repository: repository,
    sessionEvents: sessionEvents,
    sessionStore: sessionStore,
    identityCacheStore: cache,
    pushTokenSync: pushSync,
  );

  test('无 token 启动为未登录', () async {
    final cubit = buildCubit(FakeAuthRepository());
    final states = await runCubit(cubit, (c) => c.bootstrap());
    expect(states, [const AuthState(status: AuthStatus.unauthenticated)]);
  });

  test('登录成功进入已认证并写入主体 ID', () async {
    final cubit = buildCubit(FakeAuthRepository());
    final states = await runCubit(
      cubit,
      (c) => c.login(loginAccount: 'u', password: 'p'),
    );
    expect(states.last.status, AuthStatus.authenticated);
    expect(states.last.profile?.id, 7);
    expect(sessionStore.subjectId, 7);
    expect(pushSync.registerCalls, 1);
  });

  test('登录失败时返回后端错误码', () async {
    final cubit = buildCubit(
      FakeAuthRepository(
        error: const ApiException(
          type: ApiErrorType.unauthorized,
          code: 'PARTNER_INVALID_CREDENTIALS',
        ),
      ),
    );
    final states = await runCubit(
      cubit,
      (c) => c.login(loginAccount: 'u', password: 'bad'),
    );
    expect(states.last.status, AuthStatus.unauthenticated);
    expect(states.last.error, 'PARTNER_INVALID_CREDENTIALS');
  });

  test('会话失效事件触发未登录并清理主体缓存', () async {
    sessionStore
      ..token = 't1'
      ..subjectId = 7;
    cache.write(7, 'home', 'cached');
    final cubit = buildCubit(FakeAuthRepository());
    await runCubit(cubit, (c) async {
      await c.bootstrap();
      sessionEvents.fireSessionExpired();
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);
    });
    expect(sessionStore.token, isNull);
    expect(cache.read<String>(7, 'home'), isNull);
  });

  test('切换身份时清理旧身份业务缓存', () async {
    sessionStore.subjectId = 3;
    cache.write(3, 'home', 'old');
    cache.write(9, 'home', 'other');
    final cubit = buildCubit(
      FakeAuthRepository(
        profile: const PartnerProfileDto(
          id: 9,
          code: 'AGE-001',
          type: PartnerType.agent,
          name: '测试代理商',
          phone: '',
          status: 'enabled',
        ),
      ),
    );
    await runCubit(cubit, (c) => c.login(loginAccount: 'agent', password: 'p'));
    expect(cache.read<String>(3, 'home'), isNull);
    expect(cache.read<String>(9, 'home'), 'other');
    expect(sessionStore.subjectId, 9);
  });

  test('退出登录触发推送注销并清理 token 与缓存', () async {
    sessionStore
      ..token = 't1'
      ..subjectId = 7;
    cache.write(7, 'home', 'cached');
    final repository = FakeAuthRepository();
    final cubit = buildCubit(repository);
    await runCubit(cubit, (c) async {
      await c.bootstrap();
      await c.logout();
    });
    expect(pushSync.unregisterCalls, 1);
    expect(repository.logoutCalls, 1);
    expect(sessionStore.token, isNull);
    expect(cache.read<String>(7, 'home'), isNull);
  });

  test('改密成功后清本地登录态并回登录页提示重新登录', () async {
    sessionStore
      ..token = 't1'
      ..subjectId = 7;
    cache.write(7, 'home', 'cached');
    final repository = FakeAuthRepository();
    final cubit = buildCubit(repository);
    final states = await runCubit(cubit, (c) async {
      await c.bootstrap();
      await c.completePasswordChange();
    });
    expect(pushSync.unregisterCalls, 0);
    expect(repository.logoutCalls, 0);
    expect(sessionStore.token, isNull);
    expect(cache.read<String>(7, 'home'), isNull);
    expect(states.last.status, AuthStatus.unauthenticated);
    expect(states.last.error, 'password_changed');
  });
}
