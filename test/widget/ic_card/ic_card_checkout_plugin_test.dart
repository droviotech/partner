import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/ic_card/ic_card_models.dart';
import 'package:partner/core/native/payment_gateway.dart';
import 'package:partner/features/ic_card/application/ic_card_checkout_cubit.dart';
import 'package:partner/features/ic_card/presentation/ic_card_checkout_page.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

import '../../support/fake_repositories.dart';

class _PluginICCardRepository extends FakeICCardRepository {
  @override
  Future<RechargeOrderDto> createRechargeOrder({
    required String cardNo,
    required int amountCents,
    required String paymentMethod,
    required String idempotencyKey,
  }) async {
    final base = await super.createRechargeOrder(
      cardNo: cardNo,
      amountCents: amountCents,
      paymentMethod: paymentMethod,
      idempotencyKey: idempotencyKey,
    );
    return RechargeOrderDto(
      orderNo: base.orderNo,
      cardNo: base.cardNo,
      amountCents: base.amountCents,
      paidCents: base.paidCents,
      refundCents: base.refundCents,
      paymentMethod: base.paymentMethod,
      status: base.status,
      abnormal: base.abnormal,
      abnormalReason: base.abnormalReason,
      refundStatus: base.refundStatus,
      initiatorType: base.initiatorType,
      payUrl: base.payUrl,
      qrCode: base.qrCode,
      expiresAt: base.expiresAt,
      createdAt: base.createdAt,
      paidAt: base.paidAt,
      paymentSession: const RechargePaymentSessionDto(
        provider: 'airwallex',
        paymentIntentId: 'int_plugin',
        clientSecret: 'secret_plugin',
        amount: 100,
        currency: 'THB',
        countryCode: 'TH',
        paymentMethods: ['rabbit_line_pay'],
      ),
    );
  }

  @override
  Future<RechargeOrderDto> syncPayment(String orderNo) async {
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
      paidAt: '2026-12-22T00:01:00Z',
    );
  }
}

class _FakePaymentGateway implements PaymentGateway {
  PaymentSessionRequest? request;

  @override
  void initialize({required bool production}) {}

  @override
  Future<PaymentOutcome> pay(PaymentSessionRequest request) async {
    this.request = request;
    return PaymentOutcome.success;
  }
}

class _PollingICCardRepository extends _PluginICCardRepository {
  int syncCalls = 0;

  @override
  Future<RechargeOrderDto> syncPayment(String orderNo) async {
    syncCalls += 1;
    if (syncCalls == 1) {
      return RechargeOrderDto(
        orderNo: orderNo,
        cardNo: '123456789',
        amountCents: 10000,
        paidCents: 0,
        refundCents: 0,
        paymentMethod: 'line_pay',
        status: 'pending_payment',
        abnormal: false,
        abnormalReason: '',
        refundStatus: 'none',
        initiatorType: 'partner',
        payUrl: '',
        qrCode: '',
        expiresAt: '',
        createdAt: '2026-12-22T00:00:00Z',
        paidAt: '',
      );
    }
    return super.syncPayment(orderNo);
  }
}

class _InProgressPaymentGateway implements PaymentGateway {
  @override
  void initialize({required bool production}) {}

  @override
  Future<PaymentOutcome> pay(PaymentSessionRequest request) async =>
      PaymentOutcome.inProgress;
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
  testWidgets('后端返回插件会话时优先唤起 Airwallex 插件并同步支付结果', (tester) async {
    final repository = _PluginICCardRepository();
    final gateway = _FakePaymentGateway();
    final cubit = ICCardCheckoutCubit(repository: repository)
      ..init(cardNo: '123456789', amountCents: 10000)
      ..setChannel('line_pay');
    addTearDown(cubit.close);

    await tester.pumpWidget(
      _app(
        ICCardCheckoutPage(
          cardNo: '123456789',
          amountCents: 10000,
          cubit: cubit,
          paymentGateway: gateway,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('确认支付'));
    await tester.pumpAndSettle();

    expect(gateway.request, isNotNull);
    expect(gateway.request!.paymentIntentId, 'int_plugin');
    expect(gateway.request!.paymentMethods, ['rabbit_line_pay']);
    expect(gateway.request!.amount, 100);
    expect(cubit.state.status, CheckoutStatus.paid);
    expect(find.text('支付结果'), findsOneWidget);
    expect(find.text('支付成功'), findsOneWidget);
  });

  testWidgets('支付返回后自动轮询结果并跳转支付结果页', (tester) async {
    final repository = _PollingICCardRepository();
    final cubit = ICCardCheckoutCubit(repository: repository)
      ..init(cardNo: '123456789', amountCents: 10000)
      ..setChannel('line_pay');
    addTearDown(cubit.close);

    await tester.pumpWidget(
      _app(
        ICCardCheckoutPage(
          cardNo: '123456789',
          amountCents: 10000,
          cubit: cubit,
          paymentGateway: _InProgressPaymentGateway(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('确认支付'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(repository.syncCalls, 1);
    expect(find.text('正在确认支付结果…'), findsOneWidget);
    expect(find.text('去支付'), findsNothing);
    expect(find.text('刷新支付结果'), findsNothing);

    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    await tester.pumpAndSettle();
    expect(repository.syncCalls, 2);
    expect(find.text('支付结果'), findsOneWidget);
    expect(find.text('支付成功'), findsOneWidget);
  });
}
