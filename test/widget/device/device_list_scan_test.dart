import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/contracts/auth/auth_models.dart';
import 'package:partner/contracts/auth/auth_repository.dart';
import 'package:partner/contracts/device/device_models.dart';
import 'package:partner/contracts/device/device_repository.dart';
import 'package:partner/core/api/pagination.dart';
import 'package:partner/core/auth/auth_token_provider.dart';
import 'package:partner/core/auth/session_events.dart';
import 'package:partner/core/auth/session_store.dart';
import 'package:partner/core/database/app_database.dart';
import 'package:partner/core/database/identity_cache_store.dart';
import 'package:partner/core/native/push_token_sync.dart';
import 'package:partner/features/auth/application/auth_cubit.dart';
import 'package:partner/features/device/application/device_list_cubit.dart';
import 'package:partner/features/device/presentation/device_list_page.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class _MemorySessionStore implements SessionStore {
  String? token = 't1';
  int? subjectId = 7;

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

class _TokenProvider implements AuthTokenProvider {
  _TokenProvider(this._store);

  final _MemorySessionStore _store;

  @override
  Future<String?> accessToken() => _store.readToken();

  @override
  Future<void> clear() => _store.clear();
}

class _AuthRepository implements AuthRepository {
  @override
  Future<String?> accessToken() async => 't1';

  @override
  Future<PartnerProfileDto> login({
    required String loginAccount,
    required String password,
  }) async => _profile;

  @override
  Future<PartnerProfileDto> loadProfile() async => _profile;

  @override
  Future<void> logout() async {}

  @override
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {}

  static const _profile = PartnerProfileDto(
    id: 7,
    code: 'OWN-001',
    type: PartnerType.owner,
    name: '测试机主',
    phone: '0800000000',
    status: 'enabled',
  );
}

class _NoopPushTokenSync implements PushTokenSync {
  @override
  Future<void> register() async {}

  @override
  Future<void> unregister() async {}
}

class _RecordingDeviceRepository implements DeviceRepository {
  final List<String?> keywords = [];
  String? lastNetworkStatus;
  bool? lastAbnormal;

  @override
  Future<PageResult<PartnerDeviceDto>> listDevices({
    String? keyword,
    String? ownership,
    String? networkStatus,
    String? runStatus,
    bool? abnormal,
    int page = 1,
    int pageSize = 20,
  }) async {
    lastNetworkStatus = networkStatus;
    lastAbnormal = abnormal;
    keywords.add(keyword);
    return const PageResult(
      items: [
        PartnerDeviceDto(
          id: 1,
          sn: 'SN-G-000001',
          name: '演示设备',
          model: 'Drovio S6',
          ownership: 'rental',
          region: '1001',
          address: '曼谷',
          networkStatus: 'online',
          runStatus: 'standby',
          tenureStart: '2026-12-01T00:00:00Z',
          tenureVolumeMl: 120000,
          todayVolumeMl: 3000,
        ),
      ],
      total: 1,
    );
  }

  @override
  Future<PartnerDeviceDetailDto> deviceDetail(int id) =>
      throw UnimplementedError();
}

void main() {
  testWidgets('扫码结果回填设备编码并触发设备搜索', (tester) async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final sessionStore = _MemorySessionStore();
    final cache = IdentityCacheStore(
      database: database,
      sessionStore: sessionStore,
    );
    final authCubit = AuthCubit(
      tokenProvider: _TokenProvider(sessionStore),
      repository: _AuthRepository(),
      sessionEvents: SessionEvents(),
      sessionStore: sessionStore,
      identityCacheStore: cache,
      pushTokenSync: _NoopPushTokenSync(),
    );
    await authCubit.bootstrap();
    final repository = _RecordingDeviceRepository();
    final listCubit = DeviceListCubit(
      repository: repository,
      cacheStore: cache,
      sessionStore: sessionStore,
    );
    await listCubit.load();
    addTearDown(authCubit.close);
    addTearDown(listCubit.close);

    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => BlocProvider.value(
            value: authCubit,
            child: DeviceListPage(cubit: listCubit),
          ),
        ),
        GoRoute(
          path: '/scan',
          builder: (context, state) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => context.pop('  SN-G-000009  '),
                child: const Text('返回扫码结果'),
              ),
            ),
          ),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        locale: const Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hans',
        ),
        supportedLocales: const [
          Locale('th'),
          Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
        ],
        localizationsDelegates: AppLocalizations.localizationsDelegates,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.qr_code_scanner));
    await tester.pumpAndSettle();
    await tester.tap(find.text('返回扫码结果'));
    await tester.pumpAndSettle();

    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.controller?.text, 'SN-G-000009');
    expect(repository.keywords.last, 'SN-G-000009');
  });
}
