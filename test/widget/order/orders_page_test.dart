import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/contracts/order/order_models.dart';
import 'package:partner/core/api/pagination.dart';
import 'package:partner/core/utils/business_date.dart';
import 'package:partner/features/order/application/order_list_cubit.dart';
import 'package:partner/features/order/presentation/orders_page.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

import '../../support/fake_repositories.dart';

class _RecordingOrderRepository extends FakeOrderRepository {
  final List<String?> keywords = [];
  final List<String?> startDates = [];

  @override
  Future<PageResult<PartnerOrderDto>> listOrders({
    int? deviceId,
    String? keyword,
    String? startDate,
    String? endDate,
    int page = 1,
    int pageSize = 20,
  }) async {
    keywords.add(keyword);
    startDates.add(startDate);
    return super.listOrders(
      deviceId: deviceId,
      keyword: keyword,
      startDate: startDate,
      endDate: endDate,
      page: page,
      pageSize: pageSize,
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
  testWidgets('取水订单筛选栏使用设备输入框与紧凑时间按钮', (tester) async {
    final repository = _RecordingOrderRepository();
    final cubit = OrderListCubit(
      orderRepository: repository,
      deviceRepository: FakeDeviceRepository(),
    );
    await cubit.init();
    addTearDown(cubit.close);

    await tester.pumpWidget(_app(OrdersPage(cubit: cubit)));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('order-device-search')), findsOneWidget);
    expect(find.text('全部时间'), findsOneWidget);
    expect(find.text('自定义'), findsNothing);

    await tester.enterText(
      find.byKey(const ValueKey('order-device-search')),
      'SN-G-000001',
    );
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(repository.keywords.last, 'SN-G-000001');

    await tester.tap(find.text('全部时间'));
    await tester.pumpAndSettle();
    expect(find.text('今天'), findsOneWidget);
    expect(find.text('本周'), findsOneWidget);
    expect(find.text('本月'), findsOneWidget);

    await tester.tap(find.text('今天'));
    await tester.pumpAndSettle();
    expect(cubit.state.preset, DateRangePreset.today);
    expect(repository.startDates.last, isNotEmpty);
    expect(find.text('今天'), findsOneWidget);
  });

  testWidgets('扫码回填设备筛选并展示订单设备名称', (tester) async {
    final repository = _RecordingOrderRepository();
    final cubit = OrderListCubit(
      orderRepository: repository,
      deviceRepository: FakeDeviceRepository(),
    );
    await cubit.init();
    addTearDown(cubit.close);

    final router = GoRouter(
      initialLocation: '/orders',
      routes: [
        GoRoute(
          path: '/orders',
          builder: (_, _) => OrdersPage(cubit: cubit),
        ),
        GoRoute(
          path: '/scan',
          builder: (context, _) => Scaffold(
            body: TextButton(
              onPressed: () => context.pop('SN-G-000001'),
              child: const Text('模拟扫码结果'),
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

    expect(find.text('演示设备'), findsOneWidget);
    expect(find.textContaining('SN-G-000001'), findsOneWidget);
    expect(find.text('฿2.25'), findsOneWidget);
    expect(find.text('฿15.00'), findsNothing);

    await tester.tap(find.byIcon(Icons.qr_code_scanner));
    await tester.pumpAndSettle();
    await tester.tap(find.text('模拟扫码结果'));
    await tester.pumpAndSettle();

    expect(repository.keywords.last, 'SN-G-000001');
    final field = tester.widget<TextField>(
      find.byKey(const ValueKey('order-device-search')),
    );
    expect(field.controller?.text, 'SN-G-000001');
  });
}
