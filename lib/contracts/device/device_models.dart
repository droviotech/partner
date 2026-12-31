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
    this.waterLevel,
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
  final String? waterLevel;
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
        waterLevel: asNullableString(json['water_level']),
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

class PartnerRegionNodeDto {
  const PartnerRegionNodeDto({
    required this.name,
    required this.nameTh,
    required this.nameEn,
  });

  final String name;
  final String nameTh;
  final String nameEn;

  String localized(bool thai) {
    if (thai && nameTh.trim().isNotEmpty) return nameTh.trim();
    if (name.trim().isNotEmpty) return name.trim();
    return nameEn.trim();
  }

  factory PartnerRegionNodeDto.fromJson(Map<String, dynamic> json) =>
      PartnerRegionNodeDto(
        name: asString(json['name']),
        nameTh: asString(json['name_th']),
        nameEn: asString(json['name_en']),
      );
}

/// 设备所在地区的完整区划路径（省/市/县），用于本地化展示
class PartnerRegionPathDto {
  const PartnerRegionPathDto({this.province, this.city, this.district});

  final PartnerRegionNodeDto? province;
  final PartnerRegionNodeDto? city;
  final PartnerRegionNodeDto? district;

  String localizedLabel(bool thai) {
    final parts = <String>[
      for (final node in [province, city, district])
        if (node != null) node.localized(thai),
    ].where((part) => part.isNotEmpty).toList(growable: false);
    return parts.join(' / ');
  }

  factory PartnerRegionPathDto.fromJson(Map<String, dynamic> json) {
    PartnerRegionNodeDto? parse(String key) {
      final node = asMap(json[key]);
      if (node == null) return null;
      return PartnerRegionNodeDto.fromJson(node);
    }

    return PartnerRegionPathDto(
      province: parse('province'),
      city: parse('city'),
      district: parse('district'),
    );
  }
}

class PartnerDeviceAlarmDto {
  const PartnerDeviceAlarmDto({
    required this.id,
    required this.type,
    required this.level,
    required this.message,
    required this.createdAt,
  });

  final int id;
  final String type;
  final String level;
  final String message;
  final String createdAt;

  factory PartnerDeviceAlarmDto.fromJson(Map<String, dynamic> json) =>
      PartnerDeviceAlarmDto(
        id: asInt(json['id']),
        type: asString(json['type']),
        level: asString(json['level']),
        message: asString(json['message']),
        createdAt: asString(json['created_at']),
      );
}

class PartnerDeviceDetailDto {
  const PartnerDeviceDetailDto({
    required this.device,
    required this.recentOrders,
    required this.workOrders,
    this.alarms = const [],
    this.ownerName = '',
    this.inUse = true,
    this.regionPath,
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
  final List<PartnerDeviceAlarmDto> alarms;
  final String ownerName;
  final bool inUse;
  final PartnerRegionPathDto? regionPath;
  final String? waterLevel;
  final int waterLevelMl;
  final int? tdsRaw;
  final int? tdsPure;
  final int? tdsMineral;
  final int? tdsTank;

  factory PartnerDeviceDetailDto.fromJson(Map<String, dynamic> json) {
    final regionPathJson = asMap(json['region_path']);
    return PartnerDeviceDetailDto(
      device: PartnerDeviceDto.fromJson(json),
      recentOrders: asMapList(
        json['recent_orders'],
      ).map(PartnerWaterOrderBriefDto.fromJson).toList(growable: false),
      workOrders: asMapList(
        json['work_orders'],
      ).map(PartnerWorkOrderBriefDto.fromJson).toList(growable: false),
      alarms: asMapList(
        json['alarms'],
      ).map(PartnerDeviceAlarmDto.fromJson).toList(growable: false),
      ownerName: asString(json['owner_name']),
      inUse: json['in_use'] == null ? true : asBool(json['in_use']),
      regionPath: regionPathJson == null
          ? null
          : PartnerRegionPathDto.fromJson(regionPathJson),
      waterLevel: asNullableString(json['water_level']),
      waterLevelMl: asInt(json['water_level_ml']),
      tdsRaw: asNullableInt(json['tds_raw']),
      tdsPure: asNullableInt(json['tds_pure']),
      tdsMineral: asNullableInt(json['tds_mineral']),
      tdsTank: asNullableInt(json['tds_tank']),
    );
  }
}
