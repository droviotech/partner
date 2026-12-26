import 'package:partner/contracts/common/json_utils.dart';

class PartnerOrderDto {
  const PartnerOrderDto({
    required this.orderNo,
    required this.deviceId,
    required this.deviceSn,
    this.deviceName = '',
    required this.waterType,
    required this.actualVolumeMl,
    required this.totalCents,
    required this.profitAmountCents,
    required this.completedAt,
  });

  final String orderNo;
  final int deviceId;
  final String deviceSn;
  final String deviceName;
  final String waterType;
  final int actualVolumeMl;
  final int totalCents;
  final int profitAmountCents;
  final String completedAt;

  factory PartnerOrderDto.fromJson(Map<String, dynamic> json) =>
      PartnerOrderDto(
        orderNo: asString(json['order_no']),
        deviceId: asInt(json['device_id']),
        deviceSn: asString(json['device_sn']),
        deviceName: asString(json['device_name']),
        waterType: asString(json['water_type']),
        actualVolumeMl: asInt(json['actual_volume_ml']),
        totalCents: asInt(json['total_cents']),
        profitAmountCents: asInt(json['profit_amount_cents']),
        completedAt: asString(json['completed_at']),
      );
}
