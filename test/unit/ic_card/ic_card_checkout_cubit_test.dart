import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/ic_card/ic_card_models.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/features/ic_card/application/ic_card_checkout_cubit.dart';

import '../../support/fake_repositories.dart';

class ControlledICCardRepository extends FakeICCardRepository {
  final List<String> keys = [];
  final List<ApiException?> createErrors = [];
  String? syncStatus;
  List<String> paymentMethods = const ['line_pay', 'alipay', 'wechat_pay'];
  RechargePaymentSessionDto? paymentSession;

  @override
  Future<List<String>> listPaymentMethods() async => paymentMethods;

  @override
  Future<RechargeOrderDto> createRechargeOrder({
    required String cardNo,
    required int amountCents,
    required String paymentMethod,
    required String idempotencyKey,
  }) async {
    keys.add(idempotencyKey);
    final error = createErrors.isEmpty ? null : createErrors.removeAt(0);
    if (error != null) throw error;
    final base = await super.createRechargeOrder(
      cardNo: cardNo,
      amountCents: amountCents,
      paymentMethod: paymentMethod,
      idempotencyKey: idempotencyKey,
    );
    final session = paymentSession;
    if (session == null) return base;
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
      paymentSession: session,
    );
  }

  @override
  Future<RechargeOrderDto> syncPayment(String orderNo) async {
    final base = await super.syncPayment(orderNo);
    final status = syncStatus;
    if (status == null) return base;
    return RechargeOrderDto(
      orderNo: base.orderNo,
      cardNo: base.cardNo,
      amountCents: base.amountCents,
      paidCents: status == 'paid' ? base.amountCents : 0,
      refundCents: 0,
      paymentMethod: base.paymentMethod,
      status: status,
      abnormal: false,
      abnormalReason: '',
      refundStatus: 'none',
      initiatorType: 'partner',
      payUrl: '',
      qrCode: '',
      expiresAt: '',
      createdAt: base.createdAt,
      paidAt: status == 'paid' ? '2026-12-21T02:05:00Z' : '',
    );
  }
}

void main() {
  test('初始化时加载服务端下发的支付渠道', () async {
    final repository = ControlledICCardRepository()
      ..paymentMethods = const ['wechat_pay'];
    final cubit = ICCardCheckoutCubit(repository: repository)
      ..init(cardNo: '123456789', amountCents: 10000);
    await Future<void>.delayed(Duration.zero);
    expect(cubit.state.channels, ['wechat_pay']);
    await cubit.close();
  });

  test('未选择支付渠道时提示错误', () async {
    final cubit = ICCardCheckoutCubit(repository: ControlledICCardRepository())
      ..init(cardNo: '123456789', amountCents: 10000);
    expect(await cubit.createOrder(), isNull);
    expect(cubit.state.error, 'checkoutSelectChannel');
    await cubit.close();
  });

  test('下单超时重试复用幂等键，同步后进入已支付', () async {
    final repository = ControlledICCardRepository()
      ..createErrors.add(const ApiException(type: ApiErrorType.timeout))
      ..syncStatus = 'paid';
    final cubit = ICCardCheckoutCubit(repository: repository)
      ..init(cardNo: '123456789', amountCents: 10000)
      ..setChannel('line_pay');

    expect(await cubit.createOrder(), isNull);
    final order = await cubit.createOrder();
    expect(order, isNotNull);
    expect(repository.keys[0], repository.keys[1]);

    await cubit.syncPayment();
    expect(cubit.state.status, CheckoutStatus.paid);
    await cubit.close();
  });

  test('同步仍为待支付时保留上次下单的插件支付会话', () async {
    final repository = ControlledICCardRepository()
      ..paymentSession = const RechargePaymentSessionDto(
        provider: 'airwallex',
        paymentIntentId: 'int_keep',
        clientSecret: 'secret_keep',
        amount: 100,
        currency: 'THB',
        countryCode: 'TH',
        paymentMethods: ['rabbit_line_pay'],
      );
    final cubit = ICCardCheckoutCubit(repository: repository)
      ..init(cardNo: '123456789', amountCents: 10000)
      ..setChannel('line_pay');

    expect(await cubit.createOrder(), isNotNull);
    await cubit.syncPayment();

    expect(cubit.state.status, CheckoutStatus.pending);
    expect(cubit.state.order?.paymentSession?.paymentIntentId, 'int_keep');
    await cubit.close();
  });
}
