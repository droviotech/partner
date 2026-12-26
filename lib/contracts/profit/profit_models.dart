import 'package:partner/contracts/common/finance_status.dart';
import 'package:partner/contracts/common/json_utils.dart';

class CommissionBillDto {
  const CommissionBillDto({
    required this.billNo,
    required this.partnerId,
    required this.partnerCode,
    required this.partnerName,
    required this.partnerType,
    required this.businessDate,
    required this.deviceCount,
    required this.orderCount,
    required this.pureVolumeMl,
    required this.mineralVolumeMl,
    required this.amountCents,
    required this.createdAt,
  });

  final String billNo;
  final int partnerId;
  final String partnerCode;
  final String partnerName;
  final String partnerType;
  final String businessDate;
  final int deviceCount;
  final int orderCount;
  final int pureVolumeMl;
  final int mineralVolumeMl;
  final int amountCents;
  final String createdAt;

  factory CommissionBillDto.fromJson(Map<String, dynamic> json) =>
      CommissionBillDto(
        billNo: asString(json['bill_no']),
        partnerId: asInt(json['partner_id']),
        partnerCode: asString(json['partner_code']),
        partnerName: asString(json['partner_name']),
        partnerType: asString(json['partner_type']),
        businessDate: asString(json['business_date']),
        deviceCount: asInt(json['device_count']),
        orderCount: asInt(json['order_count']),
        pureVolumeMl: asInt(json['pure_volume_ml']),
        mineralVolumeMl: asInt(json['mineral_volume_ml']),
        amountCents: asInt(json['amount_cents']),
        createdAt: asString(json['created_at']),
      );
}

class CommissionBillOrderDto {
  const CommissionBillOrderDto({
    required this.orderNo,
    required this.deviceSn,
    required this.deviceName,
    required this.waterType,
    required this.volumeMl,
    required this.amountCents,
    required this.businessAt,
  });

  final String orderNo;
  final String deviceSn;
  final String deviceName;
  final String waterType;
  final int volumeMl;
  final int amountCents;
  final String businessAt;

  factory CommissionBillOrderDto.fromJson(Map<String, dynamic> json) =>
      CommissionBillOrderDto(
        orderNo: asString(json['order_no']),
        deviceSn: asString(json['device_sn']),
        deviceName: asString(json['device_name']),
        waterType: asString(json['water_type']),
        volumeMl: asInt(json['volume_ml']),
        amountCents: asInt(json['amount_cents']),
        businessAt: asString(json['business_at']),
      );
}

class CommissionBillDetailDto extends CommissionBillDto {
  const CommissionBillDetailDto({
    required super.billNo,
    required super.partnerId,
    required super.partnerCode,
    required super.partnerName,
    required super.partnerType,
    required super.businessDate,
    required super.deviceCount,
    required super.orderCount,
    required super.pureVolumeMl,
    required super.mineralVolumeMl,
    required super.amountCents,
    required super.createdAt,
    required this.pureAmountCents,
    required this.mineralAmountCents,
    required this.orders,
  });

  final int pureAmountCents;
  final int mineralAmountCents;
  final List<CommissionBillOrderDto> orders;

  factory CommissionBillDetailDto.fromJson(Map<String, dynamic> json) {
    final base = CommissionBillDto.fromJson(json);
    return CommissionBillDetailDto(
      billNo: base.billNo,
      partnerId: base.partnerId,
      partnerCode: base.partnerCode,
      partnerName: base.partnerName,
      partnerType: base.partnerType,
      businessDate: base.businessDate,
      deviceCount: base.deviceCount,
      orderCount: base.orderCount,
      pureVolumeMl: base.pureVolumeMl,
      mineralVolumeMl: base.mineralVolumeMl,
      amountCents: base.amountCents,
      createdAt: base.createdAt,
      pureAmountCents: asInt(json['pure_amount_cents']),
      mineralAmountCents: asInt(json['mineral_amount_cents']),
      orders: asMapList(
        json['orders'],
      ).map(CommissionBillOrderDto.fromJson).toList(growable: false),
    );
  }
}

class FinanceSummaryDto {
  const FinanceSummaryDto({
    required this.unsettledCents,
    required this.settlingCents,
    required this.appliableCents,
    required this.settledCents,
    required this.minWithdrawCents,
    required this.withdrawalEligibility,
    required this.payoutReadiness,
  });

  final int unsettledCents;
  final int settlingCents;
  final int appliableCents;
  final int settledCents;
  final int minWithdrawCents;
  final EligibilityDto withdrawalEligibility;
  final PayoutReadinessDto payoutReadiness;

  factory FinanceSummaryDto.fromJson(Map<String, dynamic> json) =>
      FinanceSummaryDto(
        unsettledCents: asInt(json['unsettled_cents']),
        settlingCents: asInt(json['settling_cents']),
        appliableCents: asInt(json['appliable_cents']),
        settledCents: asInt(json['settled_cents']),
        minWithdrawCents: asInt(json['min_withdraw_cents']),
        withdrawalEligibility: EligibilityDto.fromJson(
          asMap(json['withdrawal_eligibility']) ?? const {},
        ),
        payoutReadiness: PayoutReadinessDto.fromJson(
          asMap(json['payout_readiness']) ?? const {},
        ),
      );
}
