import 'package:partner/contracts/common/json_utils.dart';

class ICCardLedgerDto {
  const ICCardLedgerDto({
    required this.type,
    required this.amountCents,
    required this.balanceCents,
    required this.occurredAt,
    required this.remark,
  });

  final String type;
  final int amountCents;
  final int balanceCents;
  final String occurredAt;
  final String remark;

  factory ICCardLedgerDto.fromJson(Map<String, dynamic> json) =>
      ICCardLedgerDto(
        type: asString(json['type']),
        amountCents: asInt(json['amount_cents']),
        balanceCents: asInt(json['balance_cents']),
        occurredAt: asString(json['occurred_at']),
        remark: asString(json['remark']),
      );
}

class ICCardDto {
  const ICCardDto({
    required this.cardNo,
    required this.status,
    required this.balanceCents,
    required this.canRecharge,
    required this.recentLedgers,
    this.maxRechargeCents = 1000000,
  });

  final String cardNo;
  final String status;
  final int balanceCents;
  final bool canRecharge;
  final int maxRechargeCents;
  final List<ICCardLedgerDto> recentLedgers;

  factory ICCardDto.fromJson(Map<String, dynamic> json) => ICCardDto(
    cardNo: asString(json['card_no']),
    status: asString(json['status']),
    balanceCents: asInt(json['balance_cents']),
    canRecharge: asBool(json['can_recharge']),
    maxRechargeCents: json['max_recharge_cents'] == null
        ? 1000000
        : asInt(json['max_recharge_cents']),
    recentLedgers: asMapList(
      json['recent_ledgers'],
    ).map(ICCardLedgerDto.fromJson).toList(growable: false),
  );
}

class RechargeOrderDto {
  const RechargeOrderDto({
    required this.orderNo,
    required this.cardNo,
    required this.amountCents,
    required this.paidCents,
    required this.refundCents,
    required this.paymentMethod,
    required this.status,
    required this.abnormal,
    required this.abnormalReason,
    required this.refundStatus,
    required this.initiatorType,
    required this.payUrl,
    required this.qrCode,
    required this.expiresAt,
    required this.createdAt,
    required this.paidAt,
    this.paymentSession,
  });

  final String orderNo;
  final String cardNo;
  final int amountCents;
  final int paidCents;
  final int refundCents;
  final String paymentMethod;
  final String status;
  final bool abnormal;
  final String abnormalReason;
  final String refundStatus;
  final String initiatorType;
  final String payUrl;
  final String qrCode;
  final String expiresAt;
  final String createdAt;
  final String paidAt;
  final RechargePaymentSessionDto? paymentSession;

  factory RechargeOrderDto.fromJson(Map<String, dynamic> json) {
    final paymentSessionJson = asMap(json['payment_session']);
    return RechargeOrderDto(
      orderNo: asString(json['order_no']),
      cardNo: asString(json['card_no']),
      amountCents: asInt(json['amount_cents']),
      paidCents: asInt(json['paid_cents']),
      refundCents: asInt(json['refund_cents']),
      paymentMethod: asString(json['payment_method']),
      status: asString(json['status']),
      abnormal: asBool(json['abnormal']),
      abnormalReason: asString(json['abnormal_reason']),
      refundStatus: asString(json['refund_status']),
      initiatorType: asString(json['initiator_type']),
      payUrl: asString(json['pay_url']),
      qrCode: asString(json['qr_code']),
      expiresAt: asString(json['expires_at']),
      createdAt: asString(json['created_at']),
      paidAt: asString(json['paid_at']),
      paymentSession: paymentSessionJson == null
          ? null
          : RechargePaymentSessionDto.fromJson(paymentSessionJson),
    );
  }
}

class RechargePaymentSessionDto {
  const RechargePaymentSessionDto({
    required this.provider,
    required this.paymentIntentId,
    required this.clientSecret,
    required this.amount,
    required this.currency,
    required this.countryCode,
    required this.paymentMethods,
  });

  final String provider;
  final String paymentIntentId;
  final String clientSecret;
  final double amount;
  final String currency;
  final String countryCode;
  final List<String> paymentMethods;

  bool get isUsable =>
      paymentIntentId.isNotEmpty &&
      clientSecret.isNotEmpty &&
      currency.isNotEmpty &&
      paymentMethods.isNotEmpty;

  factory RechargePaymentSessionDto.fromJson(Map<String, dynamic> json) =>
      RechargePaymentSessionDto(
        provider: asString(json['provider']),
        paymentIntentId: asString(json['payment_intent_id']),
        clientSecret: asString(json['client_secret']),
        amount: switch (json['amount']) {
          num value => value.toDouble(),
          String value => double.tryParse(value) ?? 0,
          _ => 0,
        },
        currency: asString(json['currency']),
        countryCode: asString(json['country_code']),
        paymentMethods: asStringList(json['payment_methods']),
      );
}

class RechargeOrderPageDto {
  const RechargeOrderPageDto({
    required this.items,
    required this.total,
    required this.paidTotalCents,
  });

  final List<RechargeOrderDto> items;
  final int total;
  final int paidTotalCents;

  bool get hasMore => items.length < total;

  factory RechargeOrderPageDto.fromJson(Map<String, dynamic> json) =>
      RechargeOrderPageDto(
        items: asMapList(
          json['items'],
        ).map(RechargeOrderDto.fromJson).toList(growable: false),
        total: asInt(json['total']),
        paidTotalCents: asInt(json['paid_total_cents']),
      );
}
