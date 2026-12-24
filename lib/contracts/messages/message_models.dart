import 'package:partner/contracts/common/json_utils.dart';

class AppMessageDto {
  const AppMessageDto({
    required this.id,
    required this.type,
    required this.title,
    required this.summary,
    required this.publishedAt,
    required this.publisherName,
    required this.read,
    required this.active,
    required this.result,
    required this.relatedType,
    required this.relatedId,
    required this.relatedNo,
    required this.relatedWarehouseId,
  });

  final int id;
  final String type;
  final String title;
  final String summary;
  final String publishedAt;
  final String publisherName;
  final bool read;
  final bool active;
  final String result;
  final String relatedType;
  final int relatedId;
  final String relatedNo;
  final int relatedWarehouseId;

  factory AppMessageDto.fromJson(Map<String, dynamic> json) => AppMessageDto(
    id: asInt(json['id']),
    type: asString(json['type']),
    title: asString(json['title']),
    summary: asString(json['summary']),
    publishedAt: asString(json['published_at']),
    publisherName: asString(json['publisher_name']),
    read: asBool(json['read']),
    active: asBool(json['active']),
    result: asString(json['result']),
    relatedType: asString(json['related_type']),
    relatedId: asInt(json['related_id']),
    relatedNo: asString(json['related_no']),
    relatedWarehouseId: asInt(json['related_warehouse_id']),
  );
}

class AppMessageDetailDto {
  const AppMessageDetailDto({
    required this.id,
    required this.type,
    required this.title,
    required this.content,
    required this.publishedAt,
    required this.publisherName,
    required this.read,
    required this.active,
    required this.result,
    required this.relatedType,
    required this.relatedId,
    required this.relatedNo,
    required this.relatedWarehouseId,
    required this.regionCode,
  });

  final int id;
  final String type;
  final String title;
  final String content;
  final String publishedAt;
  final String publisherName;
  final bool read;
  final bool active;
  final String result;
  final String relatedType;
  final int relatedId;
  final String relatedNo;
  final int relatedWarehouseId;
  final String regionCode;

  factory AppMessageDetailDto.fromJson(Map<String, dynamic> json) =>
      AppMessageDetailDto(
        id: asInt(json['id']),
        type: asString(json['type']),
        title: asString(json['title']),
        content: asString(json['content']),
        publishedAt: asString(json['published_at']),
        publisherName: asString(json['publisher_name']),
        read: asBool(json['read']),
        active: asBool(json['active']),
        result: asString(json['result']),
        relatedType: asString(json['related_type']),
        relatedId: asInt(json['related_id']),
        relatedNo: asString(json['related_no']),
        relatedWarehouseId: asInt(json['related_warehouse_id']),
        regionCode: asString(json['region_code']),
      );
}

class AppMessagePageDto {
  const AppMessagePageDto({
    required this.items,
    required this.total,
    required this.unreadCounts,
    required this.unreadTotal,
  });

  final List<AppMessageDto> items;
  final int total;
  final Map<String, int> unreadCounts;
  final int unreadTotal;

  factory AppMessagePageDto.fromJson(Map<String, dynamic> json) =>
      AppMessagePageDto(
        items: asMapList(
          json['items'],
        ).map(AppMessageDto.fromJson).toList(growable: false),
        total: asInt(json['total']),
        unreadCounts: asIntMap(json['unread_counts']),
        unreadTotal: asInt(json['unread_total']),
      );
}
