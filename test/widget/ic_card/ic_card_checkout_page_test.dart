import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/contracts/ic_card/ic_card_models.dart';
import 'package:partner/features/ic_card/application/ic_card_checkout_cubit.dart';
import 'package:partner/features/ic_card/presentation/ic_card_checkout_page.dart';
import 'package:partner/features/ic_card/presentation/ic_card_payment_result_page.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

import '../../support/fake_repositories.dart';

class _RecordingICCardRepository extends FakeICCardRepository {
  final List<String> cancelledOrders = [];

  @override
  Future<RechargeOrderDto> cancelRechargeOrder(String orderNo) async {
    cancelledOrders.add(orderNo);
    return super.cancelRechargeOrder(orderNo);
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
  testWidgets('未选择支付渠道时确认支付按钮禁用', (tester) async {
    final cubit = ICCardCheckoutCubit(repository: _RecordingICCardRepository())
      ..init(cardNo: '123456789', amountCents: 10000);

    await tester.pumpWidget(
      _app(
        ICCardCheckoutPage(
          cardNo: '123456789',
          amountCents: 10000,
          cubit: cubit,
        ),
      ),
    );
    await tester.pumpAndSettle();

    final disabled = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, '确认支付'),
    );
    expect(disabled.onPressed, isNull);

    await tester.tap(find.text('LINE Pay'));
    await tester.pump();
    final enabled = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, '确认支付'),
    );
    expect(enabled.onPressed, isNotNull);
    await cubit.close();
  });

  testWidgets('进入收银台后倒计时持续递减', (tester) async {
    final cubit = ICCardCheckoutCubit(repository: _RecordingICCardRepository())
      ..init(cardNo: '123456789', amountCents: 10000);

    await tester.pumpWidget(
      _app(
        ICCardCheckoutPage(
          cardNo: '123456789',
          amountCents: 10000,
          cubit: cubit,
        ),
      ),
    );
    expect(find.text('05:00'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    expect(find.text('04:58'), findsOneWidget);
    await cubit.close();
  });

  testWidgets('倒计时结束取消待支付订单并进入支付结果超时页', (tester) async {
    final repository = _RecordingICCardRepository();
    final cubit = ICCardCheckoutCubit(repository: repository)
      ..init(cardNo: '123456789', amountCents: 10000)
      ..setChannel('line_pay');
    addTearDown(cubit.close);

    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => context.push('/ic-card/checkout'),
                child: const Text('打开发起充值'),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/ic-card/checkout',
          builder: (context, state) => ICCardCheckoutPage(
            cardNo: '123456789',
            amountCents: 10000,
            cubit: cubit,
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
            timedOut: state.uri.queryParameters['timeout'] == '1',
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

    await tester.tap(find.text('打开发起充值'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('确认支付'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(cubit.state.status, CheckoutStatus.pending);

    await tester.pump(const Duration(seconds: 300));
    await tester.pumpAndSettle();

    expect(repository.cancelledOrders, ['RC202612210001']);
    expect(cubit.state.status, CheckoutStatus.timeout);
    expect(find.byType(ICCardPaymentResultPage), findsOneWidget);
    expect(find.text('支付超时'), findsOneWidget);
    expect(find.text('充值已取消'), findsOneWidget);
    expect(find.text('返回'), findsOneWidget);
    expect(find.text('重试'), findsNothing);
    expect(find.text('打开发起充值'), findsNothing);
  });
}
