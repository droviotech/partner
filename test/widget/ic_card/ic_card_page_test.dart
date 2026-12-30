import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/contracts/ic_card/ic_card_models.dart';
import 'package:partner/core/routing/app_route_observer.dart';
import 'package:partner/core/widgets/app_status_chip.dart';
import 'package:partner/features/ic_card/application/ic_card_checkout_cubit.dart';
import 'package:partner/features/ic_card/application/ic_card_cubit.dart';
import 'package:partner/features/ic_card/presentation/ic_card_checkout_page.dart';
import 'package:partner/features/ic_card/presentation/ic_card_payment_result_page.dart';
import 'package:partner/features/ic_card/presentation/ic_card_page.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

import '../../support/fake_repositories.dart';

Widget _app(Widget home) => MaterialApp(
  locale: const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  supportedLocales: const [
    Locale('th'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  ],
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: home,
);

class _RefreshICCardRepository extends FakeICCardRepository {
  int queryCalls = 0;
  int balanceCents = 5000;

  @override
  Future<ICCardDto> queryCard(String cardNo) async {
    queryCalls += 1;
    return ICCardDto(
      cardNo: cardNo,
      status: 'enabled',
      balanceCents: balanceCents,
      canRecharge: true,
      recentLedgers: const [],
    );
  }

  @override
  Future<RechargeOrderDto> syncPayment(String orderNo) async {
    balanceCents = 15000;
    final base = await super.syncPayment(orderNo);
    return RechargeOrderDto(
      orderNo: base.orderNo,
      cardNo: base.cardNo,
      amountCents: base.amountCents,
      paidCents: base.amountCents,
      refundCents: 0,
      paymentMethod: base.paymentMethod,
      status: 'paid',
      abnormal: false,
      abnormalReason: '',
      refundStatus: 'none',
      initiatorType: 'partner',
      payUrl: '',
      qrCode: '',
      expiresAt: '',
      createdAt: base.createdAt,
      paidAt: '2026-12-23T02:05:00Z',
    );
  }
}

void main() {
  testWidgets('查询页不展示卡号标签，快捷金额回显到自定义金额输入框', (tester) async {
    final cubit = ICCardCubit(repository: FakeICCardRepository());
    addTearDown(cubit.close);
    await cubit.query('123456789');

    await tester.pumpWidget(_app(ICCardPage(cubit: cubit)));
    await tester.pumpAndSettle();

    expect(find.text('IC 卡号'), findsNothing);
    expect(find.text('123456789'), findsOneWidget);
    final emptyAmountButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, '立即充值'),
    );
    expect(emptyAmountButton.onPressed, isNull);

    await tester.tap(find.text('฿200'));
    await tester.pump();

    final fields = tester
        .widgetList<TextField>(find.byType(TextField))
        .toList();
    expect(fields.last.controller?.text, '200');
    final filledAmountButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, '立即充值'),
    );
    expect(filledAmountButton.onPressed, isNotNull);
  });

  testWidgets('支付成功返回查询页后重新查询并展示最新余额', (tester) async {
    final repository = _RefreshICCardRepository();
    final cardCubit = ICCardCubit(repository: repository);
    final checkoutCubit = ICCardCheckoutCubit(repository: repository)
      ..init(cardNo: '123456789', amountCents: 10000);
    addTearDown(cardCubit.close);
    addTearDown(checkoutCubit.close);

    await cardCubit.query('123456789');

    final router = GoRouter(
      initialLocation: '/ic-card',
      observers: [appRouteObserver],
      routes: [
        GoRoute(
          path: '/ic-card',
          builder: (context, state) => ICCardPage(cubit: cardCubit),
        ),
        GoRoute(
          path: '/ic-card/checkout',
          builder: (context, state) => ICCardCheckoutPage(
            cardNo: state.uri.queryParameters['card'] ?? '',
            amountCents:
                int.tryParse(state.uri.queryParameters['amount'] ?? '') ?? 0,
            cubit: checkoutCubit,
          ),
        ),
        GoRoute(
          path: '/ic-card/result',
          builder: (context, state) => ICCardPaymentResultPage(
            cardNo: state.uri.queryParameters['card'] ?? '',
            amountCents:
                int.tryParse(state.uri.queryParameters['amount'] ?? '') ?? 0,
            orderNo: state.uri.queryParameters['order'] ?? '',
            paymentMethod: state.uri.queryParameters['channel'] ?? '',
            paidAt: state.uri.queryParameters['paid_at'] ?? '',
            paid: state.uri.queryParameters['paid'] == '1',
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
    expect(find.text('฿50'), findsOneWidget);
    checkoutCubit.setChannel('line_pay');

    await tester.tap(find.text('฿100'));
    await tester.pump();
    await tester.tap(find.text('立即充值'));
    await tester.pumpAndSettle();
    expect(find.byType(ICCardCheckoutPage), findsOneWidget);

    await checkoutCubit.createOrder();
    await checkoutCubit.syncPayment();
    await tester.pumpAndSettle();
    expect(find.text('支付成功'), findsOneWidget);

    await tester.tap(find.text('返回'));
    await tester.pumpAndSettle();

    // 1 次收银台复核卡状态 + 1 次查询页查询 + 1 次返回查询页刷新
    expect(repository.queryCalls, 3);
    expect(find.text('฿150'), findsOneWidget);
  });

  testWidgets('待匹配卡展示待匹配标签而不是已停用，停用卡仍展示已停用', (tester) async {
    final pending = FakeICCardRepository()
      ..card = const ICCardDto(
        cardNo: '111222333',
        status: 'pending_match',
        balanceCents: 0,
        canRecharge: false,
        recentLedgers: [],
      );
    final pendingCubit = ICCardCubit(repository: pending);
    addTearDown(pendingCubit.close);
    await pendingCubit.query('111222333');

    await tester.pumpWidget(_app(ICCardPage(cubit: pendingCubit)));
    await tester.pumpAndSettle();

    expect(find.text('待匹配'), findsOneWidget);
    expect(find.text('已停用'), findsNothing);
    expect(find.text('该卡当前状态不可充值'), findsOneWidget);

    final disabled = FakeICCardRepository()
      ..card = const ICCardDto(
        cardNo: '111222333',
        status: 'disabled',
        balanceCents: 0,
        canRecharge: false,
        recentLedgers: [],
      );
    final disabledCubit = ICCardCubit(repository: disabled);
    addTearDown(disabledCubit.close);
    await disabledCubit.query('111222333');

    await tester.pumpWidget(_app(ICCardPage(cubit: disabledCubit)));
    await tester.pumpAndSettle();

    expect(find.text('已停用'), findsOneWidget);
    expect(find.text('待匹配'), findsNothing);
  });

  testWidgets('台账记录类型按多语言展示，停用与启用不再归入系统', (tester) async {
    final repository = FakeICCardRepository()
      ..card = const ICCardDto(
        cardNo: '123456789',
        status: 'enabled',
        balanceCents: 5000,
        canRecharge: true,
        recentLedgers: [
          ICCardLedgerDto(
            type: 'disable',
            amountCents: 0,
            balanceCents: 5000,
            occurredAt: '2026-12-29T02:00:00Z',
            remark: '',
          ),
          ICCardLedgerDto(
            type: 'enable',
            amountCents: 0,
            balanceCents: 5000,
            occurredAt: '2026-12-28T02:00:00Z',
            remark: '',
          ),
          ICCardLedgerDto(
            type: 'recharge',
            amountCents: 5000,
            balanceCents: 5000,
            occurredAt: '2026-12-27T02:00:00Z',
            remark: '',
          ),
        ],
      );
    final cubit = ICCardCubit(repository: repository);
    addTearDown(cubit.close);
    await cubit.query('123456789');

    await tester.pumpWidget(_app(ICCardPage(cubit: cubit)));
    await tester.pumpAndSettle();

    expect(find.text('台账记录（最近 10 条）'), findsOneWidget);
    expect(find.text('停用'), findsOneWidget);
    expect(find.text('启用'), findsOneWidget);
    expect(find.text('系统'), findsNothing);

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('th'),
        supportedLocales: const [
          Locale('th'),
          Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
        ],
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: ICCardPage(cubit: cubit),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('บันทึกรายการ (ล่าสุด 10 รายการ)'), findsOneWidget);
    expect(find.text('ระงับการใช้งาน'), findsOneWidget);
    expect(find.text('เปิดใช้งาน'), findsOneWidget);
  });

  testWidgets('台账记录摘要展示在类型标签后，时间单独一行', (tester) async {
    final repository = FakeICCardRepository()
      ..card = const ICCardDto(
        cardNo: '123456789',
        status: 'enabled',
        balanceCents: 5000,
        canRecharge: true,
        recentLedgers: [
          ICCardLedgerDto(
            type: 'recharge',
            amountCents: 5000,
            balanceCents: 5000,
            occurredAt: '2026-12-27T02:00:00Z',
            remark: '在线充值',
          ),
        ],
      );
    final cubit = ICCardCubit(repository: repository);
    addTearDown(cubit.close);
    await cubit.query('123456789');

    await tester.pumpWidget(_app(ICCardPage(cubit: cubit)));
    await tester.pumpAndSettle();

    final chip = find.descendant(
      of: find.byType(AppStatusChip),
      matching: find.text('充值'),
    );
    final remark = find.text('在线充值');
    expect(chip, findsOneWidget);
    expect(remark, findsOneWidget);
    expect(
      (tester.getCenter(remark).dy - tester.getCenter(chip).dy).abs(),
      lessThan(6),
    );
    expect(find.textContaining('· 在线充值'), findsNothing);

    final time = find.text('2026-12-27 09:00');
    expect(time, findsOneWidget);
    expect(
      tester.getTopLeft(time).dy,
      greaterThan(tester.getTopLeft(remark).dy),
    );
  });
}
