import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/work_order/work_order_models.dart';
import 'package:partner/core/api/pagination.dart';
import 'package:partner/features/work_order/application/work_order_list_cubit.dart';

import '../../support/fake_repositories.dart';

class _RecordingWorkOrderRepository extends FakeWorkOrderRepository {
  final List<(String?, int)> calls = [];

  @override
  Future<PageResult<WorkOrderSummaryDto>> listWorkOrders({
    String? status,
    String? statusGroup,
    String? problemType,
    String? keyword,
    int page = 1,
    int pageSize = 20,
  }) async {
    calls.add((statusGroup, page));
    final start = (page - 1) * pageSize;
    final items = List.generate(
      page == 1 ? pageSize : 5,
      (index) => WorkOrderSummaryDto(
        no: 'WO-${start + index}',
        deviceName: '设备',
        deviceSn: 'SN',
        problemType: 'device_fault',
        status: statusGroup == 'history' ? 'completed' : 'pending',
        source: 'partner_report',
        regionCode: '1001',
        address: '',
        assigneeName: '',
        createdAt: '2026-12-21T02:00:00Z',
        installationTargetLocation: '',
        transferTargetLocation: '',
      ),
    );
    return PageResult(items: items, total: 25);
  }
}

void main() {
  test('按分组分页加载并触底追加', () async {
    final repository = _RecordingWorkOrderRepository();
    final cubit = WorkOrderListCubit(repository: repository);
    await cubit.load();
    expect(repository.calls.single, ('active', 1));
    expect(cubit.state.items, hasLength(20));
    expect(cubit.state.hasMore, isTrue);

    await cubit.loadMore();
    expect(repository.calls.last, ('active', 2));
    expect(cubit.state.items, hasLength(25));
    expect(cubit.state.hasMore, isFalse);
    await cubit.close();
  });

  test('切换历史标签重新请求 history 分组', () async {
    final repository = _RecordingWorkOrderRepository();
    final cubit = WorkOrderListCubit(repository: repository);
    await cubit.load();
    await cubit.setShowHistory(true);
    expect(repository.calls.last, ('history', 1));
    expect(cubit.state.showHistory, isTrue);
    await cubit.close();
  });
}
