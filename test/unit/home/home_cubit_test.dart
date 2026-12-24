import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/home/home_models.dart';
import 'package:partner/core/auth/session_store.dart';
import 'package:partner/core/database/app_database.dart';
import 'package:partner/core/database/identity_cache_store.dart';
import 'package:partner/features/home/application/home_cubit.dart';

import '../../support/fake_repositories.dart';

class _SessionStore implements SessionStore {
  int? subjectId = 7;

  @override
  Future<void> clear() async => subjectId = null;

  @override
  Future<String?> readToken() async => 't1';

  @override
  Future<int?> readSubjectId() async => subjectId;

  @override
  Future<void> writeSubjectId(int value) async => subjectId = value;

  @override
  Future<void> writeToken(String value) async {}
}

class _CountingHomeRepository extends FakeHomeRepository {
  int calls = 0;

  @override
  Future<PartnerHomeDto> loadHome() async {
    calls += 1;
    return home;
  }
}

void main() {
  late AppDatabase db;
  late IdentityCacheStore cache;
  late _SessionStore session;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    session = _SessionStore();
    cache = IdentityCacheStore(database: db, sessionStore: session);
  });

  tearDown(() async {
    await db.close();
  });

  test('30 秒内命中按身份分区的缓存，强制刷新重新请求', () async {
    final repository = _CountingHomeRepository();
    final cubit = HomeCubit(
      repository: repository,
      cacheStore: cache,
      sessionStore: session,
    );
    await cubit.load();
    await cubit.load();
    expect(repository.calls, 1);
    await cubit.refresh();
    expect(repository.calls, 2);
    await cubit.close();

    // 换身份后不得命中上一个身份的缓存
    session.subjectId = 8;
    final other = HomeCubit(
      repository: repository,
      cacheStore: cache,
      sessionStore: session,
    );
    await other.load();
    expect(repository.calls, 3);
    await other.close();
  });
}
