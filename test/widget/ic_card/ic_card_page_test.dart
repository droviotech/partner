import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/contracts/ic_card/ic_card_models.dart';
import 'package:partner/core/routing/app_route_observer.dart';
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
}
