import 'package:partner/contracts/common/json_utils.dart';
import 'package:partner/contracts/device/device_models.dart';

class WorkOrderSummaryDto {
  const WorkOrderSummaryDto({
    required this.no,
    required this.deviceName,
    required this.deviceSn,
    required this.problemType,
    required this.status,
    required this.source,
    required this.regionCode,
    required this.address,
    required this.assigneeName,
    this.closeReason = '',
    required this.createdAt,
    required this.installationTargetLocation,
    required this.transferTargetLocation,
  });

  final String no;
  final String deviceName;
  final String deviceSn;
  final String problemType;
  final String status;
  final String source;
  final String regionCode;
  final String address;
  final String assigneeName;
  final String closeReason;
  final String createdAt;
  final String installationTargetLocation;
  final String transferTargetLocation;

  factory WorkOrderSummaryDto.fromJson(Map<String, dynamic> json) =>
      WorkOrderSummaryDto(
        no: asString(json['no']),
        deviceName: asString(json['device_name']),
        deviceSn: asString(json['device_sn']),
        problemType: asString(json['problem_type']),
        status: asString(json['status']),
        source: asString(json['source']),
        regionCode: asString(json['region_code']),
        address: asString(json['address']),
        assigneeName: asString(json['assignee_name']),
        closeReason: asString(json['close_reason']),
        createdAt: asString(json['created_at']),
        installationTargetLocation: asString(
          json['installation_target_location'],
        ),
        transferTargetLocation: asString(json['transfer_target_location']),
      );
}

class WorkOrderEventDto {
  const WorkOrderEventDto({
    required this.eventType,
    required this.operatorType,
    required this.operatorName,
    required this.note,
    required this.createdAt,
  });

  final String eventType;
  final String operatorType;
  final String operatorName;
  final String note;
  final String createdAt;

  factory WorkOrderEventDto.fromJson(Map<String, dynamic> json) =>
      WorkOrderEventDto(
        eventType: asString(json['event_type']),
        operatorType: asString(json['operator_type']),
        operatorName: asString(json['operator_name']),
        note: asString(json['note']),
        createdAt: asString(json['created_at']),
      );
}

class WorkOrderDetailDto {
  const WorkOrderDetailDto({
    required this.no,
    required this.source,
    required this.problemType,
    required this.status,
    required this.description,
    required this.deviceId,
    required this.deviceSn,
    this.deviceName = '',
    required this.regionCode,
    this.regionPath,
    this.address = '',
    required this.assigneeId,
    required this.assigneeName,
    required this.assigneePhone,
    required this.creatorId,
    required this.creatorName,
    required this.createdAt,
    required this.assignedAt,
    required this.receivedAt,
    required this.startedAt,
    required this.completedAt,
    required this.closedAt,
    required this.closeReason,
    required this.processingNote,
    required this.attachmentUrls,
    required this.processingPhotos,
    required this.alarmTypes,
    required this.events,
  });

  final String no;
  final String source;
  final String problemType;
  final String status;
  final String description;
  final int deviceId;
  final String deviceSn;
  final String deviceName;
  final String regionCode;
  final PartnerRegionPathDto? regionPath;
  final String address;
  final int assigneeId;
  final String assigneeName;
  final String assigneePhone;
  final int creatorId;
  final String creatorName;
  final String createdAt;
  final String assignedAt;
  final String receivedAt;
  final String startedAt;
  final String completedAt;
  final String closedAt;
  final String closeReason;
  final String processingNote;
  final List<String> attachmentUrls;
  final List<String> processingPhotos;
  final List<String> alarmTypes;
  final List<WorkOrderEventDto> events;

  factory WorkOrderDetailDto.fromJson(Map<String, dynamic> json) =>
      WorkOrderDetailDto(
        no: asString(json['no']),
        source: asString(json['source']),
        problemType: asString(json['problem_type']),
        status: asString(json['status']),
        description: asString(json['description']),
        deviceId: asInt(json['device_id']),
        deviceSn: asString(json['device_sn']),
        deviceName: asString(json['device_name']),
        regionCode: asString(json['region_code']),
        regionPath: asMap(json['region_path']) == null
            ? null
            : PartnerRegionPathDto.fromJson(asMap(json['region_path'])!),
        address: asString(json['address']),
        assigneeId: asInt(json['assignee_id']),
        assigneeName: asString(json['assignee_name']),
        assigneePhone: asString(json['assignee_phone']),
        creatorId: asInt(json['creator_id']),
        creatorName: asString(json['creator_name']),
        createdAt: asString(json['created_at']),
        assignedAt: asString(json['assigned_at']),
        receivedAt: asString(json['received_at']),
        startedAt: asString(json['started_at']),
        completedAt: asString(json['completed_at']),
        closedAt: asString(json['closed_at']),
        closeReason: asString(json['close_reason']),
        processingNote: asString(json['processing_note']),
        attachmentUrls: asStringList(json['attachment_urls']),
        processingPhotos: asStringList(json['processing_photos']),
        alarmTypes: asStringList(json['alarm_types']),
        events: asMapList(
          json['events'],
        ).map(WorkOrderEventDto.fromJson).toList(growable: false),
      );
}

class WorkOrderCreateParams {
  const WorkOrderCreateParams({
    required this.deviceId,
    required this.problemType,
    required this.description,
    this.attachmentUrls = const [],
  });

  final int deviceId;
  final String problemType;
  final String description;
  final List<String> attachmentUrls;

  Map<String, dynamic> toJson() => {
    'device_id': deviceId,
    'problem_type': problemType,
    'description': description,
    'attachment_urls': attachmentUrls,
  };
}
