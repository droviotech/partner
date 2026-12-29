import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/work_order/work_order_models.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/work_order/application/work_order_detail_cubit.dart';
import 'package:partner/features/work_order/presentation/work_order_detail_page.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

import '../../support/fake_repositories.dart';

class _PendingDetailRepository extends FakeWorkOrderRepository {
  @override
  Future<WorkOrderDetailDto> workOrderDetail(String no) async =>
      WorkOrderDetailDto(
        no: no,
        source: 'partner_report',
        problemType: 'device_fault',
        status: 'pending',
        description: '设备不出水',
        deviceId: 1,
        deviceSn: 'SN-G-000001',
        regionCode: '1001',
        assigneeId: 4,
        assigneeName: '运维甲',
        assigneePhone: '0812345678',
        creatorId: 7,
        creatorName: '测试机主',
        createdAt: '2026-12-21T02:00:00Z',
        assignedAt: '2026-12-21T02:01:00Z',
        receivedAt: '',
        startedAt: '',
        completedAt: '',
        closedAt: '',
        closeReason: '',
        processingNote: '',
        attachmentUrls: const [],
        processingPhotos: const [],
        alarmTypes: const [],
        events: const [
          WorkOrderEventDto(
            eventType: 'created',
            operatorType: 'partner',
            operatorName: '',
            note: '机主报修',
            createdAt: '2026-12-21T02:00:00Z',
          ),
          WorkOrderEventDto(
            eventType: 'assigned',
            operatorType: 'system',
            operatorName: '',
            note: '自动派发给 运维甲',
            createdAt: '2026-12-21T02:01:00Z',
          ),
        ],
      );
}

void main() {
  testWidgets('待接收工单按原型时间线展示已完成节点与待接收节点', (tester) async {
    final cubit = WorkOrderDetailCubit(repository: _PendingDetailRepository());
    addTearDown(cubit.close);
    await cubit.load('WO-20261221-001');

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
        home: WorkOrderDetailPage(orderNo: 'WO-20261221-001', cubit: cubit),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('工单信息'), findsOneWidget);
    expect(find.text('工单列表'), findsNothing);
    await tester.scrollUntilVisible(
      find.byType(AppTimeline),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    final timeline = tester.widget<AppTimeline>(find.byType(AppTimeline));
    expect(timeline.items, hasLength(3));
    expect(timeline.items[0].title, '创建报修');
    expect(timeline.items[1].title, '系统派单');
    expect(timeline.items[2].title, '运维接收');
    expect(timeline.items[2].done, isFalse);
  });

  testWidgets('已完成工单时间线不展示运维内部复核节点', (tester) async {
    final cubit = WorkOrderDetailCubit(
      repository: _CompletedDetailRepository(),
    );
    addTearDown(cubit.close);
    await cubit.load('WO-20261221-001');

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
        home: WorkOrderDetailPage(orderNo: 'WO-20261221-001', cubit: cubit),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.byType(AppTimeline),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    final timeline = tester.widget<AppTimeline>(find.byType(AppTimeline));
    expect(timeline.items.map((item) => item.title).toList(), [
      '创建报修',
      '系统派单',
      '运维接收',
      '处理完成',
    ]);
    expect(find.text('已完成'), findsOneWidget);
  });
}

class _CompletedDetailRepository extends FakeWorkOrderRepository {
  @override
  Future<WorkOrderDetailDto> workOrderDetail(String no) async =>
      WorkOrderDetailDto(
        no: no,
        source: 'partner_report',
        problemType: 'other',
        status: 'completed',
        description: '设备不出水',
        deviceId: 1,
        deviceSn: 'SN-G-000001',
        regionCode: '1001',
        assigneeId: 4,
        assigneeName: '运维甲',
        assigneePhone: '0812345678',
        creatorId: 7,
        creatorName: '测试机主',
        createdAt: '2026-12-21T02:00:00Z',
        assignedAt: '2026-12-21T02:01:00Z',
        receivedAt: '2026-12-28T06:26:00Z',
        startedAt: '',
        completedAt: '2026-12-28T06:31:00Z',
        closedAt: '',
        closeReason: '',
        processingNote: '',
        attachmentUrls: const [],
        processingPhotos: const [],
        alarmTypes: const [],
        events: const [
          WorkOrderEventDto(
            eventType: 'created',
            operatorType: 'partner',
            operatorName: '',
            note: '机主报修',
            createdAt: '2026-12-21T02:00:00Z',
          ),
          WorkOrderEventDto(
            eventType: 'assigned',
            operatorType: 'system',
            operatorName: '',
            note: '自动派发给 运维甲',
            createdAt: '2026-12-21T02:01:00Z',
          ),
          WorkOrderEventDto(
            eventType: 'received',
            operatorType: 'staff',
            operatorName: '运维甲',
            note: '运维接收工单',
            createdAt: '2026-12-28T06:26:00Z',
          ),
          WorkOrderEventDto(
            eventType: 'verify_passed',
            operatorType: 'staff',
            operatorName: '运维甲',
            note: '联网复核通过',
            createdAt: '2026-12-28T06:29:00Z',
          ),
          WorkOrderEventDto(
            eventType: 'completed',
            operatorType: 'staff',
            operatorName: '运维甲',
            note: '提交处理结果',
            createdAt: '2026-12-28T06:31:00Z',
          ),
        ],
      );
}
