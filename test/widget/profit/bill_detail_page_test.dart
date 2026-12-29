import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/profit/profit_models.dart';
import 'package:partner/core/api/pagination.dart';
import 'package:partner/core/widgets/app_section_card.dart';
import 'package:partner/features/profit/application/bill_detail_cubit.dart';
import 'package:partner/features/profit/presentation/bill_detail_page.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

import '../../support/fake_repositories.dart';

const _orders = [
  CommissionBillOrderDto(
    orderNo: 'DR-20261220-001',
    deviceSn: 'SN-G-000001',
    deviceName: '演示设备',
    waterType: 'pure',
    volumeMl: 100000,
    amountCents: 20000,
    businessAt: '2026-12-20T03:00:00Z',
  ),
  CommissionBillOrderDto(
    orderNo: 'DR-20261220-002',
    deviceSn: 'SN-G-000001',
    deviceName: '演示设备',
    waterType: 'mineral',
    volumeMl: 30000,
    amountCents: 15000,
    businessAt: '2026-12-20T04:00:00Z',
  ),
];

class _DetailRepository extends FakeProfitRepository {
  int ordersCalls = 0;

  @override
  Future<CommissionBillDetailDto> billDetail(String billNo) async =>
      CommissionBillDetailDto(
        billNo: billNo,
        partnerId: 7,
        partnerCode: 'OWN-001',
        partnerName: '测试机主',
        partnerType: 'owner',
        businessDate: '2026-12-20',
        deviceCount: 1,
        orderCount: 2,
        pureVolumeMl: 130000,
        mineralVolumeMl: 70000,
        amountCents: 35000,
        createdAt: '2026-12-21T00:00:00Z',
        pureAmountCents: 20000,
        mineralAmountCents: 15000,
      );

  @override
  Future<PageResult<CommissionBillOrderDto>> billOrders(
    String billNo, {
    int page = 1,
    int pageSize = 20,
  }) async {
    ordersCalls += 1;
    return const PageResult(items: _orders, total: 2);
  }
}

const _detailDto = CommissionBillDetailDto(
  billNo: 'B-20261220-OWN001',
  partnerId: 7,
  partnerCode: 'OWN-001',
  partnerName: '测试机主',
  partnerType: 'owner',
  businessDate: '2026-12-20',
  deviceCount: 1,
  orderCount: 2,
  pureVolumeMl: 130000,
  mineralVolumeMl: 70000,
  amountCents: 35000,
  createdAt: '2026-12-21T00:00:00Z',
  pureAmountCents: 20000,
  mineralAmountCents: 15000,
);

class _DelayedRepository extends FakeProfitRepository {
  final detailCompleter = Completer<CommissionBillDetailDto>();
  final ordersCompleter = Completer<PageResult<CommissionBillOrderDto>>();

  @override
  Future<CommissionBillDetailDto> billDetail(String billNo) =>
      detailCompleter.future;

  @override
  Future<PageResult<CommissionBillOrderDto>> billOrders(
    String billNo, {
    int page = 1,
    int pageSize = 20,
  }) => ordersCompleter.future;
}

class _PagedOrdersRepository extends FakeProfitRepository {
  final requestedPages = <int>[];

  @override
  Future<CommissionBillDetailDto> billDetail(String billNo) async => _detailDto;

  @override
  Future<PageResult<CommissionBillOrderDto>> billOrders(
    String billNo, {
    int page = 1,
    int pageSize = 20,
  }) async {
    requestedPages.add(page);
    if (page == 1) {
      return PageResult(
        items: List.generate(
          20,
          (index) => CommissionBillOrderDto(
            orderNo: 'DR-${index + 1}',
            deviceSn: 'SN-G-000001',
            deviceName: '演示设备',
            waterType: 'pure',
            volumeMl: 1000,
            amountCents: 100,
            businessAt: '2026-12-20T03:00:00Z',
          ),
        ),
        total: 22,
      );
    }
    return const PageResult(
      items: [
        CommissionBillOrderDto(
          orderNo: 'DR-21',
          deviceSn: 'SN-G-000001',
          deviceName: '演示设备',
          waterType: 'pure',
          volumeMl: 1000,
          amountCents: 100,
          businessAt: '2026-12-20T03:00:00Z',
        ),
        CommissionBillOrderDto(
          orderNo: 'DR-22',
          deviceSn: 'SN-G-000001',
          deviceName: '演示设备',
          waterType: 'pure',
          volumeMl: 1000,
          amountCents: 100,
          businessAt: '2026-12-20T03:00:00Z',
        ),
      ],
      total: 22,
    );
  }
}

MaterialApp _app(Widget home) => MaterialApp(
  locale: const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  supportedLocales: const [
    Locale('th'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  ],
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: home,
);

void main() {
  testWidgets('账单明细展示纯矿分润金额并交换明细单号与时间', (tester) async {
    final cubit = BillDetailCubit(repository: _DetailRepository());
    await cubit.load('B-20261220-OWN001');
    addTearDown(cubit.close);

    await tester.pumpWidget(
      _app(BillDetailPage(billNo: 'B-20261220-OWN001', cubit: cubit)),
    );
    await tester.pumpAndSettle();

    final rows = tester
        .widgetList<AppInfoRow>(find.byType(AppInfoRow))
        .toList();
    expect(
      rows.firstWhere((row) => row.label == '总水量').value,
      '纯 130L / 矿 70L',
    );
    expect(rows.firstWhere((row) => row.label == '纯水分润').value, '฿200');
    expect(rows.firstWhere((row) => row.label == '矿化水分润').value, '฿150');
    expect(rows.firstWhere((row) => row.label == '总计').value, '฿350');

    expect(
      tester.getTopLeft(find.text('DR-20261220-001')).dy,
      lessThan(tester.getTopLeft(find.text('2026-12-20 10:00')).dy),
    );
  });

  test('账单详情在两个接口都完成后才结束 loading', () async {
    final repository = _DelayedRepository();
    final cubit = BillDetailCubit(repository: repository);
    addTearDown(cubit.close);

    final loading = cubit.load('B-20261220-OWN001');
    await Future<void>.delayed(Duration.zero);
    expect(cubit.state.loading, isTrue);

    repository.ordersCompleter.complete(const PageResult(items: [], total: 0));
    await Future<void>.delayed(Duration.zero);
    expect(cubit.state.loading, isTrue);

    repository.detailCompleter.complete(_detailDto);
    await loading;
    expect(cubit.state.loading, isFalse);
    expect(cubit.state.detail?.billNo, 'B-20261220-OWN001');
  });

  test('取水订单明细按页加载更多并追加', () async {
    final repository = _PagedOrdersRepository();
    final cubit = BillDetailCubit(repository: repository);
    addTearDown(cubit.close);

    await cubit.load('B-20261220-OWN001');
    expect(cubit.state.orders, hasLength(20));
    expect(cubit.state.hasMoreOrders, isTrue);

    await cubit.loadMoreOrders();
    expect(repository.requestedPages, [1, 2]);
    expect(cubit.state.orders, hasLength(22));
    expect(cubit.state.orders.last.orderNo, 'DR-22');
    expect(cubit.state.hasMoreOrders, isFalse);
  });
}
