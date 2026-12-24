import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/auth/auth_models.dart';
import 'package:partner/contracts/auth/auth_repository.dart';
import 'package:partner/core/auth/auth_token_provider.dart';
import 'package:partner/core/auth/session_events.dart';
import 'package:partner/core/auth/session_store.dart';
import 'package:partner/core/database/app_database.dart';
import 'package:partner/core/database/identity_cache_store.dart';
import 'package:partner/core/native/push_token_sync.dart';
import 'package:partner/features/auth/application/auth_cubit.dart';
import 'package:partner/features/auth/presentation/login_page.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class _SessionStore implements SessionStore {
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

class _TokenProvider implements AuthTokenProvider {
  _TokenProvider(this._store);
  final _SessionStore _store;

  @override
  Future<String?> accessToken() => _store.readToken();

  @override
  Future<void> clear() => _store.clear();
}

class _PushSync implements PushTokenSync {
  @override
  Future<void> register() async {}

  @override
  Future<void> unregister() async {}
}

class _AuthRepository implements AuthRepository {
  String? lastAccount;
  String? lastPassword;

  @override
  Future<String?> accessToken() async => null;

  @override
  Future<PartnerProfileDto> login({
    required String loginAccount,
    required String password,
  }) async {
    lastAccount = loginAccount;
    lastPassword = password;
    return const PartnerProfileDto(
      id: 7,
      code: 'OWN-001',
      type: PartnerType.owner,
      name: '测试机主',
      phone: '',
      status: 'enabled',
    );
  }

  @override
  Future<PartnerProfileDto> loadProfile() async => const PartnerProfileDto(
    id: 7,
    code: 'OWN-001',
    type: PartnerType.owner,
    name: '测试机主',
    phone: '',
    status: 'enabled',
  );

  @override
  Future<void> logout() async {}

  @override
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {}
}

void main() {
  testWidgets('登录页使用账号与密码字段并提交登录', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    final session = _SessionStore();
    final repository = _AuthRepository();
    final cubit = AuthCubit(
      tokenProvider: _TokenProvider(session),
      repository: repository,
      sessionEvents: SessionEvents(),
      sessionStore: session,
      identityCacheStore: IdentityCacheStore(
        database: db,
        sessionStore: session,
      ),
      pushTokenSync: _PushSync(),
    );
    addTearDown(() async {
      await cubit.close();
      await db.close();
    });

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hans',
        ),
        supportedLocales: const [
          Locale('th'),
          Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
        ],
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: BlocProvider.value(value: cubit, child: const LoginPage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('账号'), findsWidgets);
    expect(find.text('密码'), findsWidgets);
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, '登录'))
          .onPressed,
      isNull,
    );
    await tester.enterText(find.byType(TextField).at(0), 'own001');
    await tester.enterText(find.byType(TextField).at(1), 'secret');
    await tester.pump();
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, '登录'))
          .onPressed,
      isNotNull,
    );
    await tester.tap(find.widgetWithText(FilledButton, '登录'));
    await tester.pumpAndSettle();

    expect(repository.lastAccount, 'own001');
    expect(repository.lastPassword, 'secret');
  });
}
