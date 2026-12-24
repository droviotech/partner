import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
import 'package:partner/features/profile/application/change_password_cubit.dart';
import 'package:partner/features/profile/presentation/change_password_page.dart';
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
  ApiException? changePasswordError;
  String? lastOldPassword;
  String? lastNewPassword;

  static const _profile = PartnerProfileDto(
    id: 7,
    code: 'OWN-001',
    type: PartnerType.owner,
    name: '测试机主',
    phone: '',
    status: 'enabled',
  );

  @override
  Future<String?> accessToken() async => null;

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
  }) async {
    lastOldPassword = oldPassword;
    lastNewPassword = newPassword;
    if (changePasswordError != null) throw changePasswordError!;
  }
}

void main() {
  testWidgets('修改密码校验并在成功后清理登录态', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    final session = _SessionStore()
      ..token = 't1'
      ..subjectId = 7;
    final cache = IdentityCacheStore(database: db, sessionStore: session);
    cache.write(7, 'home', 'cached');
    final repository = _AuthRepository();
    final authCubit = AuthCubit(
      tokenProvider: _TokenProvider(session),
      repository: repository,
      sessionEvents: SessionEvents(),
      sessionStore: session,
      identityCacheStore: cache,
      pushTokenSync: _PushSync(),
    );
    final cubit = ChangePasswordCubit(repository: repository);
    addTearDown(() async {
      await cubit.close();
      await authCubit.close();
      await db.close();
    });

    await authCubit.bootstrap();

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
        home: BlocProvider.value(
          value: authCubit,
          child: ChangePasswordPage(cubit: cubit),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final fields = find.byType(TextField);
    expect(fields, findsNWidgets(3));
    final submit = find.widgetWithText(FilledButton, '确认修改');
    expect(tester.widget<FilledButton>(submit).onPressed, isNull);

    await tester.enterText(fields.at(0), 'OldPassw0rd!');
    await tester.enterText(fields.at(1), 'short');
    await tester.enterText(fields.at(2), 'short');
    await tester.pump();
    await tester.tap(submit);
    await tester.pump();
    expect(find.text('新密码长度需为 8～64 位'), findsOneWidget);

    await tester.enterText(fields.at(1), 'NewPassw0rd!');
    await tester.enterText(fields.at(2), 'NewPassw0rd!X');
    await tester.pump();
    await tester.tap(submit);
    await tester.pump();
    expect(find.text('两次输入的新密码不一致'), findsOneWidget);

    await tester.enterText(fields.at(1), 'OldPassw0rd!');
    await tester.enterText(fields.at(2), 'OldPassw0rd!');
    await tester.pump();
    await tester.tap(submit);
    await tester.pump();
    expect(find.text('新密码不能与当前密码相同'), findsOneWidget);

    repository.changePasswordError = const ApiException(
      type: ApiErrorType.business,
      statusCode: 400,
      code: 'PARTNER_PASSWORD_INCORRECT',
    );
    await tester.enterText(fields.at(1), 'NewPassw0rd!');
    await tester.enterText(fields.at(2), 'NewPassw0rd!');
    await tester.pump();
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(find.text('当前密码不正确'), findsOneWidget);
    expect(authCubit.state.status, AuthStatus.authenticated);

    repository.changePasswordError = null;
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(repository.lastOldPassword, 'OldPassw0rd!');
    expect(repository.lastNewPassword, 'NewPassw0rd!');
    expect(authCubit.state.status, AuthStatus.unauthenticated);
    expect(authCubit.state.error, 'password_changed');
    expect(session.token, isNull);
    expect(cache.read<String>(7, 'home'), isNull);
  });
}
