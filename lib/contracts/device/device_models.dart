import 'package:partner/contracts/common/json_utils.dart';

class PartnerDeviceDto {
  const PartnerDeviceDto({
    required this.id,
    required this.sn,
    required this.name,
    required this.model,
    required this.ownership,
    required this.region,
    required this.address,
    required this.networkStatus,
    required this.runStatus,
    required this.tenureStart,
    required this.tenureVolumeMl,
    required this.todayVolumeMl,
  });

  final int id;
  final String sn;
  final String name;
  final String model;
  final String ownership;
  final String region;
  final String address;
  final String networkStatus;
  final String runStatus;
  final String tenureStart;
  final int tenureVolumeMl;
  final int todayVolumeMl;

  bool get isRental => ownership == 'rental';

  factory PartnerDeviceDto.fromJson(Map<String, dynamic> json) =>
      PartnerDeviceDto(
        id: asInt(json['id']),
        sn: asString(json['sn']),
        name: asString(json['name']),
        model: asString(json['model']),
        ownership: asString(json['ownership'], 'self'),
        region: asString(json['region']),
        address: asString(json['address']),
        networkStatus: asString(json['network_status'], 'offline'),
        runStatus: asString(json['run_status'], 'standby'),
        tenureStart: asString(json['tenure_start']),
        tenureVolumeMl: asInt(json['tenure_volume_ml']),
        todayVolumeMl: asInt(json['today_volume_ml']),
      );
}

class PartnerWaterOrderBriefDto {
  const PartnerWaterOrderBriefDto({
    required this.orderNo,
    required this.waterType,
    required this.actualVolumeMl,
    required this.totalCents,
    required this.profitAmountCents,
    required this.completedAt,
  });

  final String orderNo;
  final String waterType;
  final int actualVolumeMl;
  final int totalCents;
  final int profitAmountCents;
  final String completedAt;

  factory PartnerWaterOrderBriefDto.fromJson(Map<String, dynamic> json) =>
      PartnerWaterOrderBriefDto(
        orderNo: asString(json['order_no']),
        waterType: asString(json['water_type']),
        actualVolumeMl: asInt(json['actual_volume_ml']),
        totalCents: asInt(json['total_cents']),
        profitAmountCents: asInt(json['profit_amount_cents']),
        completedAt: asString(json['completed_at']),
      );
}

class PartnerWorkOrderBriefDto {
  const PartnerWorkOrderBriefDto({
    required this.id,
    required this.no,
    required this.problemType,
    required this.status,
    required this.createdAt,
  });

  final int id;
  final String no;
  final String problemType;
  final String status;
  final String createdAt;

  factory PartnerWorkOrderBriefDto.fromJson(Map<String, dynamic> json) =>
      PartnerWorkOrderBriefDto(
        id: asInt(json['id']),
        no: asString(json['no']),
        problemType: asString(json['problem_type']),
        status: asString(json['status']),
        createdAt: asString(json['created_at']),
      );
}

class PartnerDeviceDetailDto {
  const PartnerDeviceDetailDto({
    required this.device,
    required this.recentOrders,
    required this.workOrders,
    this.waterLevel,
    this.waterLevelMl = 0,
    this.tdsRaw,
    this.tdsPure,
    this.tdsMineral,
    this.tdsTank,
  });

  final PartnerDeviceDto device;
  final List<PartnerWaterOrderBriefDto> recentOrders;
  final List<PartnerWorkOrderBriefDto> workOrders;
  final String? waterLevel;
  final int waterLevelMl;
  final int? tdsRaw;
  final int? tdsPure;
  final int? tdsMineral;
  final int? tdsTank;

  factory PartnerDeviceDetailDto.fromJson(Map<String, dynamic> json) =>
      PartnerDeviceDetailDto(
        device: PartnerDeviceDto.fromJson(json),
        recentOrders: asMapList(
          json['recent_orders'],
        ).map(PartnerWaterOrderBriefDto.fromJson).toList(growable: false),
        workOrders: asMapList(
          json['work_orders'],
        ).map(PartnerWorkOrderBriefDto.fromJson).toList(growable: false),
        waterLevel: asNullableString(json['water_level']),
        waterLevelMl: asInt(json['water_level_ml']),
        tdsRaw: asNullableInt(json['tds_raw']),
        tdsPure: asNullableInt(json['tds_pure']),
        tdsMineral: asNullableInt(json['tds_mineral']),
        tdsTank: asNullableInt(json['tds_tank']),
      );
}
