import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/device/device_models.dart';
import 'package:partner/contracts/device/device_repository.dart';
import 'package:partner/core/auth/session_store.dart';
import 'package:partner/core/api/pagination.dart';
import 'package:partner/core/database/app_database.dart';
import 'package:partner/core/database/identity_cache_store.dart';
import 'package:partner/features/device/application/device_list_cubit.dart';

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

class _RecordingDeviceRepository implements DeviceRepository {
  final List<String?> keywords = [];
  final List<String?> networkStatuses = [];
  final List<bool?> abnormals = [];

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
    keywords.add(keyword);
    networkStatuses.add(networkStatus);
    abnormals.add(abnormal);
    return const PageResult(items: [], total: 0);
  }

  @override
  Future<PartnerDeviceDetailDto> deviceDetail(int id) async =>
      FakeDeviceRepository().deviceDetail(id);
}

void main() {
  late AppDatabase db;
  late _SessionStore session;
  late IdentityCacheStore cache;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    session = _SessionStore();
    cache = IdentityCacheStore(database: db, sessionStore: session);
  });

  tearDown(() async {
    await db.close();
  });

  test('关键词传给接口且筛选结果不写缓存', () async {
    final repository = _RecordingDeviceRepository();
    final cubit = DeviceListCubit(
      repository: repository,
      cacheStore: cache,
      sessionStore: session,
    );
    await cubit.applyFilter(keyword: 'SN-G-000001');
    expect(repository.keywords.single, 'SN-G-000001');
    expect(cache.read<Object?>(7, 'devices'), isNull);
    await cubit.close();
  });

  test('状态筛选按在线/离线/异常传给接口且不写缓存', () async {
    final repository = _RecordingDeviceRepository();
    final cubit = DeviceListCubit(
      repository: repository,
      cacheStore: cache,
      sessionStore: session,
    );
    await cubit.applyFilter(statusFilter: 'online');
    expect(repository.networkStatuses.single, 'online');
    expect(repository.abnormals.single, isNull);
    expect(cache.read<Object?>(7, 'devices'), isNull);

    await cubit.applyFilter(statusFilter: 'offline');
    expect(repository.networkStatuses.last, 'offline');
    expect(repository.abnormals.last, isNull);

    await cubit.applyFilter(statusFilter: 'abnormal');
    expect(repository.networkStatuses.last, isNull);
    expect(repository.abnormals.last, isTrue);

    await cubit.applyFilter(statusFilter: '');
    expect(repository.networkStatuses.last, isNull);
    expect(repository.abnormals.last, isNull);
    await cubit.close();
  });

  test('无筛选时命中缓存', () async {
    final repository = _RecordingDeviceRepository();
    final first = DeviceListCubit(
      repository: repository,
      cacheStore: cache,
      sessionStore: session,
    );
    await first.load();
    await first.close();
    final second = DeviceListCubit(
      repository: repository,
      cacheStore: cache,
      sessionStore: session,
    );
    await second.load();
    expect(repository.keywords, hasLength(1));
    await second.close();
  });
}
