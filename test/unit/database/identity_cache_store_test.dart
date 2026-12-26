import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/core/auth/session_store.dart';
import 'package:partner/core/database/app_database.dart';
import 'package:partner/core/database/identity_cache_store.dart';
import 'package:partner/core/database/preferences_store.dart';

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

void main() {
  late AppDatabase db;
  late FakeSessionStore session;
  late IdentityCacheStore cache;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    session = FakeSessionStore();
    cache = IdentityCacheStore(database: db, sessionStore: session);
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> insertReadMessage(int scopeId, int messageId) => db
      .into(db.readMessages)
      .insert(
        ReadMessagesCompanion.insert(
          scopeId: scopeId,
          messageId: messageId,
          readAt: DateTime.utc(2026, 12, 21),
        ),
      );

  Future<void> insertQueue(int scopeId) => db
      .into(db.commandQueueEntries)
      .insert(
        CommandQueueEntriesCompanion.insert(
          scopeId: Value(scopeId),
          commandId: 'cmd-$scopeId',
          entityType: 'device',
          entityId: 1,
          payload: '{}',
          status: 'pending',
          deviceOccurredAt: DateTime.utc(2026, 12, 21),
          updatedAt: DateTime.utc(2026, 12, 21),
        ),
      );

  test('按 scope 清理只删除对应身份的数据', () async {
    await insertReadMessage(1, 101);
    await insertReadMessage(2, 101);
    await insertQueue(1);
    await insertQueue(2);
    cache.write(1, 'home', 'a');
    cache.write(2, 'home', 'b');

    await cache.clearScope(1);

    final readA = await (db.select(
      db.readMessages,
    )..where((row) => row.scopeId.equals(1))).get();
    final readB = await (db.select(
      db.readMessages,
    )..where((row) => row.scopeId.equals(2))).get();
    final queueA = await (db.select(
      db.commandQueueEntries,
    )..where((row) => row.scopeId.equals(1))).get();
    final queueB = await (db.select(
      db.commandQueueEntries,
    )..where((row) => row.scopeId.equals(2))).get();
    expect(readA, isEmpty);
    expect(readB, hasLength(1));
    expect(queueA, isEmpty);
    expect(queueB, hasLength(1));
    expect(cache.read<String>(1, 'home'), isNull);
    expect(cache.read<String>(2, 'home'), 'b');
  });

  test('清理全部业务数据不删除语言偏好', () async {
    await PreferencesStore(db).write('app_language', 'zh-Hans');
    await insertReadMessage(1, 1);
    cache.write(1, 'home', 'a');

    await cache.clearAllScopes();

    expect(await (db.select(db.readMessages).get()), isEmpty);
    expect(await PreferencesStore(db).read('app_language'), 'zh-Hans');
    expect(cache.memoryScopeCount(), 0);
  });

  test('读不到主体 ID 时 clearCurrentScope 清空全部', () async {
    await insertReadMessage(1, 1);
    await cache.clearCurrentScope();
    expect(await (db.select(db.readMessages).get()), isEmpty);
  });
}
