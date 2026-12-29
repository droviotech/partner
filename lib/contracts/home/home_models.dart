import 'package:partner/contracts/common/json_utils.dart';
import 'package:partner/contracts/common/finance_status.dart';

class PartnerHomeDto {
  const PartnerHomeDto({
    required this.partnerId,
    required this.code,
    required this.name,
    required this.partnerType,
    required this.phone,
    required this.unsettledCents,
    required this.settlingCents,
    required this.appliableCents,
    required this.settledCents,
    required this.minWithdrawCents,
    required this.deviceCount,
    required this.onlineDeviceCount,
    required this.offlineDeviceCount,
    required this.abnormalDeviceCount,
    required this.monthOrderCount,
    required this.maintenanceCount,
    required this.workOrderTodo,
    this.todayIncomeCents = 0,
    this.todayWaterMl = 0,
    required this.withdrawalEligibility,
    required this.payoutReadiness,
  });

  final int partnerId;
  final String code;
  final String name;
  final String partnerType;
  final String phone;
  final int unsettledCents;
  final int settlingCents;
  final int appliableCents;
  final int settledCents;
  final int minWithdrawCents;
  final int deviceCount;
  final int onlineDeviceCount;
  final int offlineDeviceCount;
  final int abnormalDeviceCount;
  final int monthOrderCount;
  final int maintenanceCount;
  final int workOrderTodo;
  final int todayIncomeCents;
  final int todayWaterMl;
  final EligibilityDto withdrawalEligibility;
  final PayoutReadinessDto payoutReadiness;

  factory PartnerHomeDto.fromJson(Map<String, dynamic> json) => PartnerHomeDto(
    partnerId: asInt(json['partner_id']),
    code: asString(json['code']),
    name: asString(json['name']),
    partnerType: asString(json['partner_type']),
    phone: asString(json['phone']),
    unsettledCents: asInt(json['unsettled_cents']),
    settlingCents: asInt(json['settling_cents']),
    appliableCents: asInt(json['appliable_cents']),
    settledCents: asInt(json['settled_cents']),
    minWithdrawCents: asInt(json['min_withdraw_cents']),
    deviceCount: asInt(json['device_count']),
    onlineDeviceCount: asInt(json['online_device_count']),
    offlineDeviceCount: asInt(json['offline_device_count']),
    abnormalDeviceCount: asInt(json['abnormal_device_count']),
    monthOrderCount: asInt(json['month_order_count']),
    maintenanceCount: asInt(json['maintenance_count']),
    workOrderTodo: asInt(json['work_order_todo']),
    todayIncomeCents: asInt(json['today_income_cents']),
    todayWaterMl: asInt(json['today_water_ml']),
    withdrawalEligibility: EligibilityDto.fromJson(
      asMap(json['withdrawal_eligibility']) ?? const {},
    ),
    payoutReadiness: PayoutReadinessDto.fromJson(
      asMap(json['payout_readiness']) ?? const {},
    ),
  );
}
