// coverage:ignore-file
// ignore_for_file: type=lint

import 'package:json_annotation/json_annotation.dart';
import 'package:collection/collection.dart';
import 'dart:convert';

import 'openapi.enums.swagger.dart' as enums;

part 'openapi.models.swagger.g.dart';

@JsonSerializable(explicitToJson: true)
class ErrsError {
  const ErrsError({this.code, this.details, this.message});

  factory ErrsError.fromJson(Map<String, dynamic> json) =>
      _$ErrsErrorFromJson(json);

  static const toJsonFactory = _$ErrsErrorToJson;
  Map<String, dynamic> toJson() => _$ErrsErrorToJson(this);

  @JsonKey(name: 'code')
  final String? code;
  @JsonKey(name: 'details')
  final dynamic details;
  @JsonKey(name: 'message')
  final String? message;
  static const fromJsonFactory = _$ErrsErrorFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ErrsError &&
            (identical(other.code, code) ||
                const DeepCollectionEquality().equals(other.code, code)) &&
            (identical(other.details, details) ||
                const DeepCollectionEquality().equals(
                  other.details,
                  details,
                )) &&
            (identical(other.message, message) ||
                const DeepCollectionEquality().equals(other.message, message)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(code) ^
      const DeepCollectionEquality().hash(details) ^
      const DeepCollectionEquality().hash(message) ^
      runtimeType.hashCode;
}

extension $ErrsErrorExtension on ErrsError {
  ErrsError copyWith({String? code, dynamic details, String? message}) {
    return ErrsError(
      code: code ?? this.code,
      details: details ?? this.details,
      message: message ?? this.message,
    );
  }

  ErrsError copyWithWrapped({
    Wrapped<String?>? code,
    Wrapped<dynamic>? details,
    Wrapped<String?>? message,
  }) {
    return ErrsError(
      code: (code != null ? code.value : this.code),
      details: (details != null ? details.value : this.details),
      message: (message != null ? message.value : this.message),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerAppMessageDetailResponse {
  const HandlerAppMessageDetailResponse({
    this.active,
    this.content,
    this.id,
    this.publishedAt,
    this.publisherName,
    this.read,
    this.regionCode,
    this.relatedId,
    this.relatedNo,
    this.relatedType,
    this.relatedWarehouseId,
    this.result,
    this.title,
    this.type,
  });

  factory HandlerAppMessageDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$HandlerAppMessageDetailResponseFromJson(json);

  static const toJsonFactory = _$HandlerAppMessageDetailResponseToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerAppMessageDetailResponseToJson(this);

  @JsonKey(name: 'active')
  final bool? active;
  @JsonKey(name: 'content')
  final String? content;
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'published_at')
  final String? publishedAt;
  @JsonKey(name: 'publisher_name')
  final String? publisherName;
  @JsonKey(name: 'read')
  final bool? read;
  @JsonKey(name: 'region_code')
  final String? regionCode;
  @JsonKey(name: 'related_id')
  final int? relatedId;
  @JsonKey(name: 'related_no')
  final String? relatedNo;
  @JsonKey(name: 'related_type')
  final String? relatedType;
  @JsonKey(name: 'related_warehouse_id')
  final int? relatedWarehouseId;
  @JsonKey(name: 'result')
  final String? result;
  @JsonKey(name: 'title')
  final String? title;
  @JsonKey(name: 'type')
  final String? type;
  static const fromJsonFactory = _$HandlerAppMessageDetailResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerAppMessageDetailResponse &&
            (identical(other.active, active) ||
                const DeepCollectionEquality().equals(other.active, active)) &&
            (identical(other.content, content) ||
                const DeepCollectionEquality().equals(
                  other.content,
                  content,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.publishedAt, publishedAt) ||
                const DeepCollectionEquality().equals(
                  other.publishedAt,
                  publishedAt,
                )) &&
            (identical(other.publisherName, publisherName) ||
                const DeepCollectionEquality().equals(
                  other.publisherName,
                  publisherName,
                )) &&
            (identical(other.read, read) ||
                const DeepCollectionEquality().equals(other.read, read)) &&
            (identical(other.regionCode, regionCode) ||
                const DeepCollectionEquality().equals(
                  other.regionCode,
                  regionCode,
                )) &&
            (identical(other.relatedId, relatedId) ||
                const DeepCollectionEquality().equals(
                  other.relatedId,
                  relatedId,
                )) &&
            (identical(other.relatedNo, relatedNo) ||
                const DeepCollectionEquality().equals(
                  other.relatedNo,
                  relatedNo,
                )) &&
            (identical(other.relatedType, relatedType) ||
                const DeepCollectionEquality().equals(
                  other.relatedType,
                  relatedType,
                )) &&
            (identical(other.relatedWarehouseId, relatedWarehouseId) ||
                const DeepCollectionEquality().equals(
                  other.relatedWarehouseId,
                  relatedWarehouseId,
                )) &&
            (identical(other.result, result) ||
                const DeepCollectionEquality().equals(other.result, result)) &&
            (identical(other.title, title) ||
                const DeepCollectionEquality().equals(other.title, title)) &&
            (identical(other.type, type) ||
                const DeepCollectionEquality().equals(other.type, type)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(active) ^
      const DeepCollectionEquality().hash(content) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(publishedAt) ^
      const DeepCollectionEquality().hash(publisherName) ^
      const DeepCollectionEquality().hash(read) ^
      const DeepCollectionEquality().hash(regionCode) ^
      const DeepCollectionEquality().hash(relatedId) ^
      const DeepCollectionEquality().hash(relatedNo) ^
      const DeepCollectionEquality().hash(relatedType) ^
      const DeepCollectionEquality().hash(relatedWarehouseId) ^
      const DeepCollectionEquality().hash(result) ^
      const DeepCollectionEquality().hash(title) ^
      const DeepCollectionEquality().hash(type) ^
      runtimeType.hashCode;
}

extension $HandlerAppMessageDetailResponseExtension
    on HandlerAppMessageDetailResponse {
  HandlerAppMessageDetailResponse copyWith({
    bool? active,
    String? content,
    int? id,
    String? publishedAt,
    String? publisherName,
    bool? read,
    String? regionCode,
    int? relatedId,
    String? relatedNo,
    String? relatedType,
    int? relatedWarehouseId,
    String? result,
    String? title,
    String? type,
  }) {
    return HandlerAppMessageDetailResponse(
      active: active ?? this.active,
      content: content ?? this.content,
      id: id ?? this.id,
      publishedAt: publishedAt ?? this.publishedAt,
      publisherName: publisherName ?? this.publisherName,
      read: read ?? this.read,
      regionCode: regionCode ?? this.regionCode,
      relatedId: relatedId ?? this.relatedId,
      relatedNo: relatedNo ?? this.relatedNo,
      relatedType: relatedType ?? this.relatedType,
      relatedWarehouseId: relatedWarehouseId ?? this.relatedWarehouseId,
      result: result ?? this.result,
      title: title ?? this.title,
      type: type ?? this.type,
    );
  }

  HandlerAppMessageDetailResponse copyWithWrapped({
    Wrapped<bool?>? active,
    Wrapped<String?>? content,
    Wrapped<int?>? id,
    Wrapped<String?>? publishedAt,
    Wrapped<String?>? publisherName,
    Wrapped<bool?>? read,
    Wrapped<String?>? regionCode,
    Wrapped<int?>? relatedId,
    Wrapped<String?>? relatedNo,
    Wrapped<String?>? relatedType,
    Wrapped<int?>? relatedWarehouseId,
    Wrapped<String?>? result,
    Wrapped<String?>? title,
    Wrapped<String?>? type,
  }) {
    return HandlerAppMessageDetailResponse(
      active: (active != null ? active.value : this.active),
      content: (content != null ? content.value : this.content),
      id: (id != null ? id.value : this.id),
      publishedAt: (publishedAt != null ? publishedAt.value : this.publishedAt),
      publisherName: (publisherName != null
          ? publisherName.value
          : this.publisherName),
      read: (read != null ? read.value : this.read),
      regionCode: (regionCode != null ? regionCode.value : this.regionCode),
      relatedId: (relatedId != null ? relatedId.value : this.relatedId),
      relatedNo: (relatedNo != null ? relatedNo.value : this.relatedNo),
      relatedType: (relatedType != null ? relatedType.value : this.relatedType),
      relatedWarehouseId: (relatedWarehouseId != null
          ? relatedWarehouseId.value
          : this.relatedWarehouseId),
      result: (result != null ? result.value : this.result),
      title: (title != null ? title.value : this.title),
      type: (type != null ? type.value : this.type),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerAppMessageListItem {
  const HandlerAppMessageListItem({
    this.active,
    this.id,
    this.publishedAt,
    this.publisherName,
    this.read,
    this.relatedId,
    this.relatedNo,
    this.relatedType,
    this.relatedWarehouseId,
    this.result,
    this.summary,
    this.title,
    this.type,
  });

  factory HandlerAppMessageListItem.fromJson(Map<String, dynamic> json) =>
      _$HandlerAppMessageListItemFromJson(json);

  static const toJsonFactory = _$HandlerAppMessageListItemToJson;
  Map<String, dynamic> toJson() => _$HandlerAppMessageListItemToJson(this);

  @JsonKey(name: 'active')
  final bool? active;
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'published_at')
  final String? publishedAt;
  @JsonKey(name: 'publisher_name')
  final String? publisherName;
  @JsonKey(name: 'read')
  final bool? read;
  @JsonKey(name: 'related_id')
  final int? relatedId;
  @JsonKey(name: 'related_no')
  final String? relatedNo;
  @JsonKey(name: 'related_type')
  final String? relatedType;
  @JsonKey(name: 'related_warehouse_id')
  final int? relatedWarehouseId;
  @JsonKey(name: 'result')
  final String? result;
  @JsonKey(name: 'summary')
  final String? summary;
  @JsonKey(name: 'title')
  final String? title;
  @JsonKey(name: 'type')
  final String? type;
  static const fromJsonFactory = _$HandlerAppMessageListItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerAppMessageListItem &&
            (identical(other.active, active) ||
                const DeepCollectionEquality().equals(other.active, active)) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.publishedAt, publishedAt) ||
                const DeepCollectionEquality().equals(
                  other.publishedAt,
                  publishedAt,
                )) &&
            (identical(other.publisherName, publisherName) ||
                const DeepCollectionEquality().equals(
                  other.publisherName,
                  publisherName,
                )) &&
            (identical(other.read, read) ||
                const DeepCollectionEquality().equals(other.read, read)) &&
            (identical(other.relatedId, relatedId) ||
                const DeepCollectionEquality().equals(
                  other.relatedId,
                  relatedId,
                )) &&
            (identical(other.relatedNo, relatedNo) ||
                const DeepCollectionEquality().equals(
                  other.relatedNo,
                  relatedNo,
                )) &&
            (identical(other.relatedType, relatedType) ||
                const DeepCollectionEquality().equals(
                  other.relatedType,
                  relatedType,
                )) &&
            (identical(other.relatedWarehouseId, relatedWarehouseId) ||
                const DeepCollectionEquality().equals(
                  other.relatedWarehouseId,
                  relatedWarehouseId,
                )) &&
            (identical(other.result, result) ||
                const DeepCollectionEquality().equals(other.result, result)) &&
            (identical(other.summary, summary) ||
                const DeepCollectionEquality().equals(
                  other.summary,
                  summary,
                )) &&
            (identical(other.title, title) ||
                const DeepCollectionEquality().equals(other.title, title)) &&
            (identical(other.type, type) ||
                const DeepCollectionEquality().equals(other.type, type)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(active) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(publishedAt) ^
      const DeepCollectionEquality().hash(publisherName) ^
      const DeepCollectionEquality().hash(read) ^
      const DeepCollectionEquality().hash(relatedId) ^
      const DeepCollectionEquality().hash(relatedNo) ^
      const DeepCollectionEquality().hash(relatedType) ^
      const DeepCollectionEquality().hash(relatedWarehouseId) ^
      const DeepCollectionEquality().hash(result) ^
      const DeepCollectionEquality().hash(summary) ^
      const DeepCollectionEquality().hash(title) ^
      const DeepCollectionEquality().hash(type) ^
      runtimeType.hashCode;
}

extension $HandlerAppMessageListItemExtension on HandlerAppMessageListItem {
  HandlerAppMessageListItem copyWith({
    bool? active,
    int? id,
    String? publishedAt,
    String? publisherName,
    bool? read,
    int? relatedId,
    String? relatedNo,
    String? relatedType,
    int? relatedWarehouseId,
    String? result,
    String? summary,
    String? title,
    String? type,
  }) {
    return HandlerAppMessageListItem(
      active: active ?? this.active,
      id: id ?? this.id,
      publishedAt: publishedAt ?? this.publishedAt,
      publisherName: publisherName ?? this.publisherName,
      read: read ?? this.read,
      relatedId: relatedId ?? this.relatedId,
      relatedNo: relatedNo ?? this.relatedNo,
      relatedType: relatedType ?? this.relatedType,
      relatedWarehouseId: relatedWarehouseId ?? this.relatedWarehouseId,
      result: result ?? this.result,
      summary: summary ?? this.summary,
      title: title ?? this.title,
      type: type ?? this.type,
    );
  }

  HandlerAppMessageListItem copyWithWrapped({
    Wrapped<bool?>? active,
    Wrapped<int?>? id,
    Wrapped<String?>? publishedAt,
    Wrapped<String?>? publisherName,
    Wrapped<bool?>? read,
    Wrapped<int?>? relatedId,
    Wrapped<String?>? relatedNo,
    Wrapped<String?>? relatedType,
    Wrapped<int?>? relatedWarehouseId,
    Wrapped<String?>? result,
    Wrapped<String?>? summary,
    Wrapped<String?>? title,
    Wrapped<String?>? type,
  }) {
    return HandlerAppMessageListItem(
      active: (active != null ? active.value : this.active),
      id: (id != null ? id.value : this.id),
      publishedAt: (publishedAt != null ? publishedAt.value : this.publishedAt),
      publisherName: (publisherName != null
          ? publisherName.value
          : this.publisherName),
      read: (read != null ? read.value : this.read),
      relatedId: (relatedId != null ? relatedId.value : this.relatedId),
      relatedNo: (relatedNo != null ? relatedNo.value : this.relatedNo),
      relatedType: (relatedType != null ? relatedType.value : this.relatedType),
      relatedWarehouseId: (relatedWarehouseId != null
          ? relatedWarehouseId.value
          : this.relatedWarehouseId),
      result: (result != null ? result.value : this.result),
      summary: (summary != null ? summary.value : this.summary),
      title: (title != null ? title.value : this.title),
      type: (type != null ? type.value : this.type),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerAppMessageListResponse {
  const HandlerAppMessageListResponse({
    this.items,
    this.total,
    this.unreadCounts,
    this.unreadTotal,
  });

  factory HandlerAppMessageListResponse.fromJson(Map<String, dynamic> json) =>
      _$HandlerAppMessageListResponseFromJson(json);

  static const toJsonFactory = _$HandlerAppMessageListResponseToJson;
  Map<String, dynamic> toJson() => _$HandlerAppMessageListResponseToJson(this);

  @JsonKey(name: 'items', defaultValue: <HandlerAppMessageListItem>[])
  final List<HandlerAppMessageListItem>? items;
  @JsonKey(name: 'total')
  final int? total;
  @JsonKey(name: 'unread_counts')
  final Map<String, dynamic>? unreadCounts;
  @JsonKey(name: 'unread_total')
  final int? unreadTotal;
  static const fromJsonFactory = _$HandlerAppMessageListResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerAppMessageListResponse &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.unreadCounts, unreadCounts) ||
                const DeepCollectionEquality().equals(
                  other.unreadCounts,
                  unreadCounts,
                )) &&
            (identical(other.unreadTotal, unreadTotal) ||
                const DeepCollectionEquality().equals(
                  other.unreadTotal,
                  unreadTotal,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(unreadCounts) ^
      const DeepCollectionEquality().hash(unreadTotal) ^
      runtimeType.hashCode;
}

extension $HandlerAppMessageListResponseExtension
    on HandlerAppMessageListResponse {
  HandlerAppMessageListResponse copyWith({
    List<HandlerAppMessageListItem>? items,
    int? total,
    Map<String, dynamic>? unreadCounts,
    int? unreadTotal,
  }) {
    return HandlerAppMessageListResponse(
      items: items ?? this.items,
      total: total ?? this.total,
      unreadCounts: unreadCounts ?? this.unreadCounts,
      unreadTotal: unreadTotal ?? this.unreadTotal,
    );
  }

  HandlerAppMessageListResponse copyWithWrapped({
    Wrapped<List<HandlerAppMessageListItem>?>? items,
    Wrapped<int?>? total,
    Wrapped<Map<String, dynamic>?>? unreadCounts,
    Wrapped<int?>? unreadTotal,
  }) {
    return HandlerAppMessageListResponse(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      unreadCounts: (unreadCounts != null
          ? unreadCounts.value
          : this.unreadCounts),
      unreadTotal: (unreadTotal != null ? unreadTotal.value : this.unreadTotal),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerAppMessageUnreadCountResponse {
  const HandlerAppMessageUnreadCountResponse({this.unreadTotal});

  factory HandlerAppMessageUnreadCountResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerAppMessageUnreadCountResponseFromJson(json);

  static const toJsonFactory = _$HandlerAppMessageUnreadCountResponseToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerAppMessageUnreadCountResponseToJson(this);

  @JsonKey(name: 'unread_total')
  final int? unreadTotal;
  static const fromJsonFactory = _$HandlerAppMessageUnreadCountResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerAppMessageUnreadCountResponse &&
            (identical(other.unreadTotal, unreadTotal) ||
                const DeepCollectionEquality().equals(
                  other.unreadTotal,
                  unreadTotal,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(unreadTotal) ^ runtimeType.hashCode;
}

extension $HandlerAppMessageUnreadCountResponseExtension
    on HandlerAppMessageUnreadCountResponse {
  HandlerAppMessageUnreadCountResponse copyWith({int? unreadTotal}) {
    return HandlerAppMessageUnreadCountResponse(
      unreadTotal: unreadTotal ?? this.unreadTotal,
    );
  }

  HandlerAppMessageUnreadCountResponse copyWithWrapped({
    Wrapped<int?>? unreadTotal,
  }) {
    return HandlerAppMessageUnreadCountResponse(
      unreadTotal: (unreadTotal != null ? unreadTotal.value : this.unreadTotal),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerCommissionBillDetailResponse {
  const HandlerCommissionBillDetailResponse({
    this.amountCents,
    this.billNo,
    this.businessDate,
    this.createdAt,
    this.deviceCount,
    this.mineralAmountCents,
    this.mineralVolumeMl,
    this.orderCount,
    this.orders,
    this.partnerCode,
    this.partnerId,
    this.partnerName,
    this.partnerType,
    this.pureAmountCents,
    this.pureVolumeMl,
  });

  factory HandlerCommissionBillDetailResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerCommissionBillDetailResponseFromJson(json);

  static const toJsonFactory = _$HandlerCommissionBillDetailResponseToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerCommissionBillDetailResponseToJson(this);

  @JsonKey(name: 'amount_cents')
  final int? amountCents;
  @JsonKey(name: 'bill_no')
  final String? billNo;
  @JsonKey(name: 'business_date')
  final String? businessDate;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'device_count')
  final int? deviceCount;
  @JsonKey(name: 'mineral_amount_cents')
  final int? mineralAmountCents;
  @JsonKey(name: 'mineral_volume_ml')
  final int? mineralVolumeMl;
  @JsonKey(name: 'order_count')
  final int? orderCount;
  @JsonKey(name: 'orders', defaultValue: <HandlerCommissionBillOrderItem>[])
  final List<HandlerCommissionBillOrderItem>? orders;
  @JsonKey(name: 'partner_code')
  final String? partnerCode;
  @JsonKey(name: 'partner_id')
  final int? partnerId;
  @JsonKey(name: 'partner_name')
  final String? partnerName;
  @JsonKey(name: 'partner_type')
  final String? partnerType;
  @JsonKey(name: 'pure_amount_cents')
  final int? pureAmountCents;
  @JsonKey(name: 'pure_volume_ml')
  final int? pureVolumeMl;
  static const fromJsonFactory = _$HandlerCommissionBillDetailResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerCommissionBillDetailResponse &&
            (identical(other.amountCents, amountCents) ||
                const DeepCollectionEquality().equals(
                  other.amountCents,
                  amountCents,
                )) &&
            (identical(other.billNo, billNo) ||
                const DeepCollectionEquality().equals(other.billNo, billNo)) &&
            (identical(other.businessDate, businessDate) ||
                const DeepCollectionEquality().equals(
                  other.businessDate,
                  businessDate,
                )) &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(
                  other.createdAt,
                  createdAt,
                )) &&
            (identical(other.deviceCount, deviceCount) ||
                const DeepCollectionEquality().equals(
                  other.deviceCount,
                  deviceCount,
                )) &&
            (identical(other.mineralAmountCents, mineralAmountCents) ||
                const DeepCollectionEquality().equals(
                  other.mineralAmountCents,
                  mineralAmountCents,
                )) &&
            (identical(other.mineralVolumeMl, mineralVolumeMl) ||
                const DeepCollectionEquality().equals(
                  other.mineralVolumeMl,
                  mineralVolumeMl,
                )) &&
            (identical(other.orderCount, orderCount) ||
                const DeepCollectionEquality().equals(
                  other.orderCount,
                  orderCount,
                )) &&
            (identical(other.orders, orders) ||
                const DeepCollectionEquality().equals(other.orders, orders)) &&
            (identical(other.partnerCode, partnerCode) ||
                const DeepCollectionEquality().equals(
                  other.partnerCode,
                  partnerCode,
                )) &&
            (identical(other.partnerId, partnerId) ||
                const DeepCollectionEquality().equals(
                  other.partnerId,
                  partnerId,
                )) &&
            (identical(other.partnerName, partnerName) ||
                const DeepCollectionEquality().equals(
                  other.partnerName,
                  partnerName,
                )) &&
            (identical(other.partnerType, partnerType) ||
                const DeepCollectionEquality().equals(
                  other.partnerType,
                  partnerType,
                )) &&
            (identical(other.pureAmountCents, pureAmountCents) ||
                const DeepCollectionEquality().equals(
                  other.pureAmountCents,
                  pureAmountCents,
                )) &&
            (identical(other.pureVolumeMl, pureVolumeMl) ||
                const DeepCollectionEquality().equals(
                  other.pureVolumeMl,
                  pureVolumeMl,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(amountCents) ^
      const DeepCollectionEquality().hash(billNo) ^
      const DeepCollectionEquality().hash(businessDate) ^
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(deviceCount) ^
      const DeepCollectionEquality().hash(mineralAmountCents) ^
      const DeepCollectionEquality().hash(mineralVolumeMl) ^
      const DeepCollectionEquality().hash(orderCount) ^
      const DeepCollectionEquality().hash(orders) ^
      const DeepCollectionEquality().hash(partnerCode) ^
      const DeepCollectionEquality().hash(partnerId) ^
      const DeepCollectionEquality().hash(partnerName) ^
      const DeepCollectionEquality().hash(partnerType) ^
      const DeepCollectionEquality().hash(pureAmountCents) ^
      const DeepCollectionEquality().hash(pureVolumeMl) ^
      runtimeType.hashCode;
}

extension $HandlerCommissionBillDetailResponseExtension
    on HandlerCommissionBillDetailResponse {
  HandlerCommissionBillDetailResponse copyWith({
    int? amountCents,
    String? billNo,
    String? businessDate,
    String? createdAt,
    int? deviceCount,
    int? mineralAmountCents,
    int? mineralVolumeMl,
    int? orderCount,
    List<HandlerCommissionBillOrderItem>? orders,
    String? partnerCode,
    int? partnerId,
    String? partnerName,
    String? partnerType,
    int? pureAmountCents,
    int? pureVolumeMl,
  }) {
    return HandlerCommissionBillDetailResponse(
      amountCents: amountCents ?? this.amountCents,
      billNo: billNo ?? this.billNo,
      businessDate: businessDate ?? this.businessDate,
      createdAt: createdAt ?? this.createdAt,
      deviceCount: deviceCount ?? this.deviceCount,
      mineralAmountCents: mineralAmountCents ?? this.mineralAmountCents,
      mineralVolumeMl: mineralVolumeMl ?? this.mineralVolumeMl,
      orderCount: orderCount ?? this.orderCount,
      orders: orders ?? this.orders,
      partnerCode: partnerCode ?? this.partnerCode,
      partnerId: partnerId ?? this.partnerId,
      partnerName: partnerName ?? this.partnerName,
      partnerType: partnerType ?? this.partnerType,
      pureAmountCents: pureAmountCents ?? this.pureAmountCents,
      pureVolumeMl: pureVolumeMl ?? this.pureVolumeMl,
    );
  }

  HandlerCommissionBillDetailResponse copyWithWrapped({
    Wrapped<int?>? amountCents,
    Wrapped<String?>? billNo,
    Wrapped<String?>? businessDate,
    Wrapped<String?>? createdAt,
    Wrapped<int?>? deviceCount,
    Wrapped<int?>? mineralAmountCents,
    Wrapped<int?>? mineralVolumeMl,
    Wrapped<int?>? orderCount,
    Wrapped<List<HandlerCommissionBillOrderItem>?>? orders,
    Wrapped<String?>? partnerCode,
    Wrapped<int?>? partnerId,
    Wrapped<String?>? partnerName,
    Wrapped<String?>? partnerType,
    Wrapped<int?>? pureAmountCents,
    Wrapped<int?>? pureVolumeMl,
  }) {
    return HandlerCommissionBillDetailResponse(
      amountCents: (amountCents != null ? amountCents.value : this.amountCents),
      billNo: (billNo != null ? billNo.value : this.billNo),
      businessDate: (businessDate != null
          ? businessDate.value
          : this.businessDate),
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      deviceCount: (deviceCount != null ? deviceCount.value : this.deviceCount),
      mineralAmountCents: (mineralAmountCents != null
          ? mineralAmountCents.value
          : this.mineralAmountCents),
      mineralVolumeMl: (mineralVolumeMl != null
          ? mineralVolumeMl.value
          : this.mineralVolumeMl),
      orderCount: (orderCount != null ? orderCount.value : this.orderCount),
      orders: (orders != null ? orders.value : this.orders),
      partnerCode: (partnerCode != null ? partnerCode.value : this.partnerCode),
      partnerId: (partnerId != null ? partnerId.value : this.partnerId),
      partnerName: (partnerName != null ? partnerName.value : this.partnerName),
      partnerType: (partnerType != null ? partnerType.value : this.partnerType),
      pureAmountCents: (pureAmountCents != null
          ? pureAmountCents.value
          : this.pureAmountCents),
      pureVolumeMl: (pureVolumeMl != null
          ? pureVolumeMl.value
          : this.pureVolumeMl),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerCommissionBillItem {
  const HandlerCommissionBillItem({
    this.amountCents,
    this.billNo,
    this.businessDate,
    this.createdAt,
    this.deviceCount,
    this.mineralVolumeMl,
    this.orderCount,
    this.partnerCode,
    this.partnerId,
    this.partnerName,
    this.partnerType,
    this.pureVolumeMl,
  });

  factory HandlerCommissionBillItem.fromJson(Map<String, dynamic> json) =>
      _$HandlerCommissionBillItemFromJson(json);

  static const toJsonFactory = _$HandlerCommissionBillItemToJson;
  Map<String, dynamic> toJson() => _$HandlerCommissionBillItemToJson(this);

  @JsonKey(name: 'amount_cents')
  final int? amountCents;
  @JsonKey(name: 'bill_no')
  final String? billNo;
  @JsonKey(name: 'business_date')
  final String? businessDate;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'device_count')
  final int? deviceCount;
  @JsonKey(name: 'mineral_volume_ml')
  final int? mineralVolumeMl;
  @JsonKey(name: 'order_count')
  final int? orderCount;
  @JsonKey(name: 'partner_code')
  final String? partnerCode;
  @JsonKey(name: 'partner_id')
  final int? partnerId;
  @JsonKey(name: 'partner_name')
  final String? partnerName;
  @JsonKey(name: 'partner_type')
  final String? partnerType;
  @JsonKey(name: 'pure_volume_ml')
  final int? pureVolumeMl;
  static const fromJsonFactory = _$HandlerCommissionBillItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerCommissionBillItem &&
            (identical(other.amountCents, amountCents) ||
                const DeepCollectionEquality().equals(
                  other.amountCents,
                  amountCents,
                )) &&
            (identical(other.billNo, billNo) ||
                const DeepCollectionEquality().equals(other.billNo, billNo)) &&
            (identical(other.businessDate, businessDate) ||
                const DeepCollectionEquality().equals(
                  other.businessDate,
                  businessDate,
                )) &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(
                  other.createdAt,
                  createdAt,
                )) &&
            (identical(other.deviceCount, deviceCount) ||
                const DeepCollectionEquality().equals(
                  other.deviceCount,
                  deviceCount,
                )) &&
            (identical(other.mineralVolumeMl, mineralVolumeMl) ||
                const DeepCollectionEquality().equals(
                  other.mineralVolumeMl,
                  mineralVolumeMl,
                )) &&
            (identical(other.orderCount, orderCount) ||
                const DeepCollectionEquality().equals(
                  other.orderCount,
                  orderCount,
                )) &&
            (identical(other.partnerCode, partnerCode) ||
                const DeepCollectionEquality().equals(
                  other.partnerCode,
                  partnerCode,
                )) &&
            (identical(other.partnerId, partnerId) ||
                const DeepCollectionEquality().equals(
                  other.partnerId,
                  partnerId,
                )) &&
            (identical(other.partnerName, partnerName) ||
                const DeepCollectionEquality().equals(
                  other.partnerName,
                  partnerName,
                )) &&
            (identical(other.partnerType, partnerType) ||
                const DeepCollectionEquality().equals(
                  other.partnerType,
                  partnerType,
                )) &&
            (identical(other.pureVolumeMl, pureVolumeMl) ||
                const DeepCollectionEquality().equals(
                  other.pureVolumeMl,
                  pureVolumeMl,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(amountCents) ^
      const DeepCollectionEquality().hash(billNo) ^
      const DeepCollectionEquality().hash(businessDate) ^
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(deviceCount) ^
      const DeepCollectionEquality().hash(mineralVolumeMl) ^
      const DeepCollectionEquality().hash(orderCount) ^
      const DeepCollectionEquality().hash(partnerCode) ^
      const DeepCollectionEquality().hash(partnerId) ^
      const DeepCollectionEquality().hash(partnerName) ^
      const DeepCollectionEquality().hash(partnerType) ^
      const DeepCollectionEquality().hash(pureVolumeMl) ^
      runtimeType.hashCode;
}

extension $HandlerCommissionBillItemExtension on HandlerCommissionBillItem {
  HandlerCommissionBillItem copyWith({
    int? amountCents,
    String? billNo,
    String? businessDate,
    String? createdAt,
    int? deviceCount,
    int? mineralVolumeMl,
    int? orderCount,
    String? partnerCode,
    int? partnerId,
    String? partnerName,
    String? partnerType,
    int? pureVolumeMl,
  }) {
    return HandlerCommissionBillItem(
      amountCents: amountCents ?? this.amountCents,
      billNo: billNo ?? this.billNo,
      businessDate: businessDate ?? this.businessDate,
      createdAt: createdAt ?? this.createdAt,
      deviceCount: deviceCount ?? this.deviceCount,
      mineralVolumeMl: mineralVolumeMl ?? this.mineralVolumeMl,
      orderCount: orderCount ?? this.orderCount,
      partnerCode: partnerCode ?? this.partnerCode,
      partnerId: partnerId ?? this.partnerId,
      partnerName: partnerName ?? this.partnerName,
      partnerType: partnerType ?? this.partnerType,
      pureVolumeMl: pureVolumeMl ?? this.pureVolumeMl,
    );
  }

  HandlerCommissionBillItem copyWithWrapped({
    Wrapped<int?>? amountCents,
    Wrapped<String?>? billNo,
    Wrapped<String?>? businessDate,
    Wrapped<String?>? createdAt,
    Wrapped<int?>? deviceCount,
    Wrapped<int?>? mineralVolumeMl,
    Wrapped<int?>? orderCount,
    Wrapped<String?>? partnerCode,
    Wrapped<int?>? partnerId,
    Wrapped<String?>? partnerName,
    Wrapped<String?>? partnerType,
    Wrapped<int?>? pureVolumeMl,
  }) {
    return HandlerCommissionBillItem(
      amountCents: (amountCents != null ? amountCents.value : this.amountCents),
      billNo: (billNo != null ? billNo.value : this.billNo),
      businessDate: (businessDate != null
          ? businessDate.value
          : this.businessDate),
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      deviceCount: (deviceCount != null ? deviceCount.value : this.deviceCount),
      mineralVolumeMl: (mineralVolumeMl != null
          ? mineralVolumeMl.value
          : this.mineralVolumeMl),
      orderCount: (orderCount != null ? orderCount.value : this.orderCount),
      partnerCode: (partnerCode != null ? partnerCode.value : this.partnerCode),
      partnerId: (partnerId != null ? partnerId.value : this.partnerId),
      partnerName: (partnerName != null ? partnerName.value : this.partnerName),
      partnerType: (partnerType != null ? partnerType.value : this.partnerType),
      pureVolumeMl: (pureVolumeMl != null
          ? pureVolumeMl.value
          : this.pureVolumeMl),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerCommissionBillListResponse {
  const HandlerCommissionBillListResponse({this.items, this.total});

  factory HandlerCommissionBillListResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerCommissionBillListResponseFromJson(json);

  static const toJsonFactory = _$HandlerCommissionBillListResponseToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerCommissionBillListResponseToJson(this);

  @JsonKey(name: 'items', defaultValue: <HandlerCommissionBillItem>[])
  final List<HandlerCommissionBillItem>? items;
  @JsonKey(name: 'total')
  final int? total;
  static const fromJsonFactory = _$HandlerCommissionBillListResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerCommissionBillListResponse &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      runtimeType.hashCode;
}

extension $HandlerCommissionBillListResponseExtension
    on HandlerCommissionBillListResponse {
  HandlerCommissionBillListResponse copyWith({
    List<HandlerCommissionBillItem>? items,
    int? total,
  }) {
    return HandlerCommissionBillListResponse(
      items: items ?? this.items,
      total: total ?? this.total,
    );
  }

  HandlerCommissionBillListResponse copyWithWrapped({
    Wrapped<List<HandlerCommissionBillItem>?>? items,
    Wrapped<int?>? total,
  }) {
    return HandlerCommissionBillListResponse(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerCommissionBillOrderItem {
  const HandlerCommissionBillOrderItem({
    this.amountCents,
    this.businessAt,
    this.deviceName,
    this.deviceSn,
    this.orderNo,
    this.volumeMl,
    this.waterType,
  });

  factory HandlerCommissionBillOrderItem.fromJson(Map<String, dynamic> json) =>
      _$HandlerCommissionBillOrderItemFromJson(json);

  static const toJsonFactory = _$HandlerCommissionBillOrderItemToJson;
  Map<String, dynamic> toJson() => _$HandlerCommissionBillOrderItemToJson(this);

  @JsonKey(name: 'amount_cents')
  final int? amountCents;
  @JsonKey(name: 'business_at')
  final String? businessAt;
  @JsonKey(name: 'device_name')
  final String? deviceName;
  @JsonKey(name: 'device_sn')
  final String? deviceSn;
  @JsonKey(name: 'order_no')
  final String? orderNo;
  @JsonKey(name: 'volume_ml')
  final int? volumeMl;
  @JsonKey(name: 'water_type')
  final String? waterType;
  static const fromJsonFactory = _$HandlerCommissionBillOrderItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerCommissionBillOrderItem &&
            (identical(other.amountCents, amountCents) ||
                const DeepCollectionEquality().equals(
                  other.amountCents,
                  amountCents,
                )) &&
            (identical(other.businessAt, businessAt) ||
                const DeepCollectionEquality().equals(
                  other.businessAt,
                  businessAt,
                )) &&
            (identical(other.deviceName, deviceName) ||
                const DeepCollectionEquality().equals(
                  other.deviceName,
                  deviceName,
                )) &&
            (identical(other.deviceSn, deviceSn) ||
                const DeepCollectionEquality().equals(
                  other.deviceSn,
                  deviceSn,
                )) &&
            (identical(other.orderNo, orderNo) ||
                const DeepCollectionEquality().equals(
                  other.orderNo,
                  orderNo,
                )) &&
            (identical(other.volumeMl, volumeMl) ||
                const DeepCollectionEquality().equals(
                  other.volumeMl,
                  volumeMl,
                )) &&
            (identical(other.waterType, waterType) ||
                const DeepCollectionEquality().equals(
                  other.waterType,
                  waterType,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(amountCents) ^
      const DeepCollectionEquality().hash(businessAt) ^
      const DeepCollectionEquality().hash(deviceName) ^
      const DeepCollectionEquality().hash(deviceSn) ^
      const DeepCollectionEquality().hash(orderNo) ^
      const DeepCollectionEquality().hash(volumeMl) ^
      const DeepCollectionEquality().hash(waterType) ^
      runtimeType.hashCode;
}

extension $HandlerCommissionBillOrderItemExtension
    on HandlerCommissionBillOrderItem {
  HandlerCommissionBillOrderItem copyWith({
    int? amountCents,
    String? businessAt,
    String? deviceName,
    String? deviceSn,
    String? orderNo,
    int? volumeMl,
    String? waterType,
  }) {
    return HandlerCommissionBillOrderItem(
      amountCents: amountCents ?? this.amountCents,
      businessAt: businessAt ?? this.businessAt,
      deviceName: deviceName ?? this.deviceName,
      deviceSn: deviceSn ?? this.deviceSn,
      orderNo: orderNo ?? this.orderNo,
      volumeMl: volumeMl ?? this.volumeMl,
      waterType: waterType ?? this.waterType,
    );
  }

  HandlerCommissionBillOrderItem copyWithWrapped({
    Wrapped<int?>? amountCents,
    Wrapped<String?>? businessAt,
    Wrapped<String?>? deviceName,
    Wrapped<String?>? deviceSn,
    Wrapped<String?>? orderNo,
    Wrapped<int?>? volumeMl,
    Wrapped<String?>? waterType,
  }) {
    return HandlerCommissionBillOrderItem(
      amountCents: (amountCents != null ? amountCents.value : this.amountCents),
      businessAt: (businessAt != null ? businessAt.value : this.businessAt),
      deviceName: (deviceName != null ? deviceName.value : this.deviceName),
      deviceSn: (deviceSn != null ? deviceSn.value : this.deviceSn),
      orderNo: (orderNo != null ? orderNo.value : this.orderNo),
      volumeMl: (volumeMl != null ? volumeMl.value : this.volumeMl),
      waterType: (waterType != null ? waterType.value : this.waterType),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerICCardRechargeOrderListResponse {
  const HandlerICCardRechargeOrderListResponse({
    this.items,
    this.paidTotalCents,
    this.total,
  });

  factory HandlerICCardRechargeOrderListResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerICCardRechargeOrderListResponseFromJson(json);

  static const toJsonFactory = _$HandlerICCardRechargeOrderListResponseToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerICCardRechargeOrderListResponseToJson(this);

  @JsonKey(name: 'items', defaultValue: <HandlerICCardRechargeOrderResponse>[])
  final List<HandlerICCardRechargeOrderResponse>? items;
  @JsonKey(name: 'paid_total_cents')
  final int? paidTotalCents;
  @JsonKey(name: 'total')
  final int? total;
  static const fromJsonFactory =
      _$HandlerICCardRechargeOrderListResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerICCardRechargeOrderListResponse &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.paidTotalCents, paidTotalCents) ||
                const DeepCollectionEquality().equals(
                  other.paidTotalCents,
                  paidTotalCents,
                )) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(paidTotalCents) ^
      const DeepCollectionEquality().hash(total) ^
      runtimeType.hashCode;
}

extension $HandlerICCardRechargeOrderListResponseExtension
    on HandlerICCardRechargeOrderListResponse {
  HandlerICCardRechargeOrderListResponse copyWith({
    List<HandlerICCardRechargeOrderResponse>? items,
    int? paidTotalCents,
    int? total,
  }) {
    return HandlerICCardRechargeOrderListResponse(
      items: items ?? this.items,
      paidTotalCents: paidTotalCents ?? this.paidTotalCents,
      total: total ?? this.total,
    );
  }

  HandlerICCardRechargeOrderListResponse copyWithWrapped({
    Wrapped<List<HandlerICCardRechargeOrderResponse>?>? items,
    Wrapped<int?>? paidTotalCents,
    Wrapped<int?>? total,
  }) {
    return HandlerICCardRechargeOrderListResponse(
      items: (items != null ? items.value : this.items),
      paidTotalCents: (paidTotalCents != null
          ? paidTotalCents.value
          : this.paidTotalCents),
      total: (total != null ? total.value : this.total),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerICCardRechargeOrderResponse {
  const HandlerICCardRechargeOrderResponse({
    this.abnormal,
    this.abnormalReason,
    this.amountCents,
    this.cardNo,
    this.createdAt,
    this.expiresAt,
    this.initiatorType,
    this.orderNo,
    this.paidAt,
    this.paidCents,
    this.partnerCode,
    this.partnerId,
    this.partnerName,
    this.partnerType,
    this.payUrl,
    this.paymentMethod,
    this.paymentSession,
    this.qrCode,
    this.refundCents,
    this.refundStatus,
    this.status,
  });

  factory HandlerICCardRechargeOrderResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerICCardRechargeOrderResponseFromJson(json);

  static const toJsonFactory = _$HandlerICCardRechargeOrderResponseToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerICCardRechargeOrderResponseToJson(this);

  @JsonKey(name: 'abnormal')
  final bool? abnormal;
  @JsonKey(name: 'abnormal_reason')
  final String? abnormalReason;
  @JsonKey(name: 'amount_cents')
  final int? amountCents;
  @JsonKey(name: 'card_no')
  final String? cardNo;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'expires_at')
  final String? expiresAt;
  @JsonKey(
    name: 'initiator_type',
    toJson: handlerICCardRechargeOrderResponseInitiatorTypeNullableToJson,
    fromJson: handlerICCardRechargeOrderResponseInitiatorTypeNullableFromJson,
  )
  final enums.HandlerICCardRechargeOrderResponseInitiatorType? initiatorType;
  @JsonKey(name: 'order_no')
  final String? orderNo;
  @JsonKey(name: 'paid_at')
  final String? paidAt;
  @JsonKey(name: 'paid_cents')
  final int? paidCents;
  @JsonKey(name: 'partner_code')
  final String? partnerCode;
  @JsonKey(name: 'partner_id')
  final int? partnerId;
  @JsonKey(name: 'partner_name')
  final String? partnerName;
  @JsonKey(
    name: 'partner_type',
    toJson: handlerICCardRechargeOrderResponsePartnerTypeNullableToJson,
    fromJson: handlerICCardRechargeOrderResponsePartnerTypeNullableFromJson,
  )
  final enums.HandlerICCardRechargeOrderResponsePartnerType? partnerType;
  @JsonKey(name: 'pay_url')
  final String? payUrl;
  @JsonKey(
    name: 'payment_method',
    toJson: handlerICCardRechargeOrderResponsePaymentMethodNullableToJson,
    fromJson: handlerICCardRechargeOrderResponsePaymentMethodNullableFromJson,
  )
  final enums.HandlerICCardRechargeOrderResponsePaymentMethod? paymentMethod;
  @JsonKey(name: 'payment_session')
  final HandlerRechargePaymentSessionResponse? paymentSession;
  @JsonKey(name: 'qr_code')
  final String? qrCode;
  @JsonKey(name: 'refund_cents')
  final int? refundCents;
  @JsonKey(
    name: 'refund_status',
    toJson: handlerICCardRechargeOrderResponseRefundStatusNullableToJson,
    fromJson: handlerICCardRechargeOrderResponseRefundStatusNullableFromJson,
  )
  final enums.HandlerICCardRechargeOrderResponseRefundStatus? refundStatus;
  @JsonKey(
    name: 'status',
    toJson: handlerICCardRechargeOrderResponseStatusNullableToJson,
    fromJson: handlerICCardRechargeOrderResponseStatusNullableFromJson,
  )
  final enums.HandlerICCardRechargeOrderResponseStatus? status;
  static const fromJsonFactory = _$HandlerICCardRechargeOrderResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerICCardRechargeOrderResponse &&
            (identical(other.abnormal, abnormal) ||
                const DeepCollectionEquality().equals(
                  other.abnormal,
                  abnormal,
                )) &&
            (identical(other.abnormalReason, abnormalReason) ||
                const DeepCollectionEquality().equals(
                  other.abnormalReason,
                  abnormalReason,
                )) &&
            (identical(other.amountCents, amountCents) ||
                const DeepCollectionEquality().equals(
                  other.amountCents,
                  amountCents,
                )) &&
            (identical(other.cardNo, cardNo) ||
                const DeepCollectionEquality().equals(other.cardNo, cardNo)) &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(
                  other.createdAt,
                  createdAt,
                )) &&
            (identical(other.expiresAt, expiresAt) ||
                const DeepCollectionEquality().equals(
                  other.expiresAt,
                  expiresAt,
                )) &&
            (identical(other.initiatorType, initiatorType) ||
                const DeepCollectionEquality().equals(
                  other.initiatorType,
                  initiatorType,
                )) &&
            (identical(other.orderNo, orderNo) ||
                const DeepCollectionEquality().equals(
                  other.orderNo,
                  orderNo,
                )) &&
            (identical(other.paidAt, paidAt) ||
                const DeepCollectionEquality().equals(other.paidAt, paidAt)) &&
            (identical(other.paidCents, paidCents) ||
                const DeepCollectionEquality().equals(
                  other.paidCents,
                  paidCents,
                )) &&
            (identical(other.partnerCode, partnerCode) ||
                const DeepCollectionEquality().equals(
                  other.partnerCode,
                  partnerCode,
                )) &&
            (identical(other.partnerId, partnerId) ||
                const DeepCollectionEquality().equals(
                  other.partnerId,
                  partnerId,
                )) &&
            (identical(other.partnerName, partnerName) ||
                const DeepCollectionEquality().equals(
                  other.partnerName,
                  partnerName,
                )) &&
            (identical(other.partnerType, partnerType) ||
                const DeepCollectionEquality().equals(
                  other.partnerType,
                  partnerType,
                )) &&
            (identical(other.payUrl, payUrl) ||
                const DeepCollectionEquality().equals(other.payUrl, payUrl)) &&
            (identical(other.paymentMethod, paymentMethod) ||
                const DeepCollectionEquality().equals(
                  other.paymentMethod,
                  paymentMethod,
                )) &&
            (identical(other.paymentSession, paymentSession) ||
                const DeepCollectionEquality().equals(
                  other.paymentSession,
                  paymentSession,
                )) &&
            (identical(other.qrCode, qrCode) ||
                const DeepCollectionEquality().equals(other.qrCode, qrCode)) &&
            (identical(other.refundCents, refundCents) ||
                const DeepCollectionEquality().equals(
                  other.refundCents,
                  refundCents,
                )) &&
            (identical(other.refundStatus, refundStatus) ||
                const DeepCollectionEquality().equals(
                  other.refundStatus,
                  refundStatus,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(abnormal) ^
      const DeepCollectionEquality().hash(abnormalReason) ^
      const DeepCollectionEquality().hash(amountCents) ^
      const DeepCollectionEquality().hash(cardNo) ^
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(expiresAt) ^
      const DeepCollectionEquality().hash(initiatorType) ^
      const DeepCollectionEquality().hash(orderNo) ^
      const DeepCollectionEquality().hash(paidAt) ^
      const DeepCollectionEquality().hash(paidCents) ^
      const DeepCollectionEquality().hash(partnerCode) ^
      const DeepCollectionEquality().hash(partnerId) ^
      const DeepCollectionEquality().hash(partnerName) ^
      const DeepCollectionEquality().hash(partnerType) ^
      const DeepCollectionEquality().hash(payUrl) ^
      const DeepCollectionEquality().hash(paymentMethod) ^
      const DeepCollectionEquality().hash(paymentSession) ^
      const DeepCollectionEquality().hash(qrCode) ^
      const DeepCollectionEquality().hash(refundCents) ^
      const DeepCollectionEquality().hash(refundStatus) ^
      const DeepCollectionEquality().hash(status) ^
      runtimeType.hashCode;
}

extension $HandlerICCardRechargeOrderResponseExtension
    on HandlerICCardRechargeOrderResponse {
  HandlerICCardRechargeOrderResponse copyWith({
    bool? abnormal,
    String? abnormalReason,
    int? amountCents,
    String? cardNo,
    String? createdAt,
    String? expiresAt,
    enums.HandlerICCardRechargeOrderResponseInitiatorType? initiatorType,
    String? orderNo,
    String? paidAt,
    int? paidCents,
    String? partnerCode,
    int? partnerId,
    String? partnerName,
    enums.HandlerICCardRechargeOrderResponsePartnerType? partnerType,
    String? payUrl,
    enums.HandlerICCardRechargeOrderResponsePaymentMethod? paymentMethod,
    HandlerRechargePaymentSessionResponse? paymentSession,
    String? qrCode,
    int? refundCents,
    enums.HandlerICCardRechargeOrderResponseRefundStatus? refundStatus,
    enums.HandlerICCardRechargeOrderResponseStatus? status,
  }) {
    return HandlerICCardRechargeOrderResponse(
      abnormal: abnormal ?? this.abnormal,
      abnormalReason: abnormalReason ?? this.abnormalReason,
      amountCents: amountCents ?? this.amountCents,
      cardNo: cardNo ?? this.cardNo,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
      initiatorType: initiatorType ?? this.initiatorType,
      orderNo: orderNo ?? this.orderNo,
      paidAt: paidAt ?? this.paidAt,
      paidCents: paidCents ?? this.paidCents,
      partnerCode: partnerCode ?? this.partnerCode,
      partnerId: partnerId ?? this.partnerId,
      partnerName: partnerName ?? this.partnerName,
      partnerType: partnerType ?? this.partnerType,
      payUrl: payUrl ?? this.payUrl,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentSession: paymentSession ?? this.paymentSession,
      qrCode: qrCode ?? this.qrCode,
      refundCents: refundCents ?? this.refundCents,
      refundStatus: refundStatus ?? this.refundStatus,
      status: status ?? this.status,
    );
  }

  HandlerICCardRechargeOrderResponse copyWithWrapped({
    Wrapped<bool?>? abnormal,
    Wrapped<String?>? abnormalReason,
    Wrapped<int?>? amountCents,
    Wrapped<String?>? cardNo,
    Wrapped<String?>? createdAt,
    Wrapped<String?>? expiresAt,
    Wrapped<enums.HandlerICCardRechargeOrderResponseInitiatorType?>?
    initiatorType,
    Wrapped<String?>? orderNo,
    Wrapped<String?>? paidAt,
    Wrapped<int?>? paidCents,
    Wrapped<String?>? partnerCode,
    Wrapped<int?>? partnerId,
    Wrapped<String?>? partnerName,
    Wrapped<enums.HandlerICCardRechargeOrderResponsePartnerType?>? partnerType,
    Wrapped<String?>? payUrl,
    Wrapped<enums.HandlerICCardRechargeOrderResponsePaymentMethod?>?
    paymentMethod,
    Wrapped<HandlerRechargePaymentSessionResponse?>? paymentSession,
    Wrapped<String?>? qrCode,
    Wrapped<int?>? refundCents,
    Wrapped<enums.HandlerICCardRechargeOrderResponseRefundStatus?>?
    refundStatus,
    Wrapped<enums.HandlerICCardRechargeOrderResponseStatus?>? status,
  }) {
    return HandlerICCardRechargeOrderResponse(
      abnormal: (abnormal != null ? abnormal.value : this.abnormal),
      abnormalReason: (abnormalReason != null
          ? abnormalReason.value
          : this.abnormalReason),
      amountCents: (amountCents != null ? amountCents.value : this.amountCents),
      cardNo: (cardNo != null ? cardNo.value : this.cardNo),
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      expiresAt: (expiresAt != null ? expiresAt.value : this.expiresAt),
      initiatorType: (initiatorType != null
          ? initiatorType.value
          : this.initiatorType),
      orderNo: (orderNo != null ? orderNo.value : this.orderNo),
      paidAt: (paidAt != null ? paidAt.value : this.paidAt),
      paidCents: (paidCents != null ? paidCents.value : this.paidCents),
      partnerCode: (partnerCode != null ? partnerCode.value : this.partnerCode),
      partnerId: (partnerId != null ? partnerId.value : this.partnerId),
      partnerName: (partnerName != null ? partnerName.value : this.partnerName),
      partnerType: (partnerType != null ? partnerType.value : this.partnerType),
      payUrl: (payUrl != null ? payUrl.value : this.payUrl),
      paymentMethod: (paymentMethod != null
          ? paymentMethod.value
          : this.paymentMethod),
      paymentSession: (paymentSession != null
          ? paymentSession.value
          : this.paymentSession),
      qrCode: (qrCode != null ? qrCode.value : this.qrCode),
      refundCents: (refundCents != null ? refundCents.value : this.refundCents),
      refundStatus: (refundStatus != null
          ? refundStatus.value
          : this.refundStatus),
      status: (status != null ? status.value : this.status),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerBankItem {
  const HandlerPartnerBankItem({this.code, this.name});

  factory HandlerPartnerBankItem.fromJson(Map<String, dynamic> json) =>
      _$HandlerPartnerBankItemFromJson(json);

  static const toJsonFactory = _$HandlerPartnerBankItemToJson;
  Map<String, dynamic> toJson() => _$HandlerPartnerBankItemToJson(this);

  @JsonKey(name: 'code')
  final String? code;
  @JsonKey(name: 'name')
  final String? name;
  static const fromJsonFactory = _$HandlerPartnerBankItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerBankItem &&
            (identical(other.code, code) ||
                const DeepCollectionEquality().equals(other.code, code)) &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(code) ^
      const DeepCollectionEquality().hash(name) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerBankItemExtension on HandlerPartnerBankItem {
  HandlerPartnerBankItem copyWith({String? code, String? name}) {
    return HandlerPartnerBankItem(
      code: code ?? this.code,
      name: name ?? this.name,
    );
  }

  HandlerPartnerBankItem copyWithWrapped({
    Wrapped<String?>? code,
    Wrapped<String?>? name,
  }) {
    return HandlerPartnerBankItem(
      code: (code != null ? code.value : this.code),
      name: (name != null ? name.value : this.name),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerChangePasswordRequest {
  const HandlerPartnerChangePasswordRequest({
    required this.newPassword,
    required this.oldPassword,
  });

  factory HandlerPartnerChangePasswordRequest.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerPartnerChangePasswordRequestFromJson(json);

  static const toJsonFactory = _$HandlerPartnerChangePasswordRequestToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerPartnerChangePasswordRequestToJson(this);

  @JsonKey(name: 'new_password')
  final String newPassword;
  @JsonKey(name: 'old_password')
  final String oldPassword;
  static const fromJsonFactory = _$HandlerPartnerChangePasswordRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerChangePasswordRequest &&
            (identical(other.newPassword, newPassword) ||
                const DeepCollectionEquality().equals(
                  other.newPassword,
                  newPassword,
                )) &&
            (identical(other.oldPassword, oldPassword) ||
                const DeepCollectionEquality().equals(
                  other.oldPassword,
                  oldPassword,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(newPassword) ^
      const DeepCollectionEquality().hash(oldPassword) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerChangePasswordRequestExtension
    on HandlerPartnerChangePasswordRequest {
  HandlerPartnerChangePasswordRequest copyWith({
    String? newPassword,
    String? oldPassword,
  }) {
    return HandlerPartnerChangePasswordRequest(
      newPassword: newPassword ?? this.newPassword,
      oldPassword: oldPassword ?? this.oldPassword,
    );
  }

  HandlerPartnerChangePasswordRequest copyWithWrapped({
    Wrapped<String>? newPassword,
    Wrapped<String>? oldPassword,
  }) {
    return HandlerPartnerChangePasswordRequest(
      newPassword: (newPassword != null ? newPassword.value : this.newPassword),
      oldPassword: (oldPassword != null ? oldPassword.value : this.oldPassword),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerDeviceDetailResponse {
  const HandlerPartnerDeviceDetailResponse({
    this.address,
    this.id,
    this.model,
    this.name,
    this.networkStatus,
    this.ownership,
    this.recentOrders,
    this.region,
    this.runStatus,
    this.sn,
    this.tdsMineral,
    this.tdsPure,
    this.tdsRaw,
    this.tdsTank,
    this.tenureStart,
    this.tenureVolumeMl,
    this.todayVolumeMl,
    this.waterLevel,
    this.waterLevelMl,
    this.workOrders,
  });

  factory HandlerPartnerDeviceDetailResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerPartnerDeviceDetailResponseFromJson(json);

  static const toJsonFactory = _$HandlerPartnerDeviceDetailResponseToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerPartnerDeviceDetailResponseToJson(this);

  @JsonKey(name: 'address')
  final String? address;
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'model')
  final String? model;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'network_status')
  final String? networkStatus;
  @JsonKey(name: 'ownership')
  final String? ownership;
  @JsonKey(
    name: 'recent_orders',
    defaultValue: <HandlerPartnerWaterOrderBrief>[],
  )
  final List<HandlerPartnerWaterOrderBrief>? recentOrders;
  @JsonKey(name: 'region')
  final String? region;
  @JsonKey(name: 'run_status')
  final String? runStatus;
  @JsonKey(name: 'sn')
  final String? sn;
  @JsonKey(name: 'tds_mineral')
  final int? tdsMineral;
  @JsonKey(name: 'tds_pure')
  final int? tdsPure;
  @JsonKey(name: 'tds_raw')
  final int? tdsRaw;
  @JsonKey(name: 'tds_tank')
  final int? tdsTank;
  @JsonKey(name: 'tenure_start')
  final String? tenureStart;
  @JsonKey(name: 'tenure_volume_ml')
  final int? tenureVolumeMl;
  @JsonKey(name: 'today_volume_ml')
  final int? todayVolumeMl;
  @JsonKey(
    name: 'water_level',
    toJson: handlerPartnerDeviceDetailResponseWaterLevelNullableToJson,
    fromJson: handlerPartnerDeviceDetailResponseWaterLevelNullableFromJson,
  )
  final enums.HandlerPartnerDeviceDetailResponseWaterLevel? waterLevel;
  @JsonKey(name: 'water_level_ml')
  final int? waterLevelMl;
  @JsonKey(name: 'work_orders', defaultValue: <HandlerPartnerWorkOrderBrief>[])
  final List<HandlerPartnerWorkOrderBrief>? workOrders;
  static const fromJsonFactory = _$HandlerPartnerDeviceDetailResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerDeviceDetailResponse &&
            (identical(other.address, address) ||
                const DeepCollectionEquality().equals(
                  other.address,
                  address,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.model, model) ||
                const DeepCollectionEquality().equals(other.model, model)) &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.networkStatus, networkStatus) ||
                const DeepCollectionEquality().equals(
                  other.networkStatus,
                  networkStatus,
                )) &&
            (identical(other.ownership, ownership) ||
                const DeepCollectionEquality().equals(
                  other.ownership,
                  ownership,
                )) &&
            (identical(other.recentOrders, recentOrders) ||
                const DeepCollectionEquality().equals(
                  other.recentOrders,
                  recentOrders,
                )) &&
            (identical(other.region, region) ||
                const DeepCollectionEquality().equals(other.region, region)) &&
            (identical(other.runStatus, runStatus) ||
                const DeepCollectionEquality().equals(
                  other.runStatus,
                  runStatus,
                )) &&
            (identical(other.sn, sn) ||
                const DeepCollectionEquality().equals(other.sn, sn)) &&
            (identical(other.tdsMineral, tdsMineral) ||
                const DeepCollectionEquality().equals(
                  other.tdsMineral,
                  tdsMineral,
                )) &&
            (identical(other.tdsPure, tdsPure) ||
                const DeepCollectionEquality().equals(
                  other.tdsPure,
                  tdsPure,
                )) &&
            (identical(other.tdsRaw, tdsRaw) ||
                const DeepCollectionEquality().equals(other.tdsRaw, tdsRaw)) &&
            (identical(other.tdsTank, tdsTank) ||
                const DeepCollectionEquality().equals(
                  other.tdsTank,
                  tdsTank,
                )) &&
            (identical(other.tenureStart, tenureStart) ||
                const DeepCollectionEquality().equals(
                  other.tenureStart,
                  tenureStart,
                )) &&
            (identical(other.tenureVolumeMl, tenureVolumeMl) ||
                const DeepCollectionEquality().equals(
                  other.tenureVolumeMl,
                  tenureVolumeMl,
                )) &&
            (identical(other.todayVolumeMl, todayVolumeMl) ||
                const DeepCollectionEquality().equals(
                  other.todayVolumeMl,
                  todayVolumeMl,
                )) &&
            (identical(other.waterLevel, waterLevel) ||
                const DeepCollectionEquality().equals(
                  other.waterLevel,
                  waterLevel,
                )) &&
            (identical(other.waterLevelMl, waterLevelMl) ||
                const DeepCollectionEquality().equals(
                  other.waterLevelMl,
                  waterLevelMl,
                )) &&
            (identical(other.workOrders, workOrders) ||
                const DeepCollectionEquality().equals(
                  other.workOrders,
                  workOrders,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(address) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(model) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(networkStatus) ^
      const DeepCollectionEquality().hash(ownership) ^
      const DeepCollectionEquality().hash(recentOrders) ^
      const DeepCollectionEquality().hash(region) ^
      const DeepCollectionEquality().hash(runStatus) ^
      const DeepCollectionEquality().hash(sn) ^
      const DeepCollectionEquality().hash(tdsMineral) ^
      const DeepCollectionEquality().hash(tdsPure) ^
      const DeepCollectionEquality().hash(tdsRaw) ^
      const DeepCollectionEquality().hash(tdsTank) ^
      const DeepCollectionEquality().hash(tenureStart) ^
      const DeepCollectionEquality().hash(tenureVolumeMl) ^
      const DeepCollectionEquality().hash(todayVolumeMl) ^
      const DeepCollectionEquality().hash(waterLevel) ^
      const DeepCollectionEquality().hash(waterLevelMl) ^
      const DeepCollectionEquality().hash(workOrders) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerDeviceDetailResponseExtension
    on HandlerPartnerDeviceDetailResponse {
  HandlerPartnerDeviceDetailResponse copyWith({
    String? address,
    int? id,
    String? model,
    String? name,
    String? networkStatus,
    String? ownership,
    List<HandlerPartnerWaterOrderBrief>? recentOrders,
    String? region,
    String? runStatus,
    String? sn,
    int? tdsMineral,
    int? tdsPure,
    int? tdsRaw,
    int? tdsTank,
    String? tenureStart,
    int? tenureVolumeMl,
    int? todayVolumeMl,
    enums.HandlerPartnerDeviceDetailResponseWaterLevel? waterLevel,
    int? waterLevelMl,
    List<HandlerPartnerWorkOrderBrief>? workOrders,
  }) {
    return HandlerPartnerDeviceDetailResponse(
      address: address ?? this.address,
      id: id ?? this.id,
      model: model ?? this.model,
      name: name ?? this.name,
      networkStatus: networkStatus ?? this.networkStatus,
      ownership: ownership ?? this.ownership,
      recentOrders: recentOrders ?? this.recentOrders,
      region: region ?? this.region,
      runStatus: runStatus ?? this.runStatus,
      sn: sn ?? this.sn,
      tdsMineral: tdsMineral ?? this.tdsMineral,
      tdsPure: tdsPure ?? this.tdsPure,
      tdsRaw: tdsRaw ?? this.tdsRaw,
      tdsTank: tdsTank ?? this.tdsTank,
      tenureStart: tenureStart ?? this.tenureStart,
      tenureVolumeMl: tenureVolumeMl ?? this.tenureVolumeMl,
      todayVolumeMl: todayVolumeMl ?? this.todayVolumeMl,
      waterLevel: waterLevel ?? this.waterLevel,
      waterLevelMl: waterLevelMl ?? this.waterLevelMl,
      workOrders: workOrders ?? this.workOrders,
    );
  }

  HandlerPartnerDeviceDetailResponse copyWithWrapped({
    Wrapped<String?>? address,
    Wrapped<int?>? id,
    Wrapped<String?>? model,
    Wrapped<String?>? name,
    Wrapped<String?>? networkStatus,
    Wrapped<String?>? ownership,
    Wrapped<List<HandlerPartnerWaterOrderBrief>?>? recentOrders,
    Wrapped<String?>? region,
    Wrapped<String?>? runStatus,
    Wrapped<String?>? sn,
    Wrapped<int?>? tdsMineral,
    Wrapped<int?>? tdsPure,
    Wrapped<int?>? tdsRaw,
    Wrapped<int?>? tdsTank,
    Wrapped<String?>? tenureStart,
    Wrapped<int?>? tenureVolumeMl,
    Wrapped<int?>? todayVolumeMl,
    Wrapped<enums.HandlerPartnerDeviceDetailResponseWaterLevel?>? waterLevel,
    Wrapped<int?>? waterLevelMl,
    Wrapped<List<HandlerPartnerWorkOrderBrief>?>? workOrders,
  }) {
    return HandlerPartnerDeviceDetailResponse(
      address: (address != null ? address.value : this.address),
      id: (id != null ? id.value : this.id),
      model: (model != null ? model.value : this.model),
      name: (name != null ? name.value : this.name),
      networkStatus: (networkStatus != null
          ? networkStatus.value
          : this.networkStatus),
      ownership: (ownership != null ? ownership.value : this.ownership),
      recentOrders: (recentOrders != null
          ? recentOrders.value
          : this.recentOrders),
      region: (region != null ? region.value : this.region),
      runStatus: (runStatus != null ? runStatus.value : this.runStatus),
      sn: (sn != null ? sn.value : this.sn),
      tdsMineral: (tdsMineral != null ? tdsMineral.value : this.tdsMineral),
      tdsPure: (tdsPure != null ? tdsPure.value : this.tdsPure),
      tdsRaw: (tdsRaw != null ? tdsRaw.value : this.tdsRaw),
      tdsTank: (tdsTank != null ? tdsTank.value : this.tdsTank),
      tenureStart: (tenureStart != null ? tenureStart.value : this.tenureStart),
      tenureVolumeMl: (tenureVolumeMl != null
          ? tenureVolumeMl.value
          : this.tenureVolumeMl),
      todayVolumeMl: (todayVolumeMl != null
          ? todayVolumeMl.value
          : this.todayVolumeMl),
      waterLevel: (waterLevel != null ? waterLevel.value : this.waterLevel),
      waterLevelMl: (waterLevelMl != null
          ? waterLevelMl.value
          : this.waterLevelMl),
      workOrders: (workOrders != null ? workOrders.value : this.workOrders),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerDeviceItem {
  const HandlerPartnerDeviceItem({
    this.address,
    this.id,
    this.model,
    this.name,
    this.networkStatus,
    this.ownership,
    this.region,
    this.runStatus,
    this.sn,
    this.tenureStart,
    this.tenureVolumeMl,
    this.todayVolumeMl,
  });

  factory HandlerPartnerDeviceItem.fromJson(Map<String, dynamic> json) =>
      _$HandlerPartnerDeviceItemFromJson(json);

  static const toJsonFactory = _$HandlerPartnerDeviceItemToJson;
  Map<String, dynamic> toJson() => _$HandlerPartnerDeviceItemToJson(this);

  @JsonKey(name: 'address')
  final String? address;
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'model')
  final String? model;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'network_status')
  final String? networkStatus;
  @JsonKey(name: 'ownership')
  final String? ownership;
  @JsonKey(name: 'region')
  final String? region;
  @JsonKey(name: 'run_status')
  final String? runStatus;
  @JsonKey(name: 'sn')
  final String? sn;
  @JsonKey(name: 'tenure_start')
  final String? tenureStart;
  @JsonKey(name: 'tenure_volume_ml')
  final int? tenureVolumeMl;
  @JsonKey(name: 'today_volume_ml')
  final int? todayVolumeMl;
  static const fromJsonFactory = _$HandlerPartnerDeviceItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerDeviceItem &&
            (identical(other.address, address) ||
                const DeepCollectionEquality().equals(
                  other.address,
                  address,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.model, model) ||
                const DeepCollectionEquality().equals(other.model, model)) &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.networkStatus, networkStatus) ||
                const DeepCollectionEquality().equals(
                  other.networkStatus,
                  networkStatus,
                )) &&
            (identical(other.ownership, ownership) ||
                const DeepCollectionEquality().equals(
                  other.ownership,
                  ownership,
                )) &&
            (identical(other.region, region) ||
                const DeepCollectionEquality().equals(other.region, region)) &&
            (identical(other.runStatus, runStatus) ||
                const DeepCollectionEquality().equals(
                  other.runStatus,
                  runStatus,
                )) &&
            (identical(other.sn, sn) ||
                const DeepCollectionEquality().equals(other.sn, sn)) &&
            (identical(other.tenureStart, tenureStart) ||
                const DeepCollectionEquality().equals(
                  other.tenureStart,
                  tenureStart,
                )) &&
            (identical(other.tenureVolumeMl, tenureVolumeMl) ||
                const DeepCollectionEquality().equals(
                  other.tenureVolumeMl,
                  tenureVolumeMl,
                )) &&
            (identical(other.todayVolumeMl, todayVolumeMl) ||
                const DeepCollectionEquality().equals(
                  other.todayVolumeMl,
                  todayVolumeMl,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(address) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(model) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(networkStatus) ^
      const DeepCollectionEquality().hash(ownership) ^
      const DeepCollectionEquality().hash(region) ^
      const DeepCollectionEquality().hash(runStatus) ^
      const DeepCollectionEquality().hash(sn) ^
      const DeepCollectionEquality().hash(tenureStart) ^
      const DeepCollectionEquality().hash(tenureVolumeMl) ^
      const DeepCollectionEquality().hash(todayVolumeMl) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerDeviceItemExtension on HandlerPartnerDeviceItem {
  HandlerPartnerDeviceItem copyWith({
    String? address,
    int? id,
    String? model,
    String? name,
    String? networkStatus,
    String? ownership,
    String? region,
    String? runStatus,
    String? sn,
    String? tenureStart,
    int? tenureVolumeMl,
    int? todayVolumeMl,
  }) {
    return HandlerPartnerDeviceItem(
      address: address ?? this.address,
      id: id ?? this.id,
      model: model ?? this.model,
      name: name ?? this.name,
      networkStatus: networkStatus ?? this.networkStatus,
      ownership: ownership ?? this.ownership,
      region: region ?? this.region,
      runStatus: runStatus ?? this.runStatus,
      sn: sn ?? this.sn,
      tenureStart: tenureStart ?? this.tenureStart,
      tenureVolumeMl: tenureVolumeMl ?? this.tenureVolumeMl,
      todayVolumeMl: todayVolumeMl ?? this.todayVolumeMl,
    );
  }

  HandlerPartnerDeviceItem copyWithWrapped({
    Wrapped<String?>? address,
    Wrapped<int?>? id,
    Wrapped<String?>? model,
    Wrapped<String?>? name,
    Wrapped<String?>? networkStatus,
    Wrapped<String?>? ownership,
    Wrapped<String?>? region,
    Wrapped<String?>? runStatus,
    Wrapped<String?>? sn,
    Wrapped<String?>? tenureStart,
    Wrapped<int?>? tenureVolumeMl,
    Wrapped<int?>? todayVolumeMl,
  }) {
    return HandlerPartnerDeviceItem(
      address: (address != null ? address.value : this.address),
      id: (id != null ? id.value : this.id),
      model: (model != null ? model.value : this.model),
      name: (name != null ? name.value : this.name),
      networkStatus: (networkStatus != null
          ? networkStatus.value
          : this.networkStatus),
      ownership: (ownership != null ? ownership.value : this.ownership),
      region: (region != null ? region.value : this.region),
      runStatus: (runStatus != null ? runStatus.value : this.runStatus),
      sn: (sn != null ? sn.value : this.sn),
      tenureStart: (tenureStart != null ? tenureStart.value : this.tenureStart),
      tenureVolumeMl: (tenureVolumeMl != null
          ? tenureVolumeMl.value
          : this.tenureVolumeMl),
      todayVolumeMl: (todayVolumeMl != null
          ? todayVolumeMl.value
          : this.todayVolumeMl),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerDeviceListResponse {
  const HandlerPartnerDeviceListResponse({this.items, this.total});

  factory HandlerPartnerDeviceListResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerPartnerDeviceListResponseFromJson(json);

  static const toJsonFactory = _$HandlerPartnerDeviceListResponseToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerPartnerDeviceListResponseToJson(this);

  @JsonKey(name: 'items', defaultValue: <HandlerPartnerDeviceItem>[])
  final List<HandlerPartnerDeviceItem>? items;
  @JsonKey(name: 'total')
  final int? total;
  static const fromJsonFactory = _$HandlerPartnerDeviceListResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerDeviceListResponse &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerDeviceListResponseExtension
    on HandlerPartnerDeviceListResponse {
  HandlerPartnerDeviceListResponse copyWith({
    List<HandlerPartnerDeviceItem>? items,
    int? total,
  }) {
    return HandlerPartnerDeviceListResponse(
      items: items ?? this.items,
      total: total ?? this.total,
    );
  }

  HandlerPartnerDeviceListResponse copyWithWrapped({
    Wrapped<List<HandlerPartnerDeviceItem>?>? items,
    Wrapped<int?>? total,
  }) {
    return HandlerPartnerDeviceListResponse(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerFinanceSummaryResponse {
  const HandlerPartnerFinanceSummaryResponse({
    this.appliableCents,
    this.minWithdrawCents,
    this.payoutReadiness,
    this.settledCents,
    this.settlingCents,
    this.unsettledCents,
    this.withdrawalEligibility,
  });

  factory HandlerPartnerFinanceSummaryResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerPartnerFinanceSummaryResponseFromJson(json);

  static const toJsonFactory = _$HandlerPartnerFinanceSummaryResponseToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerPartnerFinanceSummaryResponseToJson(this);

  @JsonKey(name: 'appliable_cents')
  final int? appliableCents;
  @JsonKey(name: 'min_withdraw_cents')
  final int? minWithdrawCents;
  @JsonKey(name: 'payout_readiness')
  final HandlerPartnerPayoutReadinessDTO? payoutReadiness;
  @JsonKey(name: 'settled_cents')
  final int? settledCents;
  @JsonKey(name: 'settling_cents')
  final int? settlingCents;
  @JsonKey(name: 'unsettled_cents')
  final int? unsettledCents;
  @JsonKey(name: 'withdrawal_eligibility')
  final HandlerPartnerWithdrawalEligibilityDTO? withdrawalEligibility;
  static const fromJsonFactory = _$HandlerPartnerFinanceSummaryResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerFinanceSummaryResponse &&
            (identical(other.appliableCents, appliableCents) ||
                const DeepCollectionEquality().equals(
                  other.appliableCents,
                  appliableCents,
                )) &&
            (identical(other.minWithdrawCents, minWithdrawCents) ||
                const DeepCollectionEquality().equals(
                  other.minWithdrawCents,
                  minWithdrawCents,
                )) &&
            (identical(other.payoutReadiness, payoutReadiness) ||
                const DeepCollectionEquality().equals(
                  other.payoutReadiness,
                  payoutReadiness,
                )) &&
            (identical(other.settledCents, settledCents) ||
                const DeepCollectionEquality().equals(
                  other.settledCents,
                  settledCents,
                )) &&
            (identical(other.settlingCents, settlingCents) ||
                const DeepCollectionEquality().equals(
                  other.settlingCents,
                  settlingCents,
                )) &&
            (identical(other.unsettledCents, unsettledCents) ||
                const DeepCollectionEquality().equals(
                  other.unsettledCents,
                  unsettledCents,
                )) &&
            (identical(other.withdrawalEligibility, withdrawalEligibility) ||
                const DeepCollectionEquality().equals(
                  other.withdrawalEligibility,
                  withdrawalEligibility,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(appliableCents) ^
      const DeepCollectionEquality().hash(minWithdrawCents) ^
      const DeepCollectionEquality().hash(payoutReadiness) ^
      const DeepCollectionEquality().hash(settledCents) ^
      const DeepCollectionEquality().hash(settlingCents) ^
      const DeepCollectionEquality().hash(unsettledCents) ^
      const DeepCollectionEquality().hash(withdrawalEligibility) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerFinanceSummaryResponseExtension
    on HandlerPartnerFinanceSummaryResponse {
  HandlerPartnerFinanceSummaryResponse copyWith({
    int? appliableCents,
    int? minWithdrawCents,
    HandlerPartnerPayoutReadinessDTO? payoutReadiness,
    int? settledCents,
    int? settlingCents,
    int? unsettledCents,
    HandlerPartnerWithdrawalEligibilityDTO? withdrawalEligibility,
  }) {
    return HandlerPartnerFinanceSummaryResponse(
      appliableCents: appliableCents ?? this.appliableCents,
      minWithdrawCents: minWithdrawCents ?? this.minWithdrawCents,
      payoutReadiness: payoutReadiness ?? this.payoutReadiness,
      settledCents: settledCents ?? this.settledCents,
      settlingCents: settlingCents ?? this.settlingCents,
      unsettledCents: unsettledCents ?? this.unsettledCents,
      withdrawalEligibility:
          withdrawalEligibility ?? this.withdrawalEligibility,
    );
  }

  HandlerPartnerFinanceSummaryResponse copyWithWrapped({
    Wrapped<int?>? appliableCents,
    Wrapped<int?>? minWithdrawCents,
    Wrapped<HandlerPartnerPayoutReadinessDTO?>? payoutReadiness,
    Wrapped<int?>? settledCents,
    Wrapped<int?>? settlingCents,
    Wrapped<int?>? unsettledCents,
    Wrapped<HandlerPartnerWithdrawalEligibilityDTO?>? withdrawalEligibility,
  }) {
    return HandlerPartnerFinanceSummaryResponse(
      appliableCents: (appliableCents != null
          ? appliableCents.value
          : this.appliableCents),
      minWithdrawCents: (minWithdrawCents != null
          ? minWithdrawCents.value
          : this.minWithdrawCents),
      payoutReadiness: (payoutReadiness != null
          ? payoutReadiness.value
          : this.payoutReadiness),
      settledCents: (settledCents != null
          ? settledCents.value
          : this.settledCents),
      settlingCents: (settlingCents != null
          ? settlingCents.value
          : this.settlingCents),
      unsettledCents: (unsettledCents != null
          ? unsettledCents.value
          : this.unsettledCents),
      withdrawalEligibility: (withdrawalEligibility != null
          ? withdrawalEligibility.value
          : this.withdrawalEligibility),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerHomeResponse {
  const HandlerPartnerHomeResponse({
    this.appliableCents,
    this.code,
    this.deviceCount,
    this.maintenanceCount,
    this.minWithdrawCents,
    this.monthOrderCount,
    this.name,
    this.partnerId,
    this.partnerType,
    this.payoutReadiness,
    this.phone,
    this.settledCents,
    this.settlingCents,
    this.todayIncomeCents,
    this.todayWaterMl,
    this.unsettledCents,
    this.withdrawalEligibility,
    this.workOrderTodo,
  });

  factory HandlerPartnerHomeResponse.fromJson(Map<String, dynamic> json) =>
      _$HandlerPartnerHomeResponseFromJson(json);

  static const toJsonFactory = _$HandlerPartnerHomeResponseToJson;
  Map<String, dynamic> toJson() => _$HandlerPartnerHomeResponseToJson(this);

  @JsonKey(name: 'appliable_cents')
  final int? appliableCents;
  @JsonKey(name: 'code')
  final String? code;
  @JsonKey(name: 'device_count')
  final int? deviceCount;
  @JsonKey(name: 'maintenance_count')
  final int? maintenanceCount;
  @JsonKey(name: 'min_withdraw_cents')
  final int? minWithdrawCents;
  @JsonKey(name: 'month_order_count')
  final int? monthOrderCount;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'partner_id')
  final int? partnerId;
  @JsonKey(name: 'partner_type')
  final String? partnerType;
  @JsonKey(name: 'payout_readiness')
  final HandlerPartnerPayoutReadinessDTO? payoutReadiness;
  @JsonKey(name: 'phone')
  final String? phone;
  @JsonKey(name: 'settled_cents')
  final int? settledCents;
  @JsonKey(name: 'settling_cents')
  final int? settlingCents;
  @JsonKey(name: 'today_income_cents')
  final int? todayIncomeCents;
  @JsonKey(name: 'today_water_ml')
  final int? todayWaterMl;
  @JsonKey(name: 'unsettled_cents')
  final int? unsettledCents;
  @JsonKey(name: 'withdrawal_eligibility')
  final HandlerPartnerWithdrawalEligibilityDTO? withdrawalEligibility;
  @JsonKey(name: 'work_order_todo')
  final int? workOrderTodo;
  static const fromJsonFactory = _$HandlerPartnerHomeResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerHomeResponse &&
            (identical(other.appliableCents, appliableCents) ||
                const DeepCollectionEquality().equals(
                  other.appliableCents,
                  appliableCents,
                )) &&
            (identical(other.code, code) ||
                const DeepCollectionEquality().equals(other.code, code)) &&
            (identical(other.deviceCount, deviceCount) ||
                const DeepCollectionEquality().equals(
                  other.deviceCount,
                  deviceCount,
                )) &&
            (identical(other.maintenanceCount, maintenanceCount) ||
                const DeepCollectionEquality().equals(
                  other.maintenanceCount,
                  maintenanceCount,
                )) &&
            (identical(other.minWithdrawCents, minWithdrawCents) ||
                const DeepCollectionEquality().equals(
                  other.minWithdrawCents,
                  minWithdrawCents,
                )) &&
            (identical(other.monthOrderCount, monthOrderCount) ||
                const DeepCollectionEquality().equals(
                  other.monthOrderCount,
                  monthOrderCount,
                )) &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.partnerId, partnerId) ||
                const DeepCollectionEquality().equals(
                  other.partnerId,
                  partnerId,
                )) &&
            (identical(other.partnerType, partnerType) ||
                const DeepCollectionEquality().equals(
                  other.partnerType,
                  partnerType,
                )) &&
            (identical(other.payoutReadiness, payoutReadiness) ||
                const DeepCollectionEquality().equals(
                  other.payoutReadiness,
                  payoutReadiness,
                )) &&
            (identical(other.phone, phone) ||
                const DeepCollectionEquality().equals(other.phone, phone)) &&
            (identical(other.settledCents, settledCents) ||
                const DeepCollectionEquality().equals(
                  other.settledCents,
                  settledCents,
                )) &&
            (identical(other.settlingCents, settlingCents) ||
                const DeepCollectionEquality().equals(
                  other.settlingCents,
                  settlingCents,
                )) &&
            (identical(other.todayIncomeCents, todayIncomeCents) ||
                const DeepCollectionEquality().equals(
                  other.todayIncomeCents,
                  todayIncomeCents,
                )) &&
            (identical(other.todayWaterMl, todayWaterMl) ||
                const DeepCollectionEquality().equals(
                  other.todayWaterMl,
                  todayWaterMl,
                )) &&
            (identical(other.unsettledCents, unsettledCents) ||
                const DeepCollectionEquality().equals(
                  other.unsettledCents,
                  unsettledCents,
                )) &&
            (identical(other.withdrawalEligibility, withdrawalEligibility) ||
                const DeepCollectionEquality().equals(
                  other.withdrawalEligibility,
                  withdrawalEligibility,
                )) &&
            (identical(other.workOrderTodo, workOrderTodo) ||
                const DeepCollectionEquality().equals(
                  other.workOrderTodo,
                  workOrderTodo,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(appliableCents) ^
      const DeepCollectionEquality().hash(code) ^
      const DeepCollectionEquality().hash(deviceCount) ^
      const DeepCollectionEquality().hash(maintenanceCount) ^
      const DeepCollectionEquality().hash(minWithdrawCents) ^
      const DeepCollectionEquality().hash(monthOrderCount) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(partnerId) ^
      const DeepCollectionEquality().hash(partnerType) ^
      const DeepCollectionEquality().hash(payoutReadiness) ^
      const DeepCollectionEquality().hash(phone) ^
      const DeepCollectionEquality().hash(settledCents) ^
      const DeepCollectionEquality().hash(settlingCents) ^
      const DeepCollectionEquality().hash(todayIncomeCents) ^
      const DeepCollectionEquality().hash(todayWaterMl) ^
      const DeepCollectionEquality().hash(unsettledCents) ^
      const DeepCollectionEquality().hash(withdrawalEligibility) ^
      const DeepCollectionEquality().hash(workOrderTodo) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerHomeResponseExtension on HandlerPartnerHomeResponse {
  HandlerPartnerHomeResponse copyWith({
    int? appliableCents,
    String? code,
    int? deviceCount,
    int? maintenanceCount,
    int? minWithdrawCents,
    int? monthOrderCount,
    String? name,
    int? partnerId,
    String? partnerType,
    HandlerPartnerPayoutReadinessDTO? payoutReadiness,
    String? phone,
    int? settledCents,
    int? settlingCents,
    int? todayIncomeCents,
    int? todayWaterMl,
    int? unsettledCents,
    HandlerPartnerWithdrawalEligibilityDTO? withdrawalEligibility,
    int? workOrderTodo,
  }) {
    return HandlerPartnerHomeResponse(
      appliableCents: appliableCents ?? this.appliableCents,
      code: code ?? this.code,
      deviceCount: deviceCount ?? this.deviceCount,
      maintenanceCount: maintenanceCount ?? this.maintenanceCount,
      minWithdrawCents: minWithdrawCents ?? this.minWithdrawCents,
      monthOrderCount: monthOrderCount ?? this.monthOrderCount,
      name: name ?? this.name,
      partnerId: partnerId ?? this.partnerId,
      partnerType: partnerType ?? this.partnerType,
      payoutReadiness: payoutReadiness ?? this.payoutReadiness,
      phone: phone ?? this.phone,
      settledCents: settledCents ?? this.settledCents,
      settlingCents: settlingCents ?? this.settlingCents,
      todayIncomeCents: todayIncomeCents ?? this.todayIncomeCents,
      todayWaterMl: todayWaterMl ?? this.todayWaterMl,
      unsettledCents: unsettledCents ?? this.unsettledCents,
      withdrawalEligibility:
          withdrawalEligibility ?? this.withdrawalEligibility,
      workOrderTodo: workOrderTodo ?? this.workOrderTodo,
    );
  }

  HandlerPartnerHomeResponse copyWithWrapped({
    Wrapped<int?>? appliableCents,
    Wrapped<String?>? code,
    Wrapped<int?>? deviceCount,
    Wrapped<int?>? maintenanceCount,
    Wrapped<int?>? minWithdrawCents,
    Wrapped<int?>? monthOrderCount,
    Wrapped<String?>? name,
    Wrapped<int?>? partnerId,
    Wrapped<String?>? partnerType,
    Wrapped<HandlerPartnerPayoutReadinessDTO?>? payoutReadiness,
    Wrapped<String?>? phone,
    Wrapped<int?>? settledCents,
    Wrapped<int?>? settlingCents,
    Wrapped<int?>? todayIncomeCents,
    Wrapped<int?>? todayWaterMl,
    Wrapped<int?>? unsettledCents,
    Wrapped<HandlerPartnerWithdrawalEligibilityDTO?>? withdrawalEligibility,
    Wrapped<int?>? workOrderTodo,
  }) {
    return HandlerPartnerHomeResponse(
      appliableCents: (appliableCents != null
          ? appliableCents.value
          : this.appliableCents),
      code: (code != null ? code.value : this.code),
      deviceCount: (deviceCount != null ? deviceCount.value : this.deviceCount),
      maintenanceCount: (maintenanceCount != null
          ? maintenanceCount.value
          : this.maintenanceCount),
      minWithdrawCents: (minWithdrawCents != null
          ? minWithdrawCents.value
          : this.minWithdrawCents),
      monthOrderCount: (monthOrderCount != null
          ? monthOrderCount.value
          : this.monthOrderCount),
      name: (name != null ? name.value : this.name),
      partnerId: (partnerId != null ? partnerId.value : this.partnerId),
      partnerType: (partnerType != null ? partnerType.value : this.partnerType),
      payoutReadiness: (payoutReadiness != null
          ? payoutReadiness.value
          : this.payoutReadiness),
      phone: (phone != null ? phone.value : this.phone),
      settledCents: (settledCents != null
          ? settledCents.value
          : this.settledCents),
      settlingCents: (settlingCents != null
          ? settlingCents.value
          : this.settlingCents),
      todayIncomeCents: (todayIncomeCents != null
          ? todayIncomeCents.value
          : this.todayIncomeCents),
      todayWaterMl: (todayWaterMl != null
          ? todayWaterMl.value
          : this.todayWaterMl),
      unsettledCents: (unsettledCents != null
          ? unsettledCents.value
          : this.unsettledCents),
      withdrawalEligibility: (withdrawalEligibility != null
          ? withdrawalEligibility.value
          : this.withdrawalEligibility),
      workOrderTodo: (workOrderTodo != null
          ? workOrderTodo.value
          : this.workOrderTodo),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerICCardLedgerItem {
  const HandlerPartnerICCardLedgerItem({
    this.amountCents,
    this.balanceCents,
    this.occurredAt,
    this.remark,
    this.type,
  });

  factory HandlerPartnerICCardLedgerItem.fromJson(Map<String, dynamic> json) =>
      _$HandlerPartnerICCardLedgerItemFromJson(json);

  static const toJsonFactory = _$HandlerPartnerICCardLedgerItemToJson;
  Map<String, dynamic> toJson() => _$HandlerPartnerICCardLedgerItemToJson(this);

  @JsonKey(name: 'amount_cents')
  final int? amountCents;
  @JsonKey(name: 'balance_cents')
  final int? balanceCents;
  @JsonKey(name: 'occurred_at')
  final String? occurredAt;
  @JsonKey(name: 'remark')
  final String? remark;
  @JsonKey(name: 'type')
  final String? type;
  static const fromJsonFactory = _$HandlerPartnerICCardLedgerItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerICCardLedgerItem &&
            (identical(other.amountCents, amountCents) ||
                const DeepCollectionEquality().equals(
                  other.amountCents,
                  amountCents,
                )) &&
            (identical(other.balanceCents, balanceCents) ||
                const DeepCollectionEquality().equals(
                  other.balanceCents,
                  balanceCents,
                )) &&
            (identical(other.occurredAt, occurredAt) ||
                const DeepCollectionEquality().equals(
                  other.occurredAt,
                  occurredAt,
                )) &&
            (identical(other.remark, remark) ||
                const DeepCollectionEquality().equals(other.remark, remark)) &&
            (identical(other.type, type) ||
                const DeepCollectionEquality().equals(other.type, type)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(amountCents) ^
      const DeepCollectionEquality().hash(balanceCents) ^
      const DeepCollectionEquality().hash(occurredAt) ^
      const DeepCollectionEquality().hash(remark) ^
      const DeepCollectionEquality().hash(type) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerICCardLedgerItemExtension
    on HandlerPartnerICCardLedgerItem {
  HandlerPartnerICCardLedgerItem copyWith({
    int? amountCents,
    int? balanceCents,
    String? occurredAt,
    String? remark,
    String? type,
  }) {
    return HandlerPartnerICCardLedgerItem(
      amountCents: amountCents ?? this.amountCents,
      balanceCents: balanceCents ?? this.balanceCents,
      occurredAt: occurredAt ?? this.occurredAt,
      remark: remark ?? this.remark,
      type: type ?? this.type,
    );
  }

  HandlerPartnerICCardLedgerItem copyWithWrapped({
    Wrapped<int?>? amountCents,
    Wrapped<int?>? balanceCents,
    Wrapped<String?>? occurredAt,
    Wrapped<String?>? remark,
    Wrapped<String?>? type,
  }) {
    return HandlerPartnerICCardLedgerItem(
      amountCents: (amountCents != null ? amountCents.value : this.amountCents),
      balanceCents: (balanceCents != null
          ? balanceCents.value
          : this.balanceCents),
      occurredAt: (occurredAt != null ? occurredAt.value : this.occurredAt),
      remark: (remark != null ? remark.value : this.remark),
      type: (type != null ? type.value : this.type),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerICCardRechargeRequest {
  const HandlerPartnerICCardRechargeRequest({
    required this.amountCents,
    required this.paymentMethod,
  });

  factory HandlerPartnerICCardRechargeRequest.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerPartnerICCardRechargeRequestFromJson(json);

  static const toJsonFactory = _$HandlerPartnerICCardRechargeRequestToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerPartnerICCardRechargeRequestToJson(this);

  @JsonKey(name: 'amount_cents')
  final int amountCents;
  @JsonKey(
    name: 'payment_method',
    toJson: handlerPartnerICCardRechargeRequestPaymentMethodToJson,
    fromJson: handlerPartnerICCardRechargeRequestPaymentMethodFromJson,
  )
  final enums.HandlerPartnerICCardRechargeRequestPaymentMethod paymentMethod;
  static const fromJsonFactory = _$HandlerPartnerICCardRechargeRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerICCardRechargeRequest &&
            (identical(other.amountCents, amountCents) ||
                const DeepCollectionEquality().equals(
                  other.amountCents,
                  amountCents,
                )) &&
            (identical(other.paymentMethod, paymentMethod) ||
                const DeepCollectionEquality().equals(
                  other.paymentMethod,
                  paymentMethod,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(amountCents) ^
      const DeepCollectionEquality().hash(paymentMethod) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerICCardRechargeRequestExtension
    on HandlerPartnerICCardRechargeRequest {
  HandlerPartnerICCardRechargeRequest copyWith({
    int? amountCents,
    enums.HandlerPartnerICCardRechargeRequestPaymentMethod? paymentMethod,
  }) {
    return HandlerPartnerICCardRechargeRequest(
      amountCents: amountCents ?? this.amountCents,
      paymentMethod: paymentMethod ?? this.paymentMethod,
    );
  }

  HandlerPartnerICCardRechargeRequest copyWithWrapped({
    Wrapped<int>? amountCents,
    Wrapped<enums.HandlerPartnerICCardRechargeRequestPaymentMethod>?
    paymentMethod,
  }) {
    return HandlerPartnerICCardRechargeRequest(
      amountCents: (amountCents != null ? amountCents.value : this.amountCents),
      paymentMethod: (paymentMethod != null
          ? paymentMethod.value
          : this.paymentMethod),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerICCardResponse {
  const HandlerPartnerICCardResponse({
    this.balanceCents,
    this.canRecharge,
    this.cardNo,
    this.recentLedgers,
    this.status,
  });

  factory HandlerPartnerICCardResponse.fromJson(Map<String, dynamic> json) =>
      _$HandlerPartnerICCardResponseFromJson(json);

  static const toJsonFactory = _$HandlerPartnerICCardResponseToJson;
  Map<String, dynamic> toJson() => _$HandlerPartnerICCardResponseToJson(this);

  @JsonKey(name: 'balance_cents')
  final int? balanceCents;
  @JsonKey(name: 'can_recharge')
  final bool? canRecharge;
  @JsonKey(name: 'card_no')
  final String? cardNo;
  @JsonKey(
    name: 'recent_ledgers',
    defaultValue: <HandlerPartnerICCardLedgerItem>[],
  )
  final List<HandlerPartnerICCardLedgerItem>? recentLedgers;
  @JsonKey(
    name: 'status',
    toJson: handlerPartnerICCardResponseStatusNullableToJson,
    fromJson: handlerPartnerICCardResponseStatusNullableFromJson,
  )
  final enums.HandlerPartnerICCardResponseStatus? status;
  static const fromJsonFactory = _$HandlerPartnerICCardResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerICCardResponse &&
            (identical(other.balanceCents, balanceCents) ||
                const DeepCollectionEquality().equals(
                  other.balanceCents,
                  balanceCents,
                )) &&
            (identical(other.canRecharge, canRecharge) ||
                const DeepCollectionEquality().equals(
                  other.canRecharge,
                  canRecharge,
                )) &&
            (identical(other.cardNo, cardNo) ||
                const DeepCollectionEquality().equals(other.cardNo, cardNo)) &&
            (identical(other.recentLedgers, recentLedgers) ||
                const DeepCollectionEquality().equals(
                  other.recentLedgers,
                  recentLedgers,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(balanceCents) ^
      const DeepCollectionEquality().hash(canRecharge) ^
      const DeepCollectionEquality().hash(cardNo) ^
      const DeepCollectionEquality().hash(recentLedgers) ^
      const DeepCollectionEquality().hash(status) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerICCardResponseExtension
    on HandlerPartnerICCardResponse {
  HandlerPartnerICCardResponse copyWith({
    int? balanceCents,
    bool? canRecharge,
    String? cardNo,
    List<HandlerPartnerICCardLedgerItem>? recentLedgers,
    enums.HandlerPartnerICCardResponseStatus? status,
  }) {
    return HandlerPartnerICCardResponse(
      balanceCents: balanceCents ?? this.balanceCents,
      canRecharge: canRecharge ?? this.canRecharge,
      cardNo: cardNo ?? this.cardNo,
      recentLedgers: recentLedgers ?? this.recentLedgers,
      status: status ?? this.status,
    );
  }

  HandlerPartnerICCardResponse copyWithWrapped({
    Wrapped<int?>? balanceCents,
    Wrapped<bool?>? canRecharge,
    Wrapped<String?>? cardNo,
    Wrapped<List<HandlerPartnerICCardLedgerItem>?>? recentLedgers,
    Wrapped<enums.HandlerPartnerICCardResponseStatus?>? status,
  }) {
    return HandlerPartnerICCardResponse(
      balanceCents: (balanceCents != null
          ? balanceCents.value
          : this.balanceCents),
      canRecharge: (canRecharge != null ? canRecharge.value : this.canRecharge),
      cardNo: (cardNo != null ? cardNo.value : this.cardNo),
      recentLedgers: (recentLedgers != null
          ? recentLedgers.value
          : this.recentLedgers),
      status: (status != null ? status.value : this.status),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerLoginRequest {
  const HandlerPartnerLoginRequest({this.loginAccount, this.password});

  factory HandlerPartnerLoginRequest.fromJson(Map<String, dynamic> json) =>
      _$HandlerPartnerLoginRequestFromJson(json);

  static const toJsonFactory = _$HandlerPartnerLoginRequestToJson;
  Map<String, dynamic> toJson() => _$HandlerPartnerLoginRequestToJson(this);

  @JsonKey(name: 'login_account')
  final String? loginAccount;
  @JsonKey(name: 'password')
  final String? password;
  static const fromJsonFactory = _$HandlerPartnerLoginRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerLoginRequest &&
            (identical(other.loginAccount, loginAccount) ||
                const DeepCollectionEquality().equals(
                  other.loginAccount,
                  loginAccount,
                )) &&
            (identical(other.password, password) ||
                const DeepCollectionEquality().equals(
                  other.password,
                  password,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(loginAccount) ^
      const DeepCollectionEquality().hash(password) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerLoginRequestExtension on HandlerPartnerLoginRequest {
  HandlerPartnerLoginRequest copyWith({
    String? loginAccount,
    String? password,
  }) {
    return HandlerPartnerLoginRequest(
      loginAccount: loginAccount ?? this.loginAccount,
      password: password ?? this.password,
    );
  }

  HandlerPartnerLoginRequest copyWithWrapped({
    Wrapped<String?>? loginAccount,
    Wrapped<String?>? password,
  }) {
    return HandlerPartnerLoginRequest(
      loginAccount: (loginAccount != null
          ? loginAccount.value
          : this.loginAccount),
      password: (password != null ? password.value : this.password),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerLoginResponse {
  const HandlerPartnerLoginResponse({this.partner, this.token});

  factory HandlerPartnerLoginResponse.fromJson(Map<String, dynamic> json) =>
      _$HandlerPartnerLoginResponseFromJson(json);

  static const toJsonFactory = _$HandlerPartnerLoginResponseToJson;
  Map<String, dynamic> toJson() => _$HandlerPartnerLoginResponseToJson(this);

  @JsonKey(name: 'partner')
  final HandlerPartnerProfile? partner;
  @JsonKey(name: 'token')
  final String? token;
  static const fromJsonFactory = _$HandlerPartnerLoginResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerLoginResponse &&
            (identical(other.partner, partner) ||
                const DeepCollectionEquality().equals(
                  other.partner,
                  partner,
                )) &&
            (identical(other.token, token) ||
                const DeepCollectionEquality().equals(other.token, token)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(partner) ^
      const DeepCollectionEquality().hash(token) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerLoginResponseExtension on HandlerPartnerLoginResponse {
  HandlerPartnerLoginResponse copyWith({
    HandlerPartnerProfile? partner,
    String? token,
  }) {
    return HandlerPartnerLoginResponse(
      partner: partner ?? this.partner,
      token: token ?? this.token,
    );
  }

  HandlerPartnerLoginResponse copyWithWrapped({
    Wrapped<HandlerPartnerProfile?>? partner,
    Wrapped<String?>? token,
  }) {
    return HandlerPartnerLoginResponse(
      partner: (partner != null ? partner.value : this.partner),
      token: (token != null ? token.value : this.token),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerOrderItem {
  const HandlerPartnerOrderItem({
    this.actualVolumeMl,
    this.completedAt,
    this.deviceId,
    this.deviceName,
    this.deviceSn,
    this.orderNo,
    this.profitAmountCents,
    this.totalCents,
    this.waterType,
  });

  factory HandlerPartnerOrderItem.fromJson(Map<String, dynamic> json) =>
      _$HandlerPartnerOrderItemFromJson(json);

  static const toJsonFactory = _$HandlerPartnerOrderItemToJson;
  Map<String, dynamic> toJson() => _$HandlerPartnerOrderItemToJson(this);

  @JsonKey(name: 'actual_volume_ml')
  final int? actualVolumeMl;
  @JsonKey(name: 'completed_at')
  final String? completedAt;
  @JsonKey(name: 'device_id')
  final int? deviceId;
  @JsonKey(name: 'device_name')
  final String? deviceName;
  @JsonKey(name: 'device_sn')
  final String? deviceSn;
  @JsonKey(name: 'order_no')
  final String? orderNo;
  @JsonKey(name: 'profit_amount_cents')
  final int? profitAmountCents;
  @JsonKey(name: 'total_cents')
  final int? totalCents;
  @JsonKey(name: 'water_type')
  final String? waterType;
  static const fromJsonFactory = _$HandlerPartnerOrderItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerOrderItem &&
            (identical(other.actualVolumeMl, actualVolumeMl) ||
                const DeepCollectionEquality().equals(
                  other.actualVolumeMl,
                  actualVolumeMl,
                )) &&
            (identical(other.completedAt, completedAt) ||
                const DeepCollectionEquality().equals(
                  other.completedAt,
                  completedAt,
                )) &&
            (identical(other.deviceId, deviceId) ||
                const DeepCollectionEquality().equals(
                  other.deviceId,
                  deviceId,
                )) &&
            (identical(other.deviceName, deviceName) ||
                const DeepCollectionEquality().equals(
                  other.deviceName,
                  deviceName,
                )) &&
            (identical(other.deviceSn, deviceSn) ||
                const DeepCollectionEquality().equals(
                  other.deviceSn,
                  deviceSn,
                )) &&
            (identical(other.orderNo, orderNo) ||
                const DeepCollectionEquality().equals(
                  other.orderNo,
                  orderNo,
                )) &&
            (identical(other.profitAmountCents, profitAmountCents) ||
                const DeepCollectionEquality().equals(
                  other.profitAmountCents,
                  profitAmountCents,
                )) &&
            (identical(other.totalCents, totalCents) ||
                const DeepCollectionEquality().equals(
                  other.totalCents,
                  totalCents,
                )) &&
            (identical(other.waterType, waterType) ||
                const DeepCollectionEquality().equals(
                  other.waterType,
                  waterType,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(actualVolumeMl) ^
      const DeepCollectionEquality().hash(completedAt) ^
      const DeepCollectionEquality().hash(deviceId) ^
      const DeepCollectionEquality().hash(deviceName) ^
      const DeepCollectionEquality().hash(deviceSn) ^
      const DeepCollectionEquality().hash(orderNo) ^
      const DeepCollectionEquality().hash(profitAmountCents) ^
      const DeepCollectionEquality().hash(totalCents) ^
      const DeepCollectionEquality().hash(waterType) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerOrderItemExtension on HandlerPartnerOrderItem {
  HandlerPartnerOrderItem copyWith({
    int? actualVolumeMl,
    String? completedAt,
    int? deviceId,
    String? deviceName,
    String? deviceSn,
    String? orderNo,
    int? profitAmountCents,
    int? totalCents,
    String? waterType,
  }) {
    return HandlerPartnerOrderItem(
      actualVolumeMl: actualVolumeMl ?? this.actualVolumeMl,
      completedAt: completedAt ?? this.completedAt,
      deviceId: deviceId ?? this.deviceId,
      deviceName: deviceName ?? this.deviceName,
      deviceSn: deviceSn ?? this.deviceSn,
      orderNo: orderNo ?? this.orderNo,
      profitAmountCents: profitAmountCents ?? this.profitAmountCents,
      totalCents: totalCents ?? this.totalCents,
      waterType: waterType ?? this.waterType,
    );
  }

  HandlerPartnerOrderItem copyWithWrapped({
    Wrapped<int?>? actualVolumeMl,
    Wrapped<String?>? completedAt,
    Wrapped<int?>? deviceId,
    Wrapped<String?>? deviceName,
    Wrapped<String?>? deviceSn,
    Wrapped<String?>? orderNo,
    Wrapped<int?>? profitAmountCents,
    Wrapped<int?>? totalCents,
    Wrapped<String?>? waterType,
  }) {
    return HandlerPartnerOrderItem(
      actualVolumeMl: (actualVolumeMl != null
          ? actualVolumeMl.value
          : this.actualVolumeMl),
      completedAt: (completedAt != null ? completedAt.value : this.completedAt),
      deviceId: (deviceId != null ? deviceId.value : this.deviceId),
      deviceName: (deviceName != null ? deviceName.value : this.deviceName),
      deviceSn: (deviceSn != null ? deviceSn.value : this.deviceSn),
      orderNo: (orderNo != null ? orderNo.value : this.orderNo),
      profitAmountCents: (profitAmountCents != null
          ? profitAmountCents.value
          : this.profitAmountCents),
      totalCents: (totalCents != null ? totalCents.value : this.totalCents),
      waterType: (waterType != null ? waterType.value : this.waterType),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerOrderListResponse {
  const HandlerPartnerOrderListResponse({this.items, this.total});

  factory HandlerPartnerOrderListResponse.fromJson(Map<String, dynamic> json) =>
      _$HandlerPartnerOrderListResponseFromJson(json);

  static const toJsonFactory = _$HandlerPartnerOrderListResponseToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerPartnerOrderListResponseToJson(this);

  @JsonKey(name: 'items', defaultValue: <HandlerPartnerOrderItem>[])
  final List<HandlerPartnerOrderItem>? items;
  @JsonKey(name: 'total')
  final int? total;
  static const fromJsonFactory = _$HandlerPartnerOrderListResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerOrderListResponse &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerOrderListResponseExtension
    on HandlerPartnerOrderListResponse {
  HandlerPartnerOrderListResponse copyWith({
    List<HandlerPartnerOrderItem>? items,
    int? total,
  }) {
    return HandlerPartnerOrderListResponse(
      items: items ?? this.items,
      total: total ?? this.total,
    );
  }

  HandlerPartnerOrderListResponse copyWithWrapped({
    Wrapped<List<HandlerPartnerOrderItem>?>? items,
    Wrapped<int?>? total,
  }) {
    return HandlerPartnerOrderListResponse(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerPaymentMethodsResponse {
  const HandlerPartnerPaymentMethodsResponse({this.paymentMethods});

  factory HandlerPartnerPaymentMethodsResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerPartnerPaymentMethodsResponseFromJson(json);

  static const toJsonFactory = _$HandlerPartnerPaymentMethodsResponseToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerPartnerPaymentMethodsResponseToJson(this);

  @JsonKey(
    name: 'payment_methods',
    toJson: handlerPartnerPaymentMethodsResponsePaymentMethodsListToJson,
    fromJson: handlerPartnerPaymentMethodsResponsePaymentMethodsListFromJson,
  )
  final List<enums.HandlerPartnerPaymentMethodsResponsePaymentMethods>?
  paymentMethods;
  static const fromJsonFactory = _$HandlerPartnerPaymentMethodsResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerPaymentMethodsResponse &&
            (identical(other.paymentMethods, paymentMethods) ||
                const DeepCollectionEquality().equals(
                  other.paymentMethods,
                  paymentMethods,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(paymentMethods) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerPaymentMethodsResponseExtension
    on HandlerPartnerPaymentMethodsResponse {
  HandlerPartnerPaymentMethodsResponse copyWith({
    List<enums.HandlerPartnerPaymentMethodsResponsePaymentMethods>?
    paymentMethods,
  }) {
    return HandlerPartnerPaymentMethodsResponse(
      paymentMethods: paymentMethods ?? this.paymentMethods,
    );
  }

  HandlerPartnerPaymentMethodsResponse copyWithWrapped({
    Wrapped<List<enums.HandlerPartnerPaymentMethodsResponsePaymentMethods>?>?
    paymentMethods,
  }) {
    return HandlerPartnerPaymentMethodsResponse(
      paymentMethods: (paymentMethods != null
          ? paymentMethods.value
          : this.paymentMethods),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerPayoutAccountItem {
  const HandlerPartnerPayoutAccountItem({
    this.accountLast4,
    this.bankCode,
    this.bankName,
    this.changeLog,
    this.email,
    this.hasTaxId,
    this.holderName,
    this.partnerId,
    this.providerActive,
    this.providerExtra,
    this.providerFailureCode,
    this.providerRequirements,
    this.providerSyncedAt,
    this.recipientName,
    this.recipientType,
    this.registered,
    this.updatedAt,
    this.updatedByName,
    this.verifyStatus,
  });

  factory HandlerPartnerPayoutAccountItem.fromJson(Map<String, dynamic> json) =>
      _$HandlerPartnerPayoutAccountItemFromJson(json);

  static const toJsonFactory = _$HandlerPartnerPayoutAccountItemToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerPartnerPayoutAccountItemToJson(this);

  @JsonKey(name: 'account_last4')
  final String? accountLast4;
  @JsonKey(name: 'bank_code')
  final String? bankCode;
  @JsonKey(name: 'bank_name')
  final String? bankName;
  @JsonKey(
    name: 'change_log',
    defaultValue: <HandlerPartnerPayoutChangeLogItem>[],
  )
  final List<HandlerPartnerPayoutChangeLogItem>? changeLog;
  @JsonKey(name: 'email')
  final String? email;
  @JsonKey(name: 'has_tax_id')
  final bool? hasTaxId;
  @JsonKey(name: 'holder_name')
  final String? holderName;
  @JsonKey(name: 'partner_id')
  final int? partnerId;
  @JsonKey(name: 'provider_active')
  final bool? providerActive;
  @JsonKey(name: 'provider_extra')
  final Map<String, dynamic>? providerExtra;
  @JsonKey(name: 'provider_failure_code')
  final String? providerFailureCode;
  @JsonKey(name: 'provider_requirements')
  final HandlerPartnerRecipientRequirements? providerRequirements;
  @JsonKey(name: 'provider_synced_at')
  final String? providerSyncedAt;
  @JsonKey(name: 'recipient_name')
  final String? recipientName;
  @JsonKey(name: 'recipient_type')
  final String? recipientType;
  @JsonKey(name: 'registered')
  final bool? registered;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @JsonKey(name: 'updated_by_name')
  final String? updatedByName;
  @JsonKey(name: 'verify_status')
  final String? verifyStatus;
  static const fromJsonFactory = _$HandlerPartnerPayoutAccountItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerPayoutAccountItem &&
            (identical(other.accountLast4, accountLast4) ||
                const DeepCollectionEquality().equals(
                  other.accountLast4,
                  accountLast4,
                )) &&
            (identical(other.bankCode, bankCode) ||
                const DeepCollectionEquality().equals(
                  other.bankCode,
                  bankCode,
                )) &&
            (identical(other.bankName, bankName) ||
                const DeepCollectionEquality().equals(
                  other.bankName,
                  bankName,
                )) &&
            (identical(other.changeLog, changeLog) ||
                const DeepCollectionEquality().equals(
                  other.changeLog,
                  changeLog,
                )) &&
            (identical(other.email, email) ||
                const DeepCollectionEquality().equals(other.email, email)) &&
            (identical(other.hasTaxId, hasTaxId) ||
                const DeepCollectionEquality().equals(
                  other.hasTaxId,
                  hasTaxId,
                )) &&
            (identical(other.holderName, holderName) ||
                const DeepCollectionEquality().equals(
                  other.holderName,
                  holderName,
                )) &&
            (identical(other.partnerId, partnerId) ||
                const DeepCollectionEquality().equals(
                  other.partnerId,
                  partnerId,
                )) &&
            (identical(other.providerActive, providerActive) ||
                const DeepCollectionEquality().equals(
                  other.providerActive,
                  providerActive,
                )) &&
            (identical(other.providerExtra, providerExtra) ||
                const DeepCollectionEquality().equals(
                  other.providerExtra,
                  providerExtra,
                )) &&
            (identical(other.providerFailureCode, providerFailureCode) ||
                const DeepCollectionEquality().equals(
                  other.providerFailureCode,
                  providerFailureCode,
                )) &&
            (identical(other.providerRequirements, providerRequirements) ||
                const DeepCollectionEquality().equals(
                  other.providerRequirements,
                  providerRequirements,
                )) &&
            (identical(other.providerSyncedAt, providerSyncedAt) ||
                const DeepCollectionEquality().equals(
                  other.providerSyncedAt,
                  providerSyncedAt,
                )) &&
            (identical(other.recipientName, recipientName) ||
                const DeepCollectionEquality().equals(
                  other.recipientName,
                  recipientName,
                )) &&
            (identical(other.recipientType, recipientType) ||
                const DeepCollectionEquality().equals(
                  other.recipientType,
                  recipientType,
                )) &&
            (identical(other.registered, registered) ||
                const DeepCollectionEquality().equals(
                  other.registered,
                  registered,
                )) &&
            (identical(other.updatedAt, updatedAt) ||
                const DeepCollectionEquality().equals(
                  other.updatedAt,
                  updatedAt,
                )) &&
            (identical(other.updatedByName, updatedByName) ||
                const DeepCollectionEquality().equals(
                  other.updatedByName,
                  updatedByName,
                )) &&
            (identical(other.verifyStatus, verifyStatus) ||
                const DeepCollectionEquality().equals(
                  other.verifyStatus,
                  verifyStatus,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(accountLast4) ^
      const DeepCollectionEquality().hash(bankCode) ^
      const DeepCollectionEquality().hash(bankName) ^
      const DeepCollectionEquality().hash(changeLog) ^
      const DeepCollectionEquality().hash(email) ^
      const DeepCollectionEquality().hash(hasTaxId) ^
      const DeepCollectionEquality().hash(holderName) ^
      const DeepCollectionEquality().hash(partnerId) ^
      const DeepCollectionEquality().hash(providerActive) ^
      const DeepCollectionEquality().hash(providerExtra) ^
      const DeepCollectionEquality().hash(providerFailureCode) ^
      const DeepCollectionEquality().hash(providerRequirements) ^
      const DeepCollectionEquality().hash(providerSyncedAt) ^
      const DeepCollectionEquality().hash(recipientName) ^
      const DeepCollectionEquality().hash(recipientType) ^
      const DeepCollectionEquality().hash(registered) ^
      const DeepCollectionEquality().hash(updatedAt) ^
      const DeepCollectionEquality().hash(updatedByName) ^
      const DeepCollectionEquality().hash(verifyStatus) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerPayoutAccountItemExtension
    on HandlerPartnerPayoutAccountItem {
  HandlerPartnerPayoutAccountItem copyWith({
    String? accountLast4,
    String? bankCode,
    String? bankName,
    List<HandlerPartnerPayoutChangeLogItem>? changeLog,
    String? email,
    bool? hasTaxId,
    String? holderName,
    int? partnerId,
    bool? providerActive,
    Map<String, dynamic>? providerExtra,
    String? providerFailureCode,
    HandlerPartnerRecipientRequirements? providerRequirements,
    String? providerSyncedAt,
    String? recipientName,
    String? recipientType,
    bool? registered,
    String? updatedAt,
    String? updatedByName,
    String? verifyStatus,
  }) {
    return HandlerPartnerPayoutAccountItem(
      accountLast4: accountLast4 ?? this.accountLast4,
      bankCode: bankCode ?? this.bankCode,
      bankName: bankName ?? this.bankName,
      changeLog: changeLog ?? this.changeLog,
      email: email ?? this.email,
      hasTaxId: hasTaxId ?? this.hasTaxId,
      holderName: holderName ?? this.holderName,
      partnerId: partnerId ?? this.partnerId,
      providerActive: providerActive ?? this.providerActive,
      providerExtra: providerExtra ?? this.providerExtra,
      providerFailureCode: providerFailureCode ?? this.providerFailureCode,
      providerRequirements: providerRequirements ?? this.providerRequirements,
      providerSyncedAt: providerSyncedAt ?? this.providerSyncedAt,
      recipientName: recipientName ?? this.recipientName,
      recipientType: recipientType ?? this.recipientType,
      registered: registered ?? this.registered,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedByName: updatedByName ?? this.updatedByName,
      verifyStatus: verifyStatus ?? this.verifyStatus,
    );
  }

  HandlerPartnerPayoutAccountItem copyWithWrapped({
    Wrapped<String?>? accountLast4,
    Wrapped<String?>? bankCode,
    Wrapped<String?>? bankName,
    Wrapped<List<HandlerPartnerPayoutChangeLogItem>?>? changeLog,
    Wrapped<String?>? email,
    Wrapped<bool?>? hasTaxId,
    Wrapped<String?>? holderName,
    Wrapped<int?>? partnerId,
    Wrapped<bool?>? providerActive,
    Wrapped<Map<String, dynamic>?>? providerExtra,
    Wrapped<String?>? providerFailureCode,
    Wrapped<HandlerPartnerRecipientRequirements?>? providerRequirements,
    Wrapped<String?>? providerSyncedAt,
    Wrapped<String?>? recipientName,
    Wrapped<String?>? recipientType,
    Wrapped<bool?>? registered,
    Wrapped<String?>? updatedAt,
    Wrapped<String?>? updatedByName,
    Wrapped<String?>? verifyStatus,
  }) {
    return HandlerPartnerPayoutAccountItem(
      accountLast4: (accountLast4 != null
          ? accountLast4.value
          : this.accountLast4),
      bankCode: (bankCode != null ? bankCode.value : this.bankCode),
      bankName: (bankName != null ? bankName.value : this.bankName),
      changeLog: (changeLog != null ? changeLog.value : this.changeLog),
      email: (email != null ? email.value : this.email),
      hasTaxId: (hasTaxId != null ? hasTaxId.value : this.hasTaxId),
      holderName: (holderName != null ? holderName.value : this.holderName),
      partnerId: (partnerId != null ? partnerId.value : this.partnerId),
      providerActive: (providerActive != null
          ? providerActive.value
          : this.providerActive),
      providerExtra: (providerExtra != null
          ? providerExtra.value
          : this.providerExtra),
      providerFailureCode: (providerFailureCode != null
          ? providerFailureCode.value
          : this.providerFailureCode),
      providerRequirements: (providerRequirements != null
          ? providerRequirements.value
          : this.providerRequirements),
      providerSyncedAt: (providerSyncedAt != null
          ? providerSyncedAt.value
          : this.providerSyncedAt),
      recipientName: (recipientName != null
          ? recipientName.value
          : this.recipientName),
      recipientType: (recipientType != null
          ? recipientType.value
          : this.recipientType),
      registered: (registered != null ? registered.value : this.registered),
      updatedAt: (updatedAt != null ? updatedAt.value : this.updatedAt),
      updatedByName: (updatedByName != null
          ? updatedByName.value
          : this.updatedByName),
      verifyStatus: (verifyStatus != null
          ? verifyStatus.value
          : this.verifyStatus),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerPayoutAccountSaveRequest {
  const HandlerPartnerPayoutAccountSaveRequest({
    this.accountNo,
    required this.bankCode,
    this.clearTaxId,
    this.email,
    required this.holderName,
    this.providerExtra,
    required this.recipientName,
    required this.recipientType,
    this.taxId,
  });

  factory HandlerPartnerPayoutAccountSaveRequest.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerPartnerPayoutAccountSaveRequestFromJson(json);

  static const toJsonFactory = _$HandlerPartnerPayoutAccountSaveRequestToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerPartnerPayoutAccountSaveRequestToJson(this);

  @JsonKey(name: 'account_no')
  final String? accountNo;
  @JsonKey(name: 'bank_code')
  final String bankCode;
  @JsonKey(name: 'clear_tax_id')
  final bool? clearTaxId;
  @JsonKey(name: 'email')
  final String? email;
  @JsonKey(name: 'holder_name')
  final String holderName;
  @JsonKey(name: 'provider_extra')
  final Map<String, dynamic>? providerExtra;
  @JsonKey(name: 'recipient_name')
  final String recipientName;
  @JsonKey(
    name: 'recipient_type',
    toJson: handlerPartnerPayoutAccountSaveRequestRecipientTypeToJson,
    fromJson: handlerPartnerPayoutAccountSaveRequestRecipientTypeFromJson,
  )
  final enums.HandlerPartnerPayoutAccountSaveRequestRecipientType recipientType;
  @JsonKey(name: 'tax_id')
  final String? taxId;
  static const fromJsonFactory =
      _$HandlerPartnerPayoutAccountSaveRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerPayoutAccountSaveRequest &&
            (identical(other.accountNo, accountNo) ||
                const DeepCollectionEquality().equals(
                  other.accountNo,
                  accountNo,
                )) &&
            (identical(other.bankCode, bankCode) ||
                const DeepCollectionEquality().equals(
                  other.bankCode,
                  bankCode,
                )) &&
            (identical(other.clearTaxId, clearTaxId) ||
                const DeepCollectionEquality().equals(
                  other.clearTaxId,
                  clearTaxId,
                )) &&
            (identical(other.email, email) ||
                const DeepCollectionEquality().equals(other.email, email)) &&
            (identical(other.holderName, holderName) ||
                const DeepCollectionEquality().equals(
                  other.holderName,
                  holderName,
                )) &&
            (identical(other.providerExtra, providerExtra) ||
                const DeepCollectionEquality().equals(
                  other.providerExtra,
                  providerExtra,
                )) &&
            (identical(other.recipientName, recipientName) ||
                const DeepCollectionEquality().equals(
                  other.recipientName,
                  recipientName,
                )) &&
            (identical(other.recipientType, recipientType) ||
                const DeepCollectionEquality().equals(
                  other.recipientType,
                  recipientType,
                )) &&
            (identical(other.taxId, taxId) ||
                const DeepCollectionEquality().equals(other.taxId, taxId)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(accountNo) ^
      const DeepCollectionEquality().hash(bankCode) ^
      const DeepCollectionEquality().hash(clearTaxId) ^
      const DeepCollectionEquality().hash(email) ^
      const DeepCollectionEquality().hash(holderName) ^
      const DeepCollectionEquality().hash(providerExtra) ^
      const DeepCollectionEquality().hash(recipientName) ^
      const DeepCollectionEquality().hash(recipientType) ^
      const DeepCollectionEquality().hash(taxId) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerPayoutAccountSaveRequestExtension
    on HandlerPartnerPayoutAccountSaveRequest {
  HandlerPartnerPayoutAccountSaveRequest copyWith({
    String? accountNo,
    String? bankCode,
    bool? clearTaxId,
    String? email,
    String? holderName,
    Map<String, dynamic>? providerExtra,
    String? recipientName,
    enums.HandlerPartnerPayoutAccountSaveRequestRecipientType? recipientType,
    String? taxId,
  }) {
    return HandlerPartnerPayoutAccountSaveRequest(
      accountNo: accountNo ?? this.accountNo,
      bankCode: bankCode ?? this.bankCode,
      clearTaxId: clearTaxId ?? this.clearTaxId,
      email: email ?? this.email,
      holderName: holderName ?? this.holderName,
      providerExtra: providerExtra ?? this.providerExtra,
      recipientName: recipientName ?? this.recipientName,
      recipientType: recipientType ?? this.recipientType,
      taxId: taxId ?? this.taxId,
    );
  }

  HandlerPartnerPayoutAccountSaveRequest copyWithWrapped({
    Wrapped<String?>? accountNo,
    Wrapped<String>? bankCode,
    Wrapped<bool?>? clearTaxId,
    Wrapped<String?>? email,
    Wrapped<String>? holderName,
    Wrapped<Map<String, dynamic>?>? providerExtra,
    Wrapped<String>? recipientName,
    Wrapped<enums.HandlerPartnerPayoutAccountSaveRequestRecipientType>?
    recipientType,
    Wrapped<String?>? taxId,
  }) {
    return HandlerPartnerPayoutAccountSaveRequest(
      accountNo: (accountNo != null ? accountNo.value : this.accountNo),
      bankCode: (bankCode != null ? bankCode.value : this.bankCode),
      clearTaxId: (clearTaxId != null ? clearTaxId.value : this.clearTaxId),
      email: (email != null ? email.value : this.email),
      holderName: (holderName != null ? holderName.value : this.holderName),
      providerExtra: (providerExtra != null
          ? providerExtra.value
          : this.providerExtra),
      recipientName: (recipientName != null
          ? recipientName.value
          : this.recipientName),
      recipientType: (recipientType != null
          ? recipientType.value
          : this.recipientType),
      taxId: (taxId != null ? taxId.value : this.taxId),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerPayoutChangeLogItem {
  const HandlerPartnerPayoutChangeLogItem({
    this.after,
    this.before,
    this.id,
    this.operatorName,
    this.operatorType,
    this.source,
    this.time,
  });

  factory HandlerPartnerPayoutChangeLogItem.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerPartnerPayoutChangeLogItemFromJson(json);

  static const toJsonFactory = _$HandlerPartnerPayoutChangeLogItemToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerPartnerPayoutChangeLogItemToJson(this);

  @JsonKey(name: 'after')
  final Map<String, dynamic>? after;
  @JsonKey(name: 'before')
  final Map<String, dynamic>? before;
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'operator_name')
  final String? operatorName;
  @JsonKey(name: 'operator_type')
  final String? operatorType;
  @JsonKey(name: 'source')
  final String? source;
  @JsonKey(name: 'time')
  final String? time;
  static const fromJsonFactory = _$HandlerPartnerPayoutChangeLogItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerPayoutChangeLogItem &&
            (identical(other.after, after) ||
                const DeepCollectionEquality().equals(other.after, after)) &&
            (identical(other.before, before) ||
                const DeepCollectionEquality().equals(other.before, before)) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.operatorName, operatorName) ||
                const DeepCollectionEquality().equals(
                  other.operatorName,
                  operatorName,
                )) &&
            (identical(other.operatorType, operatorType) ||
                const DeepCollectionEquality().equals(
                  other.operatorType,
                  operatorType,
                )) &&
            (identical(other.source, source) ||
                const DeepCollectionEquality().equals(other.source, source)) &&
            (identical(other.time, time) ||
                const DeepCollectionEquality().equals(other.time, time)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(after) ^
      const DeepCollectionEquality().hash(before) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(operatorName) ^
      const DeepCollectionEquality().hash(operatorType) ^
      const DeepCollectionEquality().hash(source) ^
      const DeepCollectionEquality().hash(time) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerPayoutChangeLogItemExtension
    on HandlerPartnerPayoutChangeLogItem {
  HandlerPartnerPayoutChangeLogItem copyWith({
    Map<String, dynamic>? after,
    Map<String, dynamic>? before,
    int? id,
    String? operatorName,
    String? operatorType,
    String? source,
    String? time,
  }) {
    return HandlerPartnerPayoutChangeLogItem(
      after: after ?? this.after,
      before: before ?? this.before,
      id: id ?? this.id,
      operatorName: operatorName ?? this.operatorName,
      operatorType: operatorType ?? this.operatorType,
      source: source ?? this.source,
      time: time ?? this.time,
    );
  }

  HandlerPartnerPayoutChangeLogItem copyWithWrapped({
    Wrapped<Map<String, dynamic>?>? after,
    Wrapped<Map<String, dynamic>?>? before,
    Wrapped<int?>? id,
    Wrapped<String?>? operatorName,
    Wrapped<String?>? operatorType,
    Wrapped<String?>? source,
    Wrapped<String?>? time,
  }) {
    return HandlerPartnerPayoutChangeLogItem(
      after: (after != null ? after.value : this.after),
      before: (before != null ? before.value : this.before),
      id: (id != null ? id.value : this.id),
      operatorName: (operatorName != null
          ? operatorName.value
          : this.operatorName),
      operatorType: (operatorType != null
          ? operatorType.value
          : this.operatorType),
      source: (source != null ? source.value : this.source),
      time: (time != null ? time.value : this.time),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerPayoutReadinessDTO {
  const HandlerPartnerPayoutReadinessDTO({this.blockers, this.ready});

  factory HandlerPartnerPayoutReadinessDTO.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerPartnerPayoutReadinessDTOFromJson(json);

  static const toJsonFactory = _$HandlerPartnerPayoutReadinessDTOToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerPartnerPayoutReadinessDTOToJson(this);

  @JsonKey(name: 'blockers', defaultValue: <String>[])
  final List<String>? blockers;
  @JsonKey(name: 'ready')
  final bool? ready;
  static const fromJsonFactory = _$HandlerPartnerPayoutReadinessDTOFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerPayoutReadinessDTO &&
            (identical(other.blockers, blockers) ||
                const DeepCollectionEquality().equals(
                  other.blockers,
                  blockers,
                )) &&
            (identical(other.ready, ready) ||
                const DeepCollectionEquality().equals(other.ready, ready)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(blockers) ^
      const DeepCollectionEquality().hash(ready) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerPayoutReadinessDTOExtension
    on HandlerPartnerPayoutReadinessDTO {
  HandlerPartnerPayoutReadinessDTO copyWith({
    List<String>? blockers,
    bool? ready,
  }) {
    return HandlerPartnerPayoutReadinessDTO(
      blockers: blockers ?? this.blockers,
      ready: ready ?? this.ready,
    );
  }

  HandlerPartnerPayoutReadinessDTO copyWithWrapped({
    Wrapped<List<String>?>? blockers,
    Wrapped<bool?>? ready,
  }) {
    return HandlerPartnerPayoutReadinessDTO(
      blockers: (blockers != null ? blockers.value : this.blockers),
      ready: (ready != null ? ready.value : this.ready),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerProfile {
  const HandlerPartnerProfile({
    this.code,
    this.id,
    this.loginAccount,
    this.name,
    this.phone,
    this.status,
    this.type,
  });

  factory HandlerPartnerProfile.fromJson(Map<String, dynamic> json) =>
      _$HandlerPartnerProfileFromJson(json);

  static const toJsonFactory = _$HandlerPartnerProfileToJson;
  Map<String, dynamic> toJson() => _$HandlerPartnerProfileToJson(this);

  @JsonKey(name: 'code')
  final String? code;
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'login_account')
  final String? loginAccount;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'phone')
  final String? phone;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'type')
  final String? type;
  static const fromJsonFactory = _$HandlerPartnerProfileFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerProfile &&
            (identical(other.code, code) ||
                const DeepCollectionEquality().equals(other.code, code)) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.loginAccount, loginAccount) ||
                const DeepCollectionEquality().equals(
                  other.loginAccount,
                  loginAccount,
                )) &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.phone, phone) ||
                const DeepCollectionEquality().equals(other.phone, phone)) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.type, type) ||
                const DeepCollectionEquality().equals(other.type, type)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(code) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(loginAccount) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(phone) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(type) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerProfileExtension on HandlerPartnerProfile {
  HandlerPartnerProfile copyWith({
    String? code,
    int? id,
    String? loginAccount,
    String? name,
    String? phone,
    String? status,
    String? type,
  }) {
    return HandlerPartnerProfile(
      code: code ?? this.code,
      id: id ?? this.id,
      loginAccount: loginAccount ?? this.loginAccount,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      status: status ?? this.status,
      type: type ?? this.type,
    );
  }

  HandlerPartnerProfile copyWithWrapped({
    Wrapped<String?>? code,
    Wrapped<int?>? id,
    Wrapped<String?>? loginAccount,
    Wrapped<String?>? name,
    Wrapped<String?>? phone,
    Wrapped<String?>? status,
    Wrapped<String?>? type,
  }) {
    return HandlerPartnerProfile(
      code: (code != null ? code.value : this.code),
      id: (id != null ? id.value : this.id),
      loginAccount: (loginAccount != null
          ? loginAccount.value
          : this.loginAccount),
      name: (name != null ? name.value : this.name),
      phone: (phone != null ? phone.value : this.phone),
      status: (status != null ? status.value : this.status),
      type: (type != null ? type.value : this.type),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerRecipientFieldRequirement {
  const HandlerPartnerRecipientFieldRequirement({
    this.key,
    this.label,
    this.required,
  });

  factory HandlerPartnerRecipientFieldRequirement.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerPartnerRecipientFieldRequirementFromJson(json);

  static const toJsonFactory = _$HandlerPartnerRecipientFieldRequirementToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerPartnerRecipientFieldRequirementToJson(this);

  @JsonKey(name: 'key')
  final String? key;
  @JsonKey(name: 'label')
  final String? label;
  @JsonKey(name: 'required')
  final bool? required;
  static const fromJsonFactory =
      _$HandlerPartnerRecipientFieldRequirementFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerRecipientFieldRequirement &&
            (identical(other.key, key) ||
                const DeepCollectionEquality().equals(other.key, key)) &&
            (identical(other.label, label) ||
                const DeepCollectionEquality().equals(other.label, label)) &&
            (identical(other.required, required) ||
                const DeepCollectionEquality().equals(
                  other.required,
                  required,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(key) ^
      const DeepCollectionEquality().hash(label) ^
      const DeepCollectionEquality().hash(required) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerRecipientFieldRequirementExtension
    on HandlerPartnerRecipientFieldRequirement {
  HandlerPartnerRecipientFieldRequirement copyWith({
    String? key,
    String? label,
    bool? required,
  }) {
    return HandlerPartnerRecipientFieldRequirement(
      key: key ?? this.key,
      label: label ?? this.label,
      required: required ?? this.required,
    );
  }

  HandlerPartnerRecipientFieldRequirement copyWithWrapped({
    Wrapped<String?>? key,
    Wrapped<String?>? label,
    Wrapped<bool?>? required,
  }) {
    return HandlerPartnerRecipientFieldRequirement(
      key: (key != null ? key.value : this.key),
      label: (label != null ? label.value : this.label),
      required: (required != null ? required.value : this.required),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerRecipientRequirements {
  const HandlerPartnerRecipientRequirements({
    this.conditionalFields,
    this.optionalFields,
    this.provider,
    this.requiredFields,
  });

  factory HandlerPartnerRecipientRequirements.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerPartnerRecipientRequirementsFromJson(json);

  static const toJsonFactory = _$HandlerPartnerRecipientRequirementsToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerPartnerRecipientRequirementsToJson(this);

  @JsonKey(
    name: 'conditional_fields',
    defaultValue: <HandlerPartnerRecipientFieldRequirement>[],
  )
  final List<HandlerPartnerRecipientFieldRequirement>? conditionalFields;
  @JsonKey(name: 'optional_fields', defaultValue: <String>[])
  final List<String>? optionalFields;
  @JsonKey(name: 'provider')
  final String? provider;
  @JsonKey(name: 'required_fields', defaultValue: <String>[])
  final List<String>? requiredFields;
  static const fromJsonFactory = _$HandlerPartnerRecipientRequirementsFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerRecipientRequirements &&
            (identical(other.conditionalFields, conditionalFields) ||
                const DeepCollectionEquality().equals(
                  other.conditionalFields,
                  conditionalFields,
                )) &&
            (identical(other.optionalFields, optionalFields) ||
                const DeepCollectionEquality().equals(
                  other.optionalFields,
                  optionalFields,
                )) &&
            (identical(other.provider, provider) ||
                const DeepCollectionEquality().equals(
                  other.provider,
                  provider,
                )) &&
            (identical(other.requiredFields, requiredFields) ||
                const DeepCollectionEquality().equals(
                  other.requiredFields,
                  requiredFields,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(conditionalFields) ^
      const DeepCollectionEquality().hash(optionalFields) ^
      const DeepCollectionEquality().hash(provider) ^
      const DeepCollectionEquality().hash(requiredFields) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerRecipientRequirementsExtension
    on HandlerPartnerRecipientRequirements {
  HandlerPartnerRecipientRequirements copyWith({
    List<HandlerPartnerRecipientFieldRequirement>? conditionalFields,
    List<String>? optionalFields,
    String? provider,
    List<String>? requiredFields,
  }) {
    return HandlerPartnerRecipientRequirements(
      conditionalFields: conditionalFields ?? this.conditionalFields,
      optionalFields: optionalFields ?? this.optionalFields,
      provider: provider ?? this.provider,
      requiredFields: requiredFields ?? this.requiredFields,
    );
  }

  HandlerPartnerRecipientRequirements copyWithWrapped({
    Wrapped<List<HandlerPartnerRecipientFieldRequirement>?>? conditionalFields,
    Wrapped<List<String>?>? optionalFields,
    Wrapped<String?>? provider,
    Wrapped<List<String>?>? requiredFields,
  }) {
    return HandlerPartnerRecipientRequirements(
      conditionalFields: (conditionalFields != null
          ? conditionalFields.value
          : this.conditionalFields),
      optionalFields: (optionalFields != null
          ? optionalFields.value
          : this.optionalFields),
      provider: (provider != null ? provider.value : this.provider),
      requiredFields: (requiredFields != null
          ? requiredFields.value
          : this.requiredFields),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerUploadResponse {
  const HandlerPartnerUploadResponse({this.url});

  factory HandlerPartnerUploadResponse.fromJson(Map<String, dynamic> json) =>
      _$HandlerPartnerUploadResponseFromJson(json);

  static const toJsonFactory = _$HandlerPartnerUploadResponseToJson;
  Map<String, dynamic> toJson() => _$HandlerPartnerUploadResponseToJson(this);

  @JsonKey(name: 'url')
  final String? url;
  static const fromJsonFactory = _$HandlerPartnerUploadResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerUploadResponse &&
            (identical(other.url, url) ||
                const DeepCollectionEquality().equals(other.url, url)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(url) ^ runtimeType.hashCode;
}

extension $HandlerPartnerUploadResponseExtension
    on HandlerPartnerUploadResponse {
  HandlerPartnerUploadResponse copyWith({String? url}) {
    return HandlerPartnerUploadResponse(url: url ?? this.url);
  }

  HandlerPartnerUploadResponse copyWithWrapped({Wrapped<String?>? url}) {
    return HandlerPartnerUploadResponse(
      url: (url != null ? url.value : this.url),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerWaterOrderBrief {
  const HandlerPartnerWaterOrderBrief({
    this.actualVolumeMl,
    this.completedAt,
    this.orderNo,
    this.profitAmountCents,
    this.totalCents,
    this.waterType,
  });

  factory HandlerPartnerWaterOrderBrief.fromJson(Map<String, dynamic> json) =>
      _$HandlerPartnerWaterOrderBriefFromJson(json);

  static const toJsonFactory = _$HandlerPartnerWaterOrderBriefToJson;
  Map<String, dynamic> toJson() => _$HandlerPartnerWaterOrderBriefToJson(this);

  @JsonKey(name: 'actual_volume_ml')
  final int? actualVolumeMl;
  @JsonKey(name: 'completed_at')
  final String? completedAt;
  @JsonKey(name: 'order_no')
  final String? orderNo;
  @JsonKey(name: 'profit_amount_cents')
  final int? profitAmountCents;
  @JsonKey(name: 'total_cents')
  final int? totalCents;
  @JsonKey(name: 'water_type')
  final String? waterType;
  static const fromJsonFactory = _$HandlerPartnerWaterOrderBriefFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerWaterOrderBrief &&
            (identical(other.actualVolumeMl, actualVolumeMl) ||
                const DeepCollectionEquality().equals(
                  other.actualVolumeMl,
                  actualVolumeMl,
                )) &&
            (identical(other.completedAt, completedAt) ||
                const DeepCollectionEquality().equals(
                  other.completedAt,
                  completedAt,
                )) &&
            (identical(other.orderNo, orderNo) ||
                const DeepCollectionEquality().equals(
                  other.orderNo,
                  orderNo,
                )) &&
            (identical(other.profitAmountCents, profitAmountCents) ||
                const DeepCollectionEquality().equals(
                  other.profitAmountCents,
                  profitAmountCents,
                )) &&
            (identical(other.totalCents, totalCents) ||
                const DeepCollectionEquality().equals(
                  other.totalCents,
                  totalCents,
                )) &&
            (identical(other.waterType, waterType) ||
                const DeepCollectionEquality().equals(
                  other.waterType,
                  waterType,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(actualVolumeMl) ^
      const DeepCollectionEquality().hash(completedAt) ^
      const DeepCollectionEquality().hash(orderNo) ^
      const DeepCollectionEquality().hash(profitAmountCents) ^
      const DeepCollectionEquality().hash(totalCents) ^
      const DeepCollectionEquality().hash(waterType) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerWaterOrderBriefExtension
    on HandlerPartnerWaterOrderBrief {
  HandlerPartnerWaterOrderBrief copyWith({
    int? actualVolumeMl,
    String? completedAt,
    String? orderNo,
    int? profitAmountCents,
    int? totalCents,
    String? waterType,
  }) {
    return HandlerPartnerWaterOrderBrief(
      actualVolumeMl: actualVolumeMl ?? this.actualVolumeMl,
      completedAt: completedAt ?? this.completedAt,
      orderNo: orderNo ?? this.orderNo,
      profitAmountCents: profitAmountCents ?? this.profitAmountCents,
      totalCents: totalCents ?? this.totalCents,
      waterType: waterType ?? this.waterType,
    );
  }

  HandlerPartnerWaterOrderBrief copyWithWrapped({
    Wrapped<int?>? actualVolumeMl,
    Wrapped<String?>? completedAt,
    Wrapped<String?>? orderNo,
    Wrapped<int?>? profitAmountCents,
    Wrapped<int?>? totalCents,
    Wrapped<String?>? waterType,
  }) {
    return HandlerPartnerWaterOrderBrief(
      actualVolumeMl: (actualVolumeMl != null
          ? actualVolumeMl.value
          : this.actualVolumeMl),
      completedAt: (completedAt != null ? completedAt.value : this.completedAt),
      orderNo: (orderNo != null ? orderNo.value : this.orderNo),
      profitAmountCents: (profitAmountCents != null
          ? profitAmountCents.value
          : this.profitAmountCents),
      totalCents: (totalCents != null ? totalCents.value : this.totalCents),
      waterType: (waterType != null ? waterType.value : this.waterType),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerWithdrawalEligibilityDTO {
  const HandlerPartnerWithdrawalEligibilityDTO({this.blockers, this.eligible});

  factory HandlerPartnerWithdrawalEligibilityDTO.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerPartnerWithdrawalEligibilityDTOFromJson(json);

  static const toJsonFactory = _$HandlerPartnerWithdrawalEligibilityDTOToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerPartnerWithdrawalEligibilityDTOToJson(this);

  @JsonKey(name: 'blockers', defaultValue: <String>[])
  final List<String>? blockers;
  @JsonKey(name: 'eligible')
  final bool? eligible;
  static const fromJsonFactory =
      _$HandlerPartnerWithdrawalEligibilityDTOFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerWithdrawalEligibilityDTO &&
            (identical(other.blockers, blockers) ||
                const DeepCollectionEquality().equals(
                  other.blockers,
                  blockers,
                )) &&
            (identical(other.eligible, eligible) ||
                const DeepCollectionEquality().equals(
                  other.eligible,
                  eligible,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(blockers) ^
      const DeepCollectionEquality().hash(eligible) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerWithdrawalEligibilityDTOExtension
    on HandlerPartnerWithdrawalEligibilityDTO {
  HandlerPartnerWithdrawalEligibilityDTO copyWith({
    List<String>? blockers,
    bool? eligible,
  }) {
    return HandlerPartnerWithdrawalEligibilityDTO(
      blockers: blockers ?? this.blockers,
      eligible: eligible ?? this.eligible,
    );
  }

  HandlerPartnerWithdrawalEligibilityDTO copyWithWrapped({
    Wrapped<List<String>?>? blockers,
    Wrapped<bool?>? eligible,
  }) {
    return HandlerPartnerWithdrawalEligibilityDTO(
      blockers: (blockers != null ? blockers.value : this.blockers),
      eligible: (eligible != null ? eligible.value : this.eligible),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerWorkOrderBrief {
  const HandlerPartnerWorkOrderBrief({
    this.createdAt,
    this.id,
    this.no,
    this.problemType,
    this.status,
  });

  factory HandlerPartnerWorkOrderBrief.fromJson(Map<String, dynamic> json) =>
      _$HandlerPartnerWorkOrderBriefFromJson(json);

  static const toJsonFactory = _$HandlerPartnerWorkOrderBriefToJson;
  Map<String, dynamic> toJson() => _$HandlerPartnerWorkOrderBriefToJson(this);

  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'no')
  final String? no;
  @JsonKey(name: 'problem_type')
  final String? problemType;
  @JsonKey(name: 'status')
  final String? status;
  static const fromJsonFactory = _$HandlerPartnerWorkOrderBriefFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerWorkOrderBrief &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(
                  other.createdAt,
                  createdAt,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.no, no) ||
                const DeepCollectionEquality().equals(other.no, no)) &&
            (identical(other.problemType, problemType) ||
                const DeepCollectionEquality().equals(
                  other.problemType,
                  problemType,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(no) ^
      const DeepCollectionEquality().hash(problemType) ^
      const DeepCollectionEquality().hash(status) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerWorkOrderBriefExtension
    on HandlerPartnerWorkOrderBrief {
  HandlerPartnerWorkOrderBrief copyWith({
    String? createdAt,
    int? id,
    String? no,
    String? problemType,
    String? status,
  }) {
    return HandlerPartnerWorkOrderBrief(
      createdAt: createdAt ?? this.createdAt,
      id: id ?? this.id,
      no: no ?? this.no,
      problemType: problemType ?? this.problemType,
      status: status ?? this.status,
    );
  }

  HandlerPartnerWorkOrderBrief copyWithWrapped({
    Wrapped<String?>? createdAt,
    Wrapped<int?>? id,
    Wrapped<String?>? no,
    Wrapped<String?>? problemType,
    Wrapped<String?>? status,
  }) {
    return HandlerPartnerWorkOrderBrief(
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      id: (id != null ? id.value : this.id),
      no: (no != null ? no.value : this.no),
      problemType: (problemType != null ? problemType.value : this.problemType),
      status: (status != null ? status.value : this.status),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerWorkOrderCreateRequest {
  const HandlerPartnerWorkOrderCreateRequest({
    this.attachmentUrls,
    required this.description,
    required this.deviceId,
    required this.problemType,
  });

  factory HandlerPartnerWorkOrderCreateRequest.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerPartnerWorkOrderCreateRequestFromJson(json);

  static const toJsonFactory = _$HandlerPartnerWorkOrderCreateRequestToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerPartnerWorkOrderCreateRequestToJson(this);

  @JsonKey(name: 'attachment_urls', defaultValue: <String>[])
  final List<String>? attachmentUrls;
  @JsonKey(name: 'description')
  final String description;
  @JsonKey(name: 'device_id')
  final int deviceId;
  @JsonKey(
    name: 'problem_type',
    toJson: handlerPartnerWorkOrderCreateRequestProblemTypeToJson,
    fromJson: handlerPartnerWorkOrderCreateRequestProblemTypeFromJson,
  )
  final enums.HandlerPartnerWorkOrderCreateRequestProblemType problemType;
  static const fromJsonFactory = _$HandlerPartnerWorkOrderCreateRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerWorkOrderCreateRequest &&
            (identical(other.attachmentUrls, attachmentUrls) ||
                const DeepCollectionEquality().equals(
                  other.attachmentUrls,
                  attachmentUrls,
                )) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.deviceId, deviceId) ||
                const DeepCollectionEquality().equals(
                  other.deviceId,
                  deviceId,
                )) &&
            (identical(other.problemType, problemType) ||
                const DeepCollectionEquality().equals(
                  other.problemType,
                  problemType,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(attachmentUrls) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(deviceId) ^
      const DeepCollectionEquality().hash(problemType) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerWorkOrderCreateRequestExtension
    on HandlerPartnerWorkOrderCreateRequest {
  HandlerPartnerWorkOrderCreateRequest copyWith({
    List<String>? attachmentUrls,
    String? description,
    int? deviceId,
    enums.HandlerPartnerWorkOrderCreateRequestProblemType? problemType,
  }) {
    return HandlerPartnerWorkOrderCreateRequest(
      attachmentUrls: attachmentUrls ?? this.attachmentUrls,
      description: description ?? this.description,
      deviceId: deviceId ?? this.deviceId,
      problemType: problemType ?? this.problemType,
    );
  }

  HandlerPartnerWorkOrderCreateRequest copyWithWrapped({
    Wrapped<List<String>?>? attachmentUrls,
    Wrapped<String>? description,
    Wrapped<int>? deviceId,
    Wrapped<enums.HandlerPartnerWorkOrderCreateRequestProblemType>? problemType,
  }) {
    return HandlerPartnerWorkOrderCreateRequest(
      attachmentUrls: (attachmentUrls != null
          ? attachmentUrls.value
          : this.attachmentUrls),
      description: (description != null ? description.value : this.description),
      deviceId: (deviceId != null ? deviceId.value : this.deviceId),
      problemType: (problemType != null ? problemType.value : this.problemType),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPartnerWorkOrderListResponse {
  const HandlerPartnerWorkOrderListResponse({this.items, this.total});

  factory HandlerPartnerWorkOrderListResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerPartnerWorkOrderListResponseFromJson(json);

  static const toJsonFactory = _$HandlerPartnerWorkOrderListResponseToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerPartnerWorkOrderListResponseToJson(this);

  @JsonKey(name: 'items', defaultValue: <HandlerWorkOrderAdminSummary>[])
  final List<HandlerWorkOrderAdminSummary>? items;
  @JsonKey(name: 'total')
  final int? total;
  static const fromJsonFactory = _$HandlerPartnerWorkOrderListResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPartnerWorkOrderListResponse &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      runtimeType.hashCode;
}

extension $HandlerPartnerWorkOrderListResponseExtension
    on HandlerPartnerWorkOrderListResponse {
  HandlerPartnerWorkOrderListResponse copyWith({
    List<HandlerWorkOrderAdminSummary>? items,
    int? total,
  }) {
    return HandlerPartnerWorkOrderListResponse(
      items: items ?? this.items,
      total: total ?? this.total,
    );
  }

  HandlerPartnerWorkOrderListResponse copyWithWrapped({
    Wrapped<List<HandlerWorkOrderAdminSummary>?>? items,
    Wrapped<int?>? total,
  }) {
    return HandlerPartnerWorkOrderListResponse(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPushTokenDeleteRequest {
  const HandlerPushTokenDeleteRequest({required this.token});

  factory HandlerPushTokenDeleteRequest.fromJson(Map<String, dynamic> json) =>
      _$HandlerPushTokenDeleteRequestFromJson(json);

  static const toJsonFactory = _$HandlerPushTokenDeleteRequestToJson;
  Map<String, dynamic> toJson() => _$HandlerPushTokenDeleteRequestToJson(this);

  @JsonKey(name: 'token')
  final String token;
  static const fromJsonFactory = _$HandlerPushTokenDeleteRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPushTokenDeleteRequest &&
            (identical(other.token, token) ||
                const DeepCollectionEquality().equals(other.token, token)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(token) ^ runtimeType.hashCode;
}

extension $HandlerPushTokenDeleteRequestExtension
    on HandlerPushTokenDeleteRequest {
  HandlerPushTokenDeleteRequest copyWith({String? token}) {
    return HandlerPushTokenDeleteRequest(token: token ?? this.token);
  }

  HandlerPushTokenDeleteRequest copyWithWrapped({Wrapped<String>? token}) {
    return HandlerPushTokenDeleteRequest(
      token: (token != null ? token.value : this.token),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerPushTokenSaveRequest {
  const HandlerPushTokenSaveRequest({
    this.appVersion,
    required this.locale,
    required this.platform,
    required this.token,
  });

  factory HandlerPushTokenSaveRequest.fromJson(Map<String, dynamic> json) =>
      _$HandlerPushTokenSaveRequestFromJson(json);

  static const toJsonFactory = _$HandlerPushTokenSaveRequestToJson;
  Map<String, dynamic> toJson() => _$HandlerPushTokenSaveRequestToJson(this);

  @JsonKey(name: 'app_version')
  final String? appVersion;
  @JsonKey(
    name: 'locale',
    toJson: handlerPushTokenSaveRequestLocaleToJson,
    fromJson: handlerPushTokenSaveRequestLocaleFromJson,
  )
  final enums.HandlerPushTokenSaveRequestLocale locale;
  @JsonKey(
    name: 'platform',
    toJson: handlerPushTokenSaveRequestPlatformToJson,
    fromJson: handlerPushTokenSaveRequestPlatformFromJson,
  )
  final enums.HandlerPushTokenSaveRequestPlatform platform;
  @JsonKey(name: 'token')
  final String token;
  static const fromJsonFactory = _$HandlerPushTokenSaveRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerPushTokenSaveRequest &&
            (identical(other.appVersion, appVersion) ||
                const DeepCollectionEquality().equals(
                  other.appVersion,
                  appVersion,
                )) &&
            (identical(other.locale, locale) ||
                const DeepCollectionEquality().equals(other.locale, locale)) &&
            (identical(other.platform, platform) ||
                const DeepCollectionEquality().equals(
                  other.platform,
                  platform,
                )) &&
            (identical(other.token, token) ||
                const DeepCollectionEquality().equals(other.token, token)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(appVersion) ^
      const DeepCollectionEquality().hash(locale) ^
      const DeepCollectionEquality().hash(platform) ^
      const DeepCollectionEquality().hash(token) ^
      runtimeType.hashCode;
}

extension $HandlerPushTokenSaveRequestExtension on HandlerPushTokenSaveRequest {
  HandlerPushTokenSaveRequest copyWith({
    String? appVersion,
    enums.HandlerPushTokenSaveRequestLocale? locale,
    enums.HandlerPushTokenSaveRequestPlatform? platform,
    String? token,
  }) {
    return HandlerPushTokenSaveRequest(
      appVersion: appVersion ?? this.appVersion,
      locale: locale ?? this.locale,
      platform: platform ?? this.platform,
      token: token ?? this.token,
    );
  }

  HandlerPushTokenSaveRequest copyWithWrapped({
    Wrapped<String?>? appVersion,
    Wrapped<enums.HandlerPushTokenSaveRequestLocale>? locale,
    Wrapped<enums.HandlerPushTokenSaveRequestPlatform>? platform,
    Wrapped<String>? token,
  }) {
    return HandlerPushTokenSaveRequest(
      appVersion: (appVersion != null ? appVersion.value : this.appVersion),
      locale: (locale != null ? locale.value : this.locale),
      platform: (platform != null ? platform.value : this.platform),
      token: (token != null ? token.value : this.token),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerRechargePaymentSessionResponse {
  const HandlerRechargePaymentSessionResponse({
    this.amount,
    this.clientSecret,
    this.countryCode,
    this.currency,
    this.paymentIntentId,
    this.paymentMethods,
    this.provider,
  });

  factory HandlerRechargePaymentSessionResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerRechargePaymentSessionResponseFromJson(json);

  static const toJsonFactory = _$HandlerRechargePaymentSessionResponseToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerRechargePaymentSessionResponseToJson(this);

  @JsonKey(name: 'amount')
  final double? amount;
  @JsonKey(name: 'client_secret')
  final String? clientSecret;
  @JsonKey(name: 'country_code')
  final String? countryCode;
  @JsonKey(name: 'currency')
  final String? currency;
  @JsonKey(name: 'payment_intent_id')
  final String? paymentIntentId;
  @JsonKey(name: 'payment_methods', defaultValue: <String>[])
  final List<String>? paymentMethods;
  @JsonKey(
    name: 'provider',
    toJson: handlerRechargePaymentSessionResponseProviderNullableToJson,
    fromJson: handlerRechargePaymentSessionResponseProviderNullableFromJson,
  )
  final enums.HandlerRechargePaymentSessionResponseProvider? provider;
  static const fromJsonFactory =
      _$HandlerRechargePaymentSessionResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerRechargePaymentSessionResponse &&
            (identical(other.amount, amount) ||
                const DeepCollectionEquality().equals(other.amount, amount)) &&
            (identical(other.clientSecret, clientSecret) ||
                const DeepCollectionEquality().equals(
                  other.clientSecret,
                  clientSecret,
                )) &&
            (identical(other.countryCode, countryCode) ||
                const DeepCollectionEquality().equals(
                  other.countryCode,
                  countryCode,
                )) &&
            (identical(other.currency, currency) ||
                const DeepCollectionEquality().equals(
                  other.currency,
                  currency,
                )) &&
            (identical(other.paymentIntentId, paymentIntentId) ||
                const DeepCollectionEquality().equals(
                  other.paymentIntentId,
                  paymentIntentId,
                )) &&
            (identical(other.paymentMethods, paymentMethods) ||
                const DeepCollectionEquality().equals(
                  other.paymentMethods,
                  paymentMethods,
                )) &&
            (identical(other.provider, provider) ||
                const DeepCollectionEquality().equals(
                  other.provider,
                  provider,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(amount) ^
      const DeepCollectionEquality().hash(clientSecret) ^
      const DeepCollectionEquality().hash(countryCode) ^
      const DeepCollectionEquality().hash(currency) ^
      const DeepCollectionEquality().hash(paymentIntentId) ^
      const DeepCollectionEquality().hash(paymentMethods) ^
      const DeepCollectionEquality().hash(provider) ^
      runtimeType.hashCode;
}

extension $HandlerRechargePaymentSessionResponseExtension
    on HandlerRechargePaymentSessionResponse {
  HandlerRechargePaymentSessionResponse copyWith({
    double? amount,
    String? clientSecret,
    String? countryCode,
    String? currency,
    String? paymentIntentId,
    List<String>? paymentMethods,
    enums.HandlerRechargePaymentSessionResponseProvider? provider,
  }) {
    return HandlerRechargePaymentSessionResponse(
      amount: amount ?? this.amount,
      clientSecret: clientSecret ?? this.clientSecret,
      countryCode: countryCode ?? this.countryCode,
      currency: currency ?? this.currency,
      paymentIntentId: paymentIntentId ?? this.paymentIntentId,
      paymentMethods: paymentMethods ?? this.paymentMethods,
      provider: provider ?? this.provider,
    );
  }

  HandlerRechargePaymentSessionResponse copyWithWrapped({
    Wrapped<double?>? amount,
    Wrapped<String?>? clientSecret,
    Wrapped<String?>? countryCode,
    Wrapped<String?>? currency,
    Wrapped<String?>? paymentIntentId,
    Wrapped<List<String>?>? paymentMethods,
    Wrapped<enums.HandlerRechargePaymentSessionResponseProvider?>? provider,
  }) {
    return HandlerRechargePaymentSessionResponse(
      amount: (amount != null ? amount.value : this.amount),
      clientSecret: (clientSecret != null
          ? clientSecret.value
          : this.clientSecret),
      countryCode: (countryCode != null ? countryCode.value : this.countryCode),
      currency: (currency != null ? currency.value : this.currency),
      paymentIntentId: (paymentIntentId != null
          ? paymentIntentId.value
          : this.paymentIntentId),
      paymentMethods: (paymentMethods != null
          ? paymentMethods.value
          : this.paymentMethods),
      provider: (provider != null ? provider.value : this.provider),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerRegionPathNode {
  const HandlerRegionPathNode({
    this.code,
    this.id,
    this.level,
    this.name,
    this.nameEn,
    this.nameTh,
  });

  factory HandlerRegionPathNode.fromJson(Map<String, dynamic> json) =>
      _$HandlerRegionPathNodeFromJson(json);

  static const toJsonFactory = _$HandlerRegionPathNodeToJson;
  Map<String, dynamic> toJson() => _$HandlerRegionPathNodeToJson(this);

  @JsonKey(name: 'code')
  final String? code;
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'level')
  final String? level;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'name_en')
  final String? nameEn;
  @JsonKey(name: 'name_th')
  final String? nameTh;
  static const fromJsonFactory = _$HandlerRegionPathNodeFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerRegionPathNode &&
            (identical(other.code, code) ||
                const DeepCollectionEquality().equals(other.code, code)) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.level, level) ||
                const DeepCollectionEquality().equals(other.level, level)) &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.nameEn, nameEn) ||
                const DeepCollectionEquality().equals(other.nameEn, nameEn)) &&
            (identical(other.nameTh, nameTh) ||
                const DeepCollectionEquality().equals(other.nameTh, nameTh)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(code) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(level) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(nameEn) ^
      const DeepCollectionEquality().hash(nameTh) ^
      runtimeType.hashCode;
}

extension $HandlerRegionPathNodeExtension on HandlerRegionPathNode {
  HandlerRegionPathNode copyWith({
    String? code,
    int? id,
    String? level,
    String? name,
    String? nameEn,
    String? nameTh,
  }) {
    return HandlerRegionPathNode(
      code: code ?? this.code,
      id: id ?? this.id,
      level: level ?? this.level,
      name: name ?? this.name,
      nameEn: nameEn ?? this.nameEn,
      nameTh: nameTh ?? this.nameTh,
    );
  }

  HandlerRegionPathNode copyWithWrapped({
    Wrapped<String?>? code,
    Wrapped<int?>? id,
    Wrapped<String?>? level,
    Wrapped<String?>? name,
    Wrapped<String?>? nameEn,
    Wrapped<String?>? nameTh,
  }) {
    return HandlerRegionPathNode(
      code: (code != null ? code.value : this.code),
      id: (id != null ? id.value : this.id),
      level: (level != null ? level.value : this.level),
      name: (name != null ? name.value : this.name),
      nameEn: (nameEn != null ? nameEn.value : this.nameEn),
      nameTh: (nameTh != null ? nameTh.value : this.nameTh),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerRegionPathResponse {
  const HandlerRegionPathResponse({this.district, this.province});

  factory HandlerRegionPathResponse.fromJson(Map<String, dynamic> json) =>
      _$HandlerRegionPathResponseFromJson(json);

  static const toJsonFactory = _$HandlerRegionPathResponseToJson;
  Map<String, dynamic> toJson() => _$HandlerRegionPathResponseToJson(this);

  @JsonKey(name: 'district')
  final HandlerRegionPathNode? district;
  @JsonKey(name: 'province')
  final HandlerRegionPathNode? province;
  static const fromJsonFactory = _$HandlerRegionPathResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerRegionPathResponse &&
            (identical(other.district, district) ||
                const DeepCollectionEquality().equals(
                  other.district,
                  district,
                )) &&
            (identical(other.province, province) ||
                const DeepCollectionEquality().equals(
                  other.province,
                  province,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(district) ^
      const DeepCollectionEquality().hash(province) ^
      runtimeType.hashCode;
}

extension $HandlerRegionPathResponseExtension on HandlerRegionPathResponse {
  HandlerRegionPathResponse copyWith({
    HandlerRegionPathNode? district,
    HandlerRegionPathNode? province,
  }) {
    return HandlerRegionPathResponse(
      district: district ?? this.district,
      province: province ?? this.province,
    );
  }

  HandlerRegionPathResponse copyWithWrapped({
    Wrapped<HandlerRegionPathNode?>? district,
    Wrapped<HandlerRegionPathNode?>? province,
  }) {
    return HandlerRegionPathResponse(
      district: (district != null ? district.value : this.district),
      province: (province != null ? province.value : this.province),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerWithdrawalAdminDetailResponse {
  const HandlerWithdrawalAdminDetailResponse({
    this.adjustReason,
    this.appliedAmountCents,
    this.appliedAt,
    this.approvalCapCents,
    this.approvedAmountCents,
    this.approvedAt,
    this.attempts,
    this.bills,
    this.events,
    this.failedAt,
    this.id,
    this.minWithdrawCents,
    this.no,
    this.paidAt,
    this.partnerCode,
    this.partnerId,
    this.partnerName,
    this.partnerType,
    this.payAmountCents,
    this.payoutReadiness,
    this.payoutSnapshot,
    this.providerTransferNo,
    this.rejectReason,
    this.status,
  });

  factory HandlerWithdrawalAdminDetailResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerWithdrawalAdminDetailResponseFromJson(json);

  static const toJsonFactory = _$HandlerWithdrawalAdminDetailResponseToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerWithdrawalAdminDetailResponseToJson(this);

  @JsonKey(name: 'adjust_reason')
  final String? adjustReason;
  @JsonKey(name: 'applied_amount_cents')
  final int? appliedAmountCents;
  @JsonKey(name: 'applied_at')
  final String? appliedAt;
  @JsonKey(name: 'approval_cap_cents')
  final int? approvalCapCents;
  @JsonKey(name: 'approved_amount_cents')
  final int? approvedAmountCents;
  @JsonKey(name: 'approved_at')
  final String? approvedAt;
  @JsonKey(name: 'attempts', defaultValue: <HandlerWithdrawalAttemptItem>[])
  final List<HandlerWithdrawalAttemptItem>? attempts;
  @JsonKey(name: 'bills', defaultValue: <HandlerWithdrawalBillItem>[])
  final List<HandlerWithdrawalBillItem>? bills;
  @JsonKey(name: 'events', defaultValue: <HandlerWithdrawalEventItem>[])
  final List<HandlerWithdrawalEventItem>? events;
  @JsonKey(name: 'failed_at')
  final String? failedAt;
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'min_withdraw_cents')
  final int? minWithdrawCents;
  @JsonKey(name: 'no')
  final String? no;
  @JsonKey(name: 'paid_at')
  final String? paidAt;
  @JsonKey(name: 'partner_code')
  final String? partnerCode;
  @JsonKey(name: 'partner_id')
  final int? partnerId;
  @JsonKey(name: 'partner_name')
  final String? partnerName;
  @JsonKey(name: 'partner_type')
  final String? partnerType;
  @JsonKey(name: 'pay_amount_cents')
  final int? payAmountCents;
  @JsonKey(name: 'payout_readiness')
  final HandlerWithdrawalReadinessDTO? payoutReadiness;
  @JsonKey(name: 'payout_snapshot')
  final Map<String, dynamic>? payoutSnapshot;
  @JsonKey(name: 'provider_transfer_no')
  final String? providerTransferNo;
  @JsonKey(name: 'reject_reason')
  final String? rejectReason;
  @JsonKey(name: 'status')
  final String? status;
  static const fromJsonFactory = _$HandlerWithdrawalAdminDetailResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerWithdrawalAdminDetailResponse &&
            (identical(other.adjustReason, adjustReason) ||
                const DeepCollectionEquality().equals(
                  other.adjustReason,
                  adjustReason,
                )) &&
            (identical(other.appliedAmountCents, appliedAmountCents) ||
                const DeepCollectionEquality().equals(
                  other.appliedAmountCents,
                  appliedAmountCents,
                )) &&
            (identical(other.appliedAt, appliedAt) ||
                const DeepCollectionEquality().equals(
                  other.appliedAt,
                  appliedAt,
                )) &&
            (identical(other.approvalCapCents, approvalCapCents) ||
                const DeepCollectionEquality().equals(
                  other.approvalCapCents,
                  approvalCapCents,
                )) &&
            (identical(other.approvedAmountCents, approvedAmountCents) ||
                const DeepCollectionEquality().equals(
                  other.approvedAmountCents,
                  approvedAmountCents,
                )) &&
            (identical(other.approvedAt, approvedAt) ||
                const DeepCollectionEquality().equals(
                  other.approvedAt,
                  approvedAt,
                )) &&
            (identical(other.attempts, attempts) ||
                const DeepCollectionEquality().equals(
                  other.attempts,
                  attempts,
                )) &&
            (identical(other.bills, bills) ||
                const DeepCollectionEquality().equals(other.bills, bills)) &&
            (identical(other.events, events) ||
                const DeepCollectionEquality().equals(other.events, events)) &&
            (identical(other.failedAt, failedAt) ||
                const DeepCollectionEquality().equals(
                  other.failedAt,
                  failedAt,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.minWithdrawCents, minWithdrawCents) ||
                const DeepCollectionEquality().equals(
                  other.minWithdrawCents,
                  minWithdrawCents,
                )) &&
            (identical(other.no, no) ||
                const DeepCollectionEquality().equals(other.no, no)) &&
            (identical(other.paidAt, paidAt) ||
                const DeepCollectionEquality().equals(other.paidAt, paidAt)) &&
            (identical(other.partnerCode, partnerCode) ||
                const DeepCollectionEquality().equals(
                  other.partnerCode,
                  partnerCode,
                )) &&
            (identical(other.partnerId, partnerId) ||
                const DeepCollectionEquality().equals(
                  other.partnerId,
                  partnerId,
                )) &&
            (identical(other.partnerName, partnerName) ||
                const DeepCollectionEquality().equals(
                  other.partnerName,
                  partnerName,
                )) &&
            (identical(other.partnerType, partnerType) ||
                const DeepCollectionEquality().equals(
                  other.partnerType,
                  partnerType,
                )) &&
            (identical(other.payAmountCents, payAmountCents) ||
                const DeepCollectionEquality().equals(
                  other.payAmountCents,
                  payAmountCents,
                )) &&
            (identical(other.payoutReadiness, payoutReadiness) ||
                const DeepCollectionEquality().equals(
                  other.payoutReadiness,
                  payoutReadiness,
                )) &&
            (identical(other.payoutSnapshot, payoutSnapshot) ||
                const DeepCollectionEquality().equals(
                  other.payoutSnapshot,
                  payoutSnapshot,
                )) &&
            (identical(other.providerTransferNo, providerTransferNo) ||
                const DeepCollectionEquality().equals(
                  other.providerTransferNo,
                  providerTransferNo,
                )) &&
            (identical(other.rejectReason, rejectReason) ||
                const DeepCollectionEquality().equals(
                  other.rejectReason,
                  rejectReason,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(adjustReason) ^
      const DeepCollectionEquality().hash(appliedAmountCents) ^
      const DeepCollectionEquality().hash(appliedAt) ^
      const DeepCollectionEquality().hash(approvalCapCents) ^
      const DeepCollectionEquality().hash(approvedAmountCents) ^
      const DeepCollectionEquality().hash(approvedAt) ^
      const DeepCollectionEquality().hash(attempts) ^
      const DeepCollectionEquality().hash(bills) ^
      const DeepCollectionEquality().hash(events) ^
      const DeepCollectionEquality().hash(failedAt) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(minWithdrawCents) ^
      const DeepCollectionEquality().hash(no) ^
      const DeepCollectionEquality().hash(paidAt) ^
      const DeepCollectionEquality().hash(partnerCode) ^
      const DeepCollectionEquality().hash(partnerId) ^
      const DeepCollectionEquality().hash(partnerName) ^
      const DeepCollectionEquality().hash(partnerType) ^
      const DeepCollectionEquality().hash(payAmountCents) ^
      const DeepCollectionEquality().hash(payoutReadiness) ^
      const DeepCollectionEquality().hash(payoutSnapshot) ^
      const DeepCollectionEquality().hash(providerTransferNo) ^
      const DeepCollectionEquality().hash(rejectReason) ^
      const DeepCollectionEquality().hash(status) ^
      runtimeType.hashCode;
}

extension $HandlerWithdrawalAdminDetailResponseExtension
    on HandlerWithdrawalAdminDetailResponse {
  HandlerWithdrawalAdminDetailResponse copyWith({
    String? adjustReason,
    int? appliedAmountCents,
    String? appliedAt,
    int? approvalCapCents,
    int? approvedAmountCents,
    String? approvedAt,
    List<HandlerWithdrawalAttemptItem>? attempts,
    List<HandlerWithdrawalBillItem>? bills,
    List<HandlerWithdrawalEventItem>? events,
    String? failedAt,
    int? id,
    int? minWithdrawCents,
    String? no,
    String? paidAt,
    String? partnerCode,
    int? partnerId,
    String? partnerName,
    String? partnerType,
    int? payAmountCents,
    HandlerWithdrawalReadinessDTO? payoutReadiness,
    Map<String, dynamic>? payoutSnapshot,
    String? providerTransferNo,
    String? rejectReason,
    String? status,
  }) {
    return HandlerWithdrawalAdminDetailResponse(
      adjustReason: adjustReason ?? this.adjustReason,
      appliedAmountCents: appliedAmountCents ?? this.appliedAmountCents,
      appliedAt: appliedAt ?? this.appliedAt,
      approvalCapCents: approvalCapCents ?? this.approvalCapCents,
      approvedAmountCents: approvedAmountCents ?? this.approvedAmountCents,
      approvedAt: approvedAt ?? this.approvedAt,
      attempts: attempts ?? this.attempts,
      bills: bills ?? this.bills,
      events: events ?? this.events,
      failedAt: failedAt ?? this.failedAt,
      id: id ?? this.id,
      minWithdrawCents: minWithdrawCents ?? this.minWithdrawCents,
      no: no ?? this.no,
      paidAt: paidAt ?? this.paidAt,
      partnerCode: partnerCode ?? this.partnerCode,
      partnerId: partnerId ?? this.partnerId,
      partnerName: partnerName ?? this.partnerName,
      partnerType: partnerType ?? this.partnerType,
      payAmountCents: payAmountCents ?? this.payAmountCents,
      payoutReadiness: payoutReadiness ?? this.payoutReadiness,
      payoutSnapshot: payoutSnapshot ?? this.payoutSnapshot,
      providerTransferNo: providerTransferNo ?? this.providerTransferNo,
      rejectReason: rejectReason ?? this.rejectReason,
      status: status ?? this.status,
    );
  }

  HandlerWithdrawalAdminDetailResponse copyWithWrapped({
    Wrapped<String?>? adjustReason,
    Wrapped<int?>? appliedAmountCents,
    Wrapped<String?>? appliedAt,
    Wrapped<int?>? approvalCapCents,
    Wrapped<int?>? approvedAmountCents,
    Wrapped<String?>? approvedAt,
    Wrapped<List<HandlerWithdrawalAttemptItem>?>? attempts,
    Wrapped<List<HandlerWithdrawalBillItem>?>? bills,
    Wrapped<List<HandlerWithdrawalEventItem>?>? events,
    Wrapped<String?>? failedAt,
    Wrapped<int?>? id,
    Wrapped<int?>? minWithdrawCents,
    Wrapped<String?>? no,
    Wrapped<String?>? paidAt,
    Wrapped<String?>? partnerCode,
    Wrapped<int?>? partnerId,
    Wrapped<String?>? partnerName,
    Wrapped<String?>? partnerType,
    Wrapped<int?>? payAmountCents,
    Wrapped<HandlerWithdrawalReadinessDTO?>? payoutReadiness,
    Wrapped<Map<String, dynamic>?>? payoutSnapshot,
    Wrapped<String?>? providerTransferNo,
    Wrapped<String?>? rejectReason,
    Wrapped<String?>? status,
  }) {
    return HandlerWithdrawalAdminDetailResponse(
      adjustReason: (adjustReason != null
          ? adjustReason.value
          : this.adjustReason),
      appliedAmountCents: (appliedAmountCents != null
          ? appliedAmountCents.value
          : this.appliedAmountCents),
      appliedAt: (appliedAt != null ? appliedAt.value : this.appliedAt),
      approvalCapCents: (approvalCapCents != null
          ? approvalCapCents.value
          : this.approvalCapCents),
      approvedAmountCents: (approvedAmountCents != null
          ? approvedAmountCents.value
          : this.approvedAmountCents),
      approvedAt: (approvedAt != null ? approvedAt.value : this.approvedAt),
      attempts: (attempts != null ? attempts.value : this.attempts),
      bills: (bills != null ? bills.value : this.bills),
      events: (events != null ? events.value : this.events),
      failedAt: (failedAt != null ? failedAt.value : this.failedAt),
      id: (id != null ? id.value : this.id),
      minWithdrawCents: (minWithdrawCents != null
          ? minWithdrawCents.value
          : this.minWithdrawCents),
      no: (no != null ? no.value : this.no),
      paidAt: (paidAt != null ? paidAt.value : this.paidAt),
      partnerCode: (partnerCode != null ? partnerCode.value : this.partnerCode),
      partnerId: (partnerId != null ? partnerId.value : this.partnerId),
      partnerName: (partnerName != null ? partnerName.value : this.partnerName),
      partnerType: (partnerType != null ? partnerType.value : this.partnerType),
      payAmountCents: (payAmountCents != null
          ? payAmountCents.value
          : this.payAmountCents),
      payoutReadiness: (payoutReadiness != null
          ? payoutReadiness.value
          : this.payoutReadiness),
      payoutSnapshot: (payoutSnapshot != null
          ? payoutSnapshot.value
          : this.payoutSnapshot),
      providerTransferNo: (providerTransferNo != null
          ? providerTransferNo.value
          : this.providerTransferNo),
      rejectReason: (rejectReason != null
          ? rejectReason.value
          : this.rejectReason),
      status: (status != null ? status.value : this.status),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerWithdrawalAdminItem {
  const HandlerWithdrawalAdminItem({
    this.adjustReason,
    this.appliedAmountCents,
    this.appliedAt,
    this.approvedAmountCents,
    this.approvedAt,
    this.failedAt,
    this.id,
    this.minWithdrawCents,
    this.no,
    this.paidAt,
    this.partnerCode,
    this.partnerId,
    this.partnerName,
    this.partnerType,
    this.payAmountCents,
    this.payoutReadiness,
    this.payoutSnapshot,
    this.providerTransferNo,
    this.rejectReason,
    this.status,
  });

  factory HandlerWithdrawalAdminItem.fromJson(Map<String, dynamic> json) =>
      _$HandlerWithdrawalAdminItemFromJson(json);

  static const toJsonFactory = _$HandlerWithdrawalAdminItemToJson;
  Map<String, dynamic> toJson() => _$HandlerWithdrawalAdminItemToJson(this);

  @JsonKey(name: 'adjust_reason')
  final String? adjustReason;
  @JsonKey(name: 'applied_amount_cents')
  final int? appliedAmountCents;
  @JsonKey(name: 'applied_at')
  final String? appliedAt;
  @JsonKey(name: 'approved_amount_cents')
  final int? approvedAmountCents;
  @JsonKey(name: 'approved_at')
  final String? approvedAt;
  @JsonKey(name: 'failed_at')
  final String? failedAt;
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'min_withdraw_cents')
  final int? minWithdrawCents;
  @JsonKey(name: 'no')
  final String? no;
  @JsonKey(name: 'paid_at')
  final String? paidAt;
  @JsonKey(name: 'partner_code')
  final String? partnerCode;
  @JsonKey(name: 'partner_id')
  final int? partnerId;
  @JsonKey(name: 'partner_name')
  final String? partnerName;
  @JsonKey(name: 'partner_type')
  final String? partnerType;
  @JsonKey(name: 'pay_amount_cents')
  final int? payAmountCents;
  @JsonKey(name: 'payout_readiness')
  final HandlerWithdrawalReadinessDTO? payoutReadiness;
  @JsonKey(name: 'payout_snapshot')
  final Map<String, dynamic>? payoutSnapshot;
  @JsonKey(name: 'provider_transfer_no')
  final String? providerTransferNo;
  @JsonKey(name: 'reject_reason')
  final String? rejectReason;
  @JsonKey(name: 'status')
  final String? status;
  static const fromJsonFactory = _$HandlerWithdrawalAdminItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerWithdrawalAdminItem &&
            (identical(other.adjustReason, adjustReason) ||
                const DeepCollectionEquality().equals(
                  other.adjustReason,
                  adjustReason,
                )) &&
            (identical(other.appliedAmountCents, appliedAmountCents) ||
                const DeepCollectionEquality().equals(
                  other.appliedAmountCents,
                  appliedAmountCents,
                )) &&
            (identical(other.appliedAt, appliedAt) ||
                const DeepCollectionEquality().equals(
                  other.appliedAt,
                  appliedAt,
                )) &&
            (identical(other.approvedAmountCents, approvedAmountCents) ||
                const DeepCollectionEquality().equals(
                  other.approvedAmountCents,
                  approvedAmountCents,
                )) &&
            (identical(other.approvedAt, approvedAt) ||
                const DeepCollectionEquality().equals(
                  other.approvedAt,
                  approvedAt,
                )) &&
            (identical(other.failedAt, failedAt) ||
                const DeepCollectionEquality().equals(
                  other.failedAt,
                  failedAt,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.minWithdrawCents, minWithdrawCents) ||
                const DeepCollectionEquality().equals(
                  other.minWithdrawCents,
                  minWithdrawCents,
                )) &&
            (identical(other.no, no) ||
                const DeepCollectionEquality().equals(other.no, no)) &&
            (identical(other.paidAt, paidAt) ||
                const DeepCollectionEquality().equals(other.paidAt, paidAt)) &&
            (identical(other.partnerCode, partnerCode) ||
                const DeepCollectionEquality().equals(
                  other.partnerCode,
                  partnerCode,
                )) &&
            (identical(other.partnerId, partnerId) ||
                const DeepCollectionEquality().equals(
                  other.partnerId,
                  partnerId,
                )) &&
            (identical(other.partnerName, partnerName) ||
                const DeepCollectionEquality().equals(
                  other.partnerName,
                  partnerName,
                )) &&
            (identical(other.partnerType, partnerType) ||
                const DeepCollectionEquality().equals(
                  other.partnerType,
                  partnerType,
                )) &&
            (identical(other.payAmountCents, payAmountCents) ||
                const DeepCollectionEquality().equals(
                  other.payAmountCents,
                  payAmountCents,
                )) &&
            (identical(other.payoutReadiness, payoutReadiness) ||
                const DeepCollectionEquality().equals(
                  other.payoutReadiness,
                  payoutReadiness,
                )) &&
            (identical(other.payoutSnapshot, payoutSnapshot) ||
                const DeepCollectionEquality().equals(
                  other.payoutSnapshot,
                  payoutSnapshot,
                )) &&
            (identical(other.providerTransferNo, providerTransferNo) ||
                const DeepCollectionEquality().equals(
                  other.providerTransferNo,
                  providerTransferNo,
                )) &&
            (identical(other.rejectReason, rejectReason) ||
                const DeepCollectionEquality().equals(
                  other.rejectReason,
                  rejectReason,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(adjustReason) ^
      const DeepCollectionEquality().hash(appliedAmountCents) ^
      const DeepCollectionEquality().hash(appliedAt) ^
      const DeepCollectionEquality().hash(approvedAmountCents) ^
      const DeepCollectionEquality().hash(approvedAt) ^
      const DeepCollectionEquality().hash(failedAt) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(minWithdrawCents) ^
      const DeepCollectionEquality().hash(no) ^
      const DeepCollectionEquality().hash(paidAt) ^
      const DeepCollectionEquality().hash(partnerCode) ^
      const DeepCollectionEquality().hash(partnerId) ^
      const DeepCollectionEquality().hash(partnerName) ^
      const DeepCollectionEquality().hash(partnerType) ^
      const DeepCollectionEquality().hash(payAmountCents) ^
      const DeepCollectionEquality().hash(payoutReadiness) ^
      const DeepCollectionEquality().hash(payoutSnapshot) ^
      const DeepCollectionEquality().hash(providerTransferNo) ^
      const DeepCollectionEquality().hash(rejectReason) ^
      const DeepCollectionEquality().hash(status) ^
      runtimeType.hashCode;
}

extension $HandlerWithdrawalAdminItemExtension on HandlerWithdrawalAdminItem {
  HandlerWithdrawalAdminItem copyWith({
    String? adjustReason,
    int? appliedAmountCents,
    String? appliedAt,
    int? approvedAmountCents,
    String? approvedAt,
    String? failedAt,
    int? id,
    int? minWithdrawCents,
    String? no,
    String? paidAt,
    String? partnerCode,
    int? partnerId,
    String? partnerName,
    String? partnerType,
    int? payAmountCents,
    HandlerWithdrawalReadinessDTO? payoutReadiness,
    Map<String, dynamic>? payoutSnapshot,
    String? providerTransferNo,
    String? rejectReason,
    String? status,
  }) {
    return HandlerWithdrawalAdminItem(
      adjustReason: adjustReason ?? this.adjustReason,
      appliedAmountCents: appliedAmountCents ?? this.appliedAmountCents,
      appliedAt: appliedAt ?? this.appliedAt,
      approvedAmountCents: approvedAmountCents ?? this.approvedAmountCents,
      approvedAt: approvedAt ?? this.approvedAt,
      failedAt: failedAt ?? this.failedAt,
      id: id ?? this.id,
      minWithdrawCents: minWithdrawCents ?? this.minWithdrawCents,
      no: no ?? this.no,
      paidAt: paidAt ?? this.paidAt,
      partnerCode: partnerCode ?? this.partnerCode,
      partnerId: partnerId ?? this.partnerId,
      partnerName: partnerName ?? this.partnerName,
      partnerType: partnerType ?? this.partnerType,
      payAmountCents: payAmountCents ?? this.payAmountCents,
      payoutReadiness: payoutReadiness ?? this.payoutReadiness,
      payoutSnapshot: payoutSnapshot ?? this.payoutSnapshot,
      providerTransferNo: providerTransferNo ?? this.providerTransferNo,
      rejectReason: rejectReason ?? this.rejectReason,
      status: status ?? this.status,
    );
  }

  HandlerWithdrawalAdminItem copyWithWrapped({
    Wrapped<String?>? adjustReason,
    Wrapped<int?>? appliedAmountCents,
    Wrapped<String?>? appliedAt,
    Wrapped<int?>? approvedAmountCents,
    Wrapped<String?>? approvedAt,
    Wrapped<String?>? failedAt,
    Wrapped<int?>? id,
    Wrapped<int?>? minWithdrawCents,
    Wrapped<String?>? no,
    Wrapped<String?>? paidAt,
    Wrapped<String?>? partnerCode,
    Wrapped<int?>? partnerId,
    Wrapped<String?>? partnerName,
    Wrapped<String?>? partnerType,
    Wrapped<int?>? payAmountCents,
    Wrapped<HandlerWithdrawalReadinessDTO?>? payoutReadiness,
    Wrapped<Map<String, dynamic>?>? payoutSnapshot,
    Wrapped<String?>? providerTransferNo,
    Wrapped<String?>? rejectReason,
    Wrapped<String?>? status,
  }) {
    return HandlerWithdrawalAdminItem(
      adjustReason: (adjustReason != null
          ? adjustReason.value
          : this.adjustReason),
      appliedAmountCents: (appliedAmountCents != null
          ? appliedAmountCents.value
          : this.appliedAmountCents),
      appliedAt: (appliedAt != null ? appliedAt.value : this.appliedAt),
      approvedAmountCents: (approvedAmountCents != null
          ? approvedAmountCents.value
          : this.approvedAmountCents),
      approvedAt: (approvedAt != null ? approvedAt.value : this.approvedAt),
      failedAt: (failedAt != null ? failedAt.value : this.failedAt),
      id: (id != null ? id.value : this.id),
      minWithdrawCents: (minWithdrawCents != null
          ? minWithdrawCents.value
          : this.minWithdrawCents),
      no: (no != null ? no.value : this.no),
      paidAt: (paidAt != null ? paidAt.value : this.paidAt),
      partnerCode: (partnerCode != null ? partnerCode.value : this.partnerCode),
      partnerId: (partnerId != null ? partnerId.value : this.partnerId),
      partnerName: (partnerName != null ? partnerName.value : this.partnerName),
      partnerType: (partnerType != null ? partnerType.value : this.partnerType),
      payAmountCents: (payAmountCents != null
          ? payAmountCents.value
          : this.payAmountCents),
      payoutReadiness: (payoutReadiness != null
          ? payoutReadiness.value
          : this.payoutReadiness),
      payoutSnapshot: (payoutSnapshot != null
          ? payoutSnapshot.value
          : this.payoutSnapshot),
      providerTransferNo: (providerTransferNo != null
          ? providerTransferNo.value
          : this.providerTransferNo),
      rejectReason: (rejectReason != null
          ? rejectReason.value
          : this.rejectReason),
      status: (status != null ? status.value : this.status),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerWithdrawalAdminListResponse {
  const HandlerWithdrawalAdminListResponse({this.items, this.total});

  factory HandlerWithdrawalAdminListResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerWithdrawalAdminListResponseFromJson(json);

  static const toJsonFactory = _$HandlerWithdrawalAdminListResponseToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerWithdrawalAdminListResponseToJson(this);

  @JsonKey(name: 'items', defaultValue: <HandlerWithdrawalAdminItem>[])
  final List<HandlerWithdrawalAdminItem>? items;
  @JsonKey(name: 'total')
  final int? total;
  static const fromJsonFactory = _$HandlerWithdrawalAdminListResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerWithdrawalAdminListResponse &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      runtimeType.hashCode;
}

extension $HandlerWithdrawalAdminListResponseExtension
    on HandlerWithdrawalAdminListResponse {
  HandlerWithdrawalAdminListResponse copyWith({
    List<HandlerWithdrawalAdminItem>? items,
    int? total,
  }) {
    return HandlerWithdrawalAdminListResponse(
      items: items ?? this.items,
      total: total ?? this.total,
    );
  }

  HandlerWithdrawalAdminListResponse copyWithWrapped({
    Wrapped<List<HandlerWithdrawalAdminItem>?>? items,
    Wrapped<int?>? total,
  }) {
    return HandlerWithdrawalAdminListResponse(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerWithdrawalAttemptItem {
  const HandlerWithdrawalAttemptItem({
    this.amountCents,
    this.attemptNo,
    this.createdAt,
    this.failureReason,
    this.id,
    this.idempotencyKey,
    this.provider,
    this.providerTransferNo,
    this.status,
  });

  factory HandlerWithdrawalAttemptItem.fromJson(Map<String, dynamic> json) =>
      _$HandlerWithdrawalAttemptItemFromJson(json);

  static const toJsonFactory = _$HandlerWithdrawalAttemptItemToJson;
  Map<String, dynamic> toJson() => _$HandlerWithdrawalAttemptItemToJson(this);

  @JsonKey(name: 'amount_cents')
  final int? amountCents;
  @JsonKey(name: 'attempt_no')
  final int? attemptNo;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'failure_reason')
  final String? failureReason;
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'idempotency_key')
  final String? idempotencyKey;
  @JsonKey(name: 'provider')
  final String? provider;
  @JsonKey(name: 'provider_transfer_no')
  final String? providerTransferNo;
  @JsonKey(name: 'status')
  final String? status;
  static const fromJsonFactory = _$HandlerWithdrawalAttemptItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerWithdrawalAttemptItem &&
            (identical(other.amountCents, amountCents) ||
                const DeepCollectionEquality().equals(
                  other.amountCents,
                  amountCents,
                )) &&
            (identical(other.attemptNo, attemptNo) ||
                const DeepCollectionEquality().equals(
                  other.attemptNo,
                  attemptNo,
                )) &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(
                  other.createdAt,
                  createdAt,
                )) &&
            (identical(other.failureReason, failureReason) ||
                const DeepCollectionEquality().equals(
                  other.failureReason,
                  failureReason,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.idempotencyKey, idempotencyKey) ||
                const DeepCollectionEquality().equals(
                  other.idempotencyKey,
                  idempotencyKey,
                )) &&
            (identical(other.provider, provider) ||
                const DeepCollectionEquality().equals(
                  other.provider,
                  provider,
                )) &&
            (identical(other.providerTransferNo, providerTransferNo) ||
                const DeepCollectionEquality().equals(
                  other.providerTransferNo,
                  providerTransferNo,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(amountCents) ^
      const DeepCollectionEquality().hash(attemptNo) ^
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(failureReason) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(idempotencyKey) ^
      const DeepCollectionEquality().hash(provider) ^
      const DeepCollectionEquality().hash(providerTransferNo) ^
      const DeepCollectionEquality().hash(status) ^
      runtimeType.hashCode;
}

extension $HandlerWithdrawalAttemptItemExtension
    on HandlerWithdrawalAttemptItem {
  HandlerWithdrawalAttemptItem copyWith({
    int? amountCents,
    int? attemptNo,
    String? createdAt,
    String? failureReason,
    int? id,
    String? idempotencyKey,
    String? provider,
    String? providerTransferNo,
    String? status,
  }) {
    return HandlerWithdrawalAttemptItem(
      amountCents: amountCents ?? this.amountCents,
      attemptNo: attemptNo ?? this.attemptNo,
      createdAt: createdAt ?? this.createdAt,
      failureReason: failureReason ?? this.failureReason,
      id: id ?? this.id,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      provider: provider ?? this.provider,
      providerTransferNo: providerTransferNo ?? this.providerTransferNo,
      status: status ?? this.status,
    );
  }

  HandlerWithdrawalAttemptItem copyWithWrapped({
    Wrapped<int?>? amountCents,
    Wrapped<int?>? attemptNo,
    Wrapped<String?>? createdAt,
    Wrapped<String?>? failureReason,
    Wrapped<int?>? id,
    Wrapped<String?>? idempotencyKey,
    Wrapped<String?>? provider,
    Wrapped<String?>? providerTransferNo,
    Wrapped<String?>? status,
  }) {
    return HandlerWithdrawalAttemptItem(
      amountCents: (amountCents != null ? amountCents.value : this.amountCents),
      attemptNo: (attemptNo != null ? attemptNo.value : this.attemptNo),
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      failureReason: (failureReason != null
          ? failureReason.value
          : this.failureReason),
      id: (id != null ? id.value : this.id),
      idempotencyKey: (idempotencyKey != null
          ? idempotencyKey.value
          : this.idempotencyKey),
      provider: (provider != null ? provider.value : this.provider),
      providerTransferNo: (providerTransferNo != null
          ? providerTransferNo.value
          : this.providerTransferNo),
      status: (status != null ? status.value : this.status),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerWithdrawalBillItem {
  const HandlerWithdrawalBillItem({
    this.amountCents,
    this.billNo,
    this.businessDate,
    this.mineralVolumeMl,
    this.orderCount,
    this.pureVolumeMl,
  });

  factory HandlerWithdrawalBillItem.fromJson(Map<String, dynamic> json) =>
      _$HandlerWithdrawalBillItemFromJson(json);

  static const toJsonFactory = _$HandlerWithdrawalBillItemToJson;
  Map<String, dynamic> toJson() => _$HandlerWithdrawalBillItemToJson(this);

  @JsonKey(name: 'amount_cents')
  final int? amountCents;
  @JsonKey(name: 'bill_no')
  final String? billNo;
  @JsonKey(name: 'business_date')
  final String? businessDate;
  @JsonKey(name: 'mineral_volume_ml')
  final int? mineralVolumeMl;
  @JsonKey(name: 'order_count')
  final int? orderCount;
  @JsonKey(name: 'pure_volume_ml')
  final int? pureVolumeMl;
  static const fromJsonFactory = _$HandlerWithdrawalBillItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerWithdrawalBillItem &&
            (identical(other.amountCents, amountCents) ||
                const DeepCollectionEquality().equals(
                  other.amountCents,
                  amountCents,
                )) &&
            (identical(other.billNo, billNo) ||
                const DeepCollectionEquality().equals(other.billNo, billNo)) &&
            (identical(other.businessDate, businessDate) ||
                const DeepCollectionEquality().equals(
                  other.businessDate,
                  businessDate,
                )) &&
            (identical(other.mineralVolumeMl, mineralVolumeMl) ||
                const DeepCollectionEquality().equals(
                  other.mineralVolumeMl,
                  mineralVolumeMl,
                )) &&
            (identical(other.orderCount, orderCount) ||
                const DeepCollectionEquality().equals(
                  other.orderCount,
                  orderCount,
                )) &&
            (identical(other.pureVolumeMl, pureVolumeMl) ||
                const DeepCollectionEquality().equals(
                  other.pureVolumeMl,
                  pureVolumeMl,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(amountCents) ^
      const DeepCollectionEquality().hash(billNo) ^
      const DeepCollectionEquality().hash(businessDate) ^
      const DeepCollectionEquality().hash(mineralVolumeMl) ^
      const DeepCollectionEquality().hash(orderCount) ^
      const DeepCollectionEquality().hash(pureVolumeMl) ^
      runtimeType.hashCode;
}

extension $HandlerWithdrawalBillItemExtension on HandlerWithdrawalBillItem {
  HandlerWithdrawalBillItem copyWith({
    int? amountCents,
    String? billNo,
    String? businessDate,
    int? mineralVolumeMl,
    int? orderCount,
    int? pureVolumeMl,
  }) {
    return HandlerWithdrawalBillItem(
      amountCents: amountCents ?? this.amountCents,
      billNo: billNo ?? this.billNo,
      businessDate: businessDate ?? this.businessDate,
      mineralVolumeMl: mineralVolumeMl ?? this.mineralVolumeMl,
      orderCount: orderCount ?? this.orderCount,
      pureVolumeMl: pureVolumeMl ?? this.pureVolumeMl,
    );
  }

  HandlerWithdrawalBillItem copyWithWrapped({
    Wrapped<int?>? amountCents,
    Wrapped<String?>? billNo,
    Wrapped<String?>? businessDate,
    Wrapped<int?>? mineralVolumeMl,
    Wrapped<int?>? orderCount,
    Wrapped<int?>? pureVolumeMl,
  }) {
    return HandlerWithdrawalBillItem(
      amountCents: (amountCents != null ? amountCents.value : this.amountCents),
      billNo: (billNo != null ? billNo.value : this.billNo),
      businessDate: (businessDate != null
          ? businessDate.value
          : this.businessDate),
      mineralVolumeMl: (mineralVolumeMl != null
          ? mineralVolumeMl.value
          : this.mineralVolumeMl),
      orderCount: (orderCount != null ? orderCount.value : this.orderCount),
      pureVolumeMl: (pureVolumeMl != null
          ? pureVolumeMl.value
          : this.pureVolumeMl),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerWithdrawalEventItem {
  const HandlerWithdrawalEventItem({
    this.createdAt,
    this.eventType,
    this.note,
    this.operatorName,
    this.operatorType,
  });

  factory HandlerWithdrawalEventItem.fromJson(Map<String, dynamic> json) =>
      _$HandlerWithdrawalEventItemFromJson(json);

  static const toJsonFactory = _$HandlerWithdrawalEventItemToJson;
  Map<String, dynamic> toJson() => _$HandlerWithdrawalEventItemToJson(this);

  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'event_type')
  final String? eventType;
  @JsonKey(name: 'note')
  final String? note;
  @JsonKey(name: 'operator_name')
  final String? operatorName;
  @JsonKey(name: 'operator_type')
  final String? operatorType;
  static const fromJsonFactory = _$HandlerWithdrawalEventItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerWithdrawalEventItem &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(
                  other.createdAt,
                  createdAt,
                )) &&
            (identical(other.eventType, eventType) ||
                const DeepCollectionEquality().equals(
                  other.eventType,
                  eventType,
                )) &&
            (identical(other.note, note) ||
                const DeepCollectionEquality().equals(other.note, note)) &&
            (identical(other.operatorName, operatorName) ||
                const DeepCollectionEquality().equals(
                  other.operatorName,
                  operatorName,
                )) &&
            (identical(other.operatorType, operatorType) ||
                const DeepCollectionEquality().equals(
                  other.operatorType,
                  operatorType,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(eventType) ^
      const DeepCollectionEquality().hash(note) ^
      const DeepCollectionEquality().hash(operatorName) ^
      const DeepCollectionEquality().hash(operatorType) ^
      runtimeType.hashCode;
}

extension $HandlerWithdrawalEventItemExtension on HandlerWithdrawalEventItem {
  HandlerWithdrawalEventItem copyWith({
    String? createdAt,
    String? eventType,
    String? note,
    String? operatorName,
    String? operatorType,
  }) {
    return HandlerWithdrawalEventItem(
      createdAt: createdAt ?? this.createdAt,
      eventType: eventType ?? this.eventType,
      note: note ?? this.note,
      operatorName: operatorName ?? this.operatorName,
      operatorType: operatorType ?? this.operatorType,
    );
  }

  HandlerWithdrawalEventItem copyWithWrapped({
    Wrapped<String?>? createdAt,
    Wrapped<String?>? eventType,
    Wrapped<String?>? note,
    Wrapped<String?>? operatorName,
    Wrapped<String?>? operatorType,
  }) {
    return HandlerWithdrawalEventItem(
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      eventType: (eventType != null ? eventType.value : this.eventType),
      note: (note != null ? note.value : this.note),
      operatorName: (operatorName != null
          ? operatorName.value
          : this.operatorName),
      operatorType: (operatorType != null
          ? operatorType.value
          : this.operatorType),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerWithdrawalReadinessDTO {
  const HandlerWithdrawalReadinessDTO({this.blockers, this.ready});

  factory HandlerWithdrawalReadinessDTO.fromJson(Map<String, dynamic> json) =>
      _$HandlerWithdrawalReadinessDTOFromJson(json);

  static const toJsonFactory = _$HandlerWithdrawalReadinessDTOToJson;
  Map<String, dynamic> toJson() => _$HandlerWithdrawalReadinessDTOToJson(this);

  @JsonKey(name: 'blockers', defaultValue: <String>[])
  final List<String>? blockers;
  @JsonKey(name: 'ready')
  final bool? ready;
  static const fromJsonFactory = _$HandlerWithdrawalReadinessDTOFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerWithdrawalReadinessDTO &&
            (identical(other.blockers, blockers) ||
                const DeepCollectionEquality().equals(
                  other.blockers,
                  blockers,
                )) &&
            (identical(other.ready, ready) ||
                const DeepCollectionEquality().equals(other.ready, ready)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(blockers) ^
      const DeepCollectionEquality().hash(ready) ^
      runtimeType.hashCode;
}

extension $HandlerWithdrawalReadinessDTOExtension
    on HandlerWithdrawalReadinessDTO {
  HandlerWithdrawalReadinessDTO copyWith({
    List<String>? blockers,
    bool? ready,
  }) {
    return HandlerWithdrawalReadinessDTO(
      blockers: blockers ?? this.blockers,
      ready: ready ?? this.ready,
    );
  }

  HandlerWithdrawalReadinessDTO copyWithWrapped({
    Wrapped<List<String>?>? blockers,
    Wrapped<bool?>? ready,
  }) {
    return HandlerWithdrawalReadinessDTO(
      blockers: (blockers != null ? blockers.value : this.blockers),
      ready: (ready != null ? ready.value : this.ready),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerWorkOrderAdminDetailResponse {
  const HandlerWorkOrderAdminDetailResponse({
    this.alarmTypes,
    this.assignedAt,
    this.assigneeId,
    this.assigneeName,
    this.assigneePhone,
    this.attachmentUrls,
    this.closeReason,
    this.closedAt,
    this.completedAt,
    this.createdAt,
    this.creatorId,
    this.creatorName,
    this.description,
    this.deviceId,
    this.deviceSn,
    this.events,
    this.installationDevice,
    this.installationPlan,
    this.installationTargetLocation,
    this.no,
    this.problemType,
    this.processingNote,
    this.processingPhotos,
    this.receivedAt,
    this.regionCode,
    this.source,
    this.startedAt,
    this.status,
    this.transferDestinationReady,
    this.transferTargetLocation,
  });

  factory HandlerWorkOrderAdminDetailResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerWorkOrderAdminDetailResponseFromJson(json);

  static const toJsonFactory = _$HandlerWorkOrderAdminDetailResponseToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerWorkOrderAdminDetailResponseToJson(this);

  @JsonKey(name: 'alarm_types', defaultValue: <String>[])
  final List<String>? alarmTypes;
  @JsonKey(name: 'assigned_at')
  final String? assignedAt;
  @JsonKey(name: 'assignee_id')
  final int? assigneeId;
  @JsonKey(name: 'assignee_name')
  final String? assigneeName;
  @JsonKey(name: 'assignee_phone')
  final String? assigneePhone;
  @JsonKey(name: 'attachment_urls', defaultValue: <String>[])
  final List<String>? attachmentUrls;
  @JsonKey(name: 'close_reason')
  final String? closeReason;
  @JsonKey(name: 'closed_at')
  final String? closedAt;
  @JsonKey(name: 'completed_at')
  final String? completedAt;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'creator_id')
  final int? creatorId;
  @JsonKey(name: 'creator_name')
  final String? creatorName;
  @JsonKey(name: 'description')
  final String? description;
  @JsonKey(name: 'device_id')
  final int? deviceId;
  @JsonKey(name: 'device_sn')
  final String? deviceSn;
  @JsonKey(name: 'events', defaultValue: <HandlerWorkOrderAdminItem>[])
  final List<HandlerWorkOrderAdminItem>? events;
  @JsonKey(name: 'installation_device')
  final HandlerWorkOrderInstallationDevice? installationDevice;
  @JsonKey(name: 'installation_plan')
  final HandlerWorkOrderInstallationPlan? installationPlan;
  @JsonKey(name: 'installation_target_location')
  final String? installationTargetLocation;
  @JsonKey(name: 'no')
  final String? no;
  @JsonKey(name: 'problem_type')
  final String? problemType;
  @JsonKey(name: 'processing_note')
  final String? processingNote;
  @JsonKey(name: 'processing_photos', defaultValue: <String>[])
  final List<String>? processingPhotos;
  @JsonKey(name: 'received_at')
  final String? receivedAt;
  @JsonKey(name: 'region_code')
  final String? regionCode;
  @JsonKey(name: 'source')
  final String? source;
  @JsonKey(name: 'started_at')
  final String? startedAt;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'transfer_destination_ready')
  final bool? transferDestinationReady;
  @JsonKey(name: 'transfer_target_location')
  final String? transferTargetLocation;
  static const fromJsonFactory = _$HandlerWorkOrderAdminDetailResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerWorkOrderAdminDetailResponse &&
            (identical(other.alarmTypes, alarmTypes) ||
                const DeepCollectionEquality().equals(
                  other.alarmTypes,
                  alarmTypes,
                )) &&
            (identical(other.assignedAt, assignedAt) ||
                const DeepCollectionEquality().equals(
                  other.assignedAt,
                  assignedAt,
                )) &&
            (identical(other.assigneeId, assigneeId) ||
                const DeepCollectionEquality().equals(
                  other.assigneeId,
                  assigneeId,
                )) &&
            (identical(other.assigneeName, assigneeName) ||
                const DeepCollectionEquality().equals(
                  other.assigneeName,
                  assigneeName,
                )) &&
            (identical(other.assigneePhone, assigneePhone) ||
                const DeepCollectionEquality().equals(
                  other.assigneePhone,
                  assigneePhone,
                )) &&
            (identical(other.attachmentUrls, attachmentUrls) ||
                const DeepCollectionEquality().equals(
                  other.attachmentUrls,
                  attachmentUrls,
                )) &&
            (identical(other.closeReason, closeReason) ||
                const DeepCollectionEquality().equals(
                  other.closeReason,
                  closeReason,
                )) &&
            (identical(other.closedAt, closedAt) ||
                const DeepCollectionEquality().equals(
                  other.closedAt,
                  closedAt,
                )) &&
            (identical(other.completedAt, completedAt) ||
                const DeepCollectionEquality().equals(
                  other.completedAt,
                  completedAt,
                )) &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(
                  other.createdAt,
                  createdAt,
                )) &&
            (identical(other.creatorId, creatorId) ||
                const DeepCollectionEquality().equals(
                  other.creatorId,
                  creatorId,
                )) &&
            (identical(other.creatorName, creatorName) ||
                const DeepCollectionEquality().equals(
                  other.creatorName,
                  creatorName,
                )) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.deviceId, deviceId) ||
                const DeepCollectionEquality().equals(
                  other.deviceId,
                  deviceId,
                )) &&
            (identical(other.deviceSn, deviceSn) ||
                const DeepCollectionEquality().equals(
                  other.deviceSn,
                  deviceSn,
                )) &&
            (identical(other.events, events) ||
                const DeepCollectionEquality().equals(other.events, events)) &&
            (identical(other.installationDevice, installationDevice) ||
                const DeepCollectionEquality().equals(
                  other.installationDevice,
                  installationDevice,
                )) &&
            (identical(other.installationPlan, installationPlan) ||
                const DeepCollectionEquality().equals(
                  other.installationPlan,
                  installationPlan,
                )) &&
            (identical(
                  other.installationTargetLocation,
                  installationTargetLocation,
                ) ||
                const DeepCollectionEquality().equals(
                  other.installationTargetLocation,
                  installationTargetLocation,
                )) &&
            (identical(other.no, no) ||
                const DeepCollectionEquality().equals(other.no, no)) &&
            (identical(other.problemType, problemType) ||
                const DeepCollectionEquality().equals(
                  other.problemType,
                  problemType,
                )) &&
            (identical(other.processingNote, processingNote) ||
                const DeepCollectionEquality().equals(
                  other.processingNote,
                  processingNote,
                )) &&
            (identical(other.processingPhotos, processingPhotos) ||
                const DeepCollectionEquality().equals(
                  other.processingPhotos,
                  processingPhotos,
                )) &&
            (identical(other.receivedAt, receivedAt) ||
                const DeepCollectionEquality().equals(
                  other.receivedAt,
                  receivedAt,
                )) &&
            (identical(other.regionCode, regionCode) ||
                const DeepCollectionEquality().equals(
                  other.regionCode,
                  regionCode,
                )) &&
            (identical(other.source, source) ||
                const DeepCollectionEquality().equals(other.source, source)) &&
            (identical(other.startedAt, startedAt) ||
                const DeepCollectionEquality().equals(
                  other.startedAt,
                  startedAt,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(
                  other.transferDestinationReady,
                  transferDestinationReady,
                ) ||
                const DeepCollectionEquality().equals(
                  other.transferDestinationReady,
                  transferDestinationReady,
                )) &&
            (identical(other.transferTargetLocation, transferTargetLocation) ||
                const DeepCollectionEquality().equals(
                  other.transferTargetLocation,
                  transferTargetLocation,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(alarmTypes) ^
      const DeepCollectionEquality().hash(assignedAt) ^
      const DeepCollectionEquality().hash(assigneeId) ^
      const DeepCollectionEquality().hash(assigneeName) ^
      const DeepCollectionEquality().hash(assigneePhone) ^
      const DeepCollectionEquality().hash(attachmentUrls) ^
      const DeepCollectionEquality().hash(closeReason) ^
      const DeepCollectionEquality().hash(closedAt) ^
      const DeepCollectionEquality().hash(completedAt) ^
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(creatorId) ^
      const DeepCollectionEquality().hash(creatorName) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(deviceId) ^
      const DeepCollectionEquality().hash(deviceSn) ^
      const DeepCollectionEquality().hash(events) ^
      const DeepCollectionEquality().hash(installationDevice) ^
      const DeepCollectionEquality().hash(installationPlan) ^
      const DeepCollectionEquality().hash(installationTargetLocation) ^
      const DeepCollectionEquality().hash(no) ^
      const DeepCollectionEquality().hash(problemType) ^
      const DeepCollectionEquality().hash(processingNote) ^
      const DeepCollectionEquality().hash(processingPhotos) ^
      const DeepCollectionEquality().hash(receivedAt) ^
      const DeepCollectionEquality().hash(regionCode) ^
      const DeepCollectionEquality().hash(source) ^
      const DeepCollectionEquality().hash(startedAt) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(transferDestinationReady) ^
      const DeepCollectionEquality().hash(transferTargetLocation) ^
      runtimeType.hashCode;
}

extension $HandlerWorkOrderAdminDetailResponseExtension
    on HandlerWorkOrderAdminDetailResponse {
  HandlerWorkOrderAdminDetailResponse copyWith({
    List<String>? alarmTypes,
    String? assignedAt,
    int? assigneeId,
    String? assigneeName,
    String? assigneePhone,
    List<String>? attachmentUrls,
    String? closeReason,
    String? closedAt,
    String? completedAt,
    String? createdAt,
    int? creatorId,
    String? creatorName,
    String? description,
    int? deviceId,
    String? deviceSn,
    List<HandlerWorkOrderAdminItem>? events,
    HandlerWorkOrderInstallationDevice? installationDevice,
    HandlerWorkOrderInstallationPlan? installationPlan,
    String? installationTargetLocation,
    String? no,
    String? problemType,
    String? processingNote,
    List<String>? processingPhotos,
    String? receivedAt,
    String? regionCode,
    String? source,
    String? startedAt,
    String? status,
    bool? transferDestinationReady,
    String? transferTargetLocation,
  }) {
    return HandlerWorkOrderAdminDetailResponse(
      alarmTypes: alarmTypes ?? this.alarmTypes,
      assignedAt: assignedAt ?? this.assignedAt,
      assigneeId: assigneeId ?? this.assigneeId,
      assigneeName: assigneeName ?? this.assigneeName,
      assigneePhone: assigneePhone ?? this.assigneePhone,
      attachmentUrls: attachmentUrls ?? this.attachmentUrls,
      closeReason: closeReason ?? this.closeReason,
      closedAt: closedAt ?? this.closedAt,
      completedAt: completedAt ?? this.completedAt,
      createdAt: createdAt ?? this.createdAt,
      creatorId: creatorId ?? this.creatorId,
      creatorName: creatorName ?? this.creatorName,
      description: description ?? this.description,
      deviceId: deviceId ?? this.deviceId,
      deviceSn: deviceSn ?? this.deviceSn,
      events: events ?? this.events,
      installationDevice: installationDevice ?? this.installationDevice,
      installationPlan: installationPlan ?? this.installationPlan,
      installationTargetLocation:
          installationTargetLocation ?? this.installationTargetLocation,
      no: no ?? this.no,
      problemType: problemType ?? this.problemType,
      processingNote: processingNote ?? this.processingNote,
      processingPhotos: processingPhotos ?? this.processingPhotos,
      receivedAt: receivedAt ?? this.receivedAt,
      regionCode: regionCode ?? this.regionCode,
      source: source ?? this.source,
      startedAt: startedAt ?? this.startedAt,
      status: status ?? this.status,
      transferDestinationReady:
          transferDestinationReady ?? this.transferDestinationReady,
      transferTargetLocation:
          transferTargetLocation ?? this.transferTargetLocation,
    );
  }

  HandlerWorkOrderAdminDetailResponse copyWithWrapped({
    Wrapped<List<String>?>? alarmTypes,
    Wrapped<String?>? assignedAt,
    Wrapped<int?>? assigneeId,
    Wrapped<String?>? assigneeName,
    Wrapped<String?>? assigneePhone,
    Wrapped<List<String>?>? attachmentUrls,
    Wrapped<String?>? closeReason,
    Wrapped<String?>? closedAt,
    Wrapped<String?>? completedAt,
    Wrapped<String?>? createdAt,
    Wrapped<int?>? creatorId,
    Wrapped<String?>? creatorName,
    Wrapped<String?>? description,
    Wrapped<int?>? deviceId,
    Wrapped<String?>? deviceSn,
    Wrapped<List<HandlerWorkOrderAdminItem>?>? events,
    Wrapped<HandlerWorkOrderInstallationDevice?>? installationDevice,
    Wrapped<HandlerWorkOrderInstallationPlan?>? installationPlan,
    Wrapped<String?>? installationTargetLocation,
    Wrapped<String?>? no,
    Wrapped<String?>? problemType,
    Wrapped<String?>? processingNote,
    Wrapped<List<String>?>? processingPhotos,
    Wrapped<String?>? receivedAt,
    Wrapped<String?>? regionCode,
    Wrapped<String?>? source,
    Wrapped<String?>? startedAt,
    Wrapped<String?>? status,
    Wrapped<bool?>? transferDestinationReady,
    Wrapped<String?>? transferTargetLocation,
  }) {
    return HandlerWorkOrderAdminDetailResponse(
      alarmTypes: (alarmTypes != null ? alarmTypes.value : this.alarmTypes),
      assignedAt: (assignedAt != null ? assignedAt.value : this.assignedAt),
      assigneeId: (assigneeId != null ? assigneeId.value : this.assigneeId),
      assigneeName: (assigneeName != null
          ? assigneeName.value
          : this.assigneeName),
      assigneePhone: (assigneePhone != null
          ? assigneePhone.value
          : this.assigneePhone),
      attachmentUrls: (attachmentUrls != null
          ? attachmentUrls.value
          : this.attachmentUrls),
      closeReason: (closeReason != null ? closeReason.value : this.closeReason),
      closedAt: (closedAt != null ? closedAt.value : this.closedAt),
      completedAt: (completedAt != null ? completedAt.value : this.completedAt),
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      creatorId: (creatorId != null ? creatorId.value : this.creatorId),
      creatorName: (creatorName != null ? creatorName.value : this.creatorName),
      description: (description != null ? description.value : this.description),
      deviceId: (deviceId != null ? deviceId.value : this.deviceId),
      deviceSn: (deviceSn != null ? deviceSn.value : this.deviceSn),
      events: (events != null ? events.value : this.events),
      installationDevice: (installationDevice != null
          ? installationDevice.value
          : this.installationDevice),
      installationPlan: (installationPlan != null
          ? installationPlan.value
          : this.installationPlan),
      installationTargetLocation: (installationTargetLocation != null
          ? installationTargetLocation.value
          : this.installationTargetLocation),
      no: (no != null ? no.value : this.no),
      problemType: (problemType != null ? problemType.value : this.problemType),
      processingNote: (processingNote != null
          ? processingNote.value
          : this.processingNote),
      processingPhotos: (processingPhotos != null
          ? processingPhotos.value
          : this.processingPhotos),
      receivedAt: (receivedAt != null ? receivedAt.value : this.receivedAt),
      regionCode: (regionCode != null ? regionCode.value : this.regionCode),
      source: (source != null ? source.value : this.source),
      startedAt: (startedAt != null ? startedAt.value : this.startedAt),
      status: (status != null ? status.value : this.status),
      transferDestinationReady: (transferDestinationReady != null
          ? transferDestinationReady.value
          : this.transferDestinationReady),
      transferTargetLocation: (transferTargetLocation != null
          ? transferTargetLocation.value
          : this.transferTargetLocation),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerWorkOrderAdminItem {
  const HandlerWorkOrderAdminItem({
    this.createdAt,
    this.eventType,
    this.note,
    this.operatorName,
    this.operatorType,
  });

  factory HandlerWorkOrderAdminItem.fromJson(Map<String, dynamic> json) =>
      _$HandlerWorkOrderAdminItemFromJson(json);

  static const toJsonFactory = _$HandlerWorkOrderAdminItemToJson;
  Map<String, dynamic> toJson() => _$HandlerWorkOrderAdminItemToJson(this);

  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'event_type')
  final String? eventType;
  @JsonKey(name: 'note')
  final String? note;
  @JsonKey(name: 'operator_name')
  final String? operatorName;
  @JsonKey(name: 'operator_type')
  final String? operatorType;
  static const fromJsonFactory = _$HandlerWorkOrderAdminItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerWorkOrderAdminItem &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(
                  other.createdAt,
                  createdAt,
                )) &&
            (identical(other.eventType, eventType) ||
                const DeepCollectionEquality().equals(
                  other.eventType,
                  eventType,
                )) &&
            (identical(other.note, note) ||
                const DeepCollectionEquality().equals(other.note, note)) &&
            (identical(other.operatorName, operatorName) ||
                const DeepCollectionEquality().equals(
                  other.operatorName,
                  operatorName,
                )) &&
            (identical(other.operatorType, operatorType) ||
                const DeepCollectionEquality().equals(
                  other.operatorType,
                  operatorType,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(eventType) ^
      const DeepCollectionEquality().hash(note) ^
      const DeepCollectionEquality().hash(operatorName) ^
      const DeepCollectionEquality().hash(operatorType) ^
      runtimeType.hashCode;
}

extension $HandlerWorkOrderAdminItemExtension on HandlerWorkOrderAdminItem {
  HandlerWorkOrderAdminItem copyWith({
    String? createdAt,
    String? eventType,
    String? note,
    String? operatorName,
    String? operatorType,
  }) {
    return HandlerWorkOrderAdminItem(
      createdAt: createdAt ?? this.createdAt,
      eventType: eventType ?? this.eventType,
      note: note ?? this.note,
      operatorName: operatorName ?? this.operatorName,
      operatorType: operatorType ?? this.operatorType,
    );
  }

  HandlerWorkOrderAdminItem copyWithWrapped({
    Wrapped<String?>? createdAt,
    Wrapped<String?>? eventType,
    Wrapped<String?>? note,
    Wrapped<String?>? operatorName,
    Wrapped<String?>? operatorType,
  }) {
    return HandlerWorkOrderAdminItem(
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      eventType: (eventType != null ? eventType.value : this.eventType),
      note: (note != null ? note.value : this.note),
      operatorName: (operatorName != null
          ? operatorName.value
          : this.operatorName),
      operatorType: (operatorType != null
          ? operatorType.value
          : this.operatorType),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerWorkOrderAdminSummary {
  const HandlerWorkOrderAdminSummary({
    this.address,
    this.assigneeName,
    this.createdAt,
    this.deviceName,
    this.deviceSn,
    this.installationTargetLocation,
    this.no,
    this.problemType,
    this.regionCode,
    this.regionPath,
    this.source,
    this.status,
    this.transferTargetLocation,
  });

  factory HandlerWorkOrderAdminSummary.fromJson(Map<String, dynamic> json) =>
      _$HandlerWorkOrderAdminSummaryFromJson(json);

  static const toJsonFactory = _$HandlerWorkOrderAdminSummaryToJson;
  Map<String, dynamic> toJson() => _$HandlerWorkOrderAdminSummaryToJson(this);

  @JsonKey(name: 'address')
  final String? address;
  @JsonKey(name: 'assignee_name')
  final String? assigneeName;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'device_name')
  final String? deviceName;
  @JsonKey(name: 'device_sn')
  final String? deviceSn;
  @JsonKey(name: 'installation_target_location')
  final String? installationTargetLocation;
  @JsonKey(name: 'no')
  final String? no;
  @JsonKey(name: 'problem_type')
  final String? problemType;
  @JsonKey(name: 'region_code')
  final String? regionCode;
  @JsonKey(name: 'region_path')
  final HandlerRegionPathResponse? regionPath;
  @JsonKey(name: 'source')
  final String? source;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'transfer_target_location')
  final String? transferTargetLocation;
  static const fromJsonFactory = _$HandlerWorkOrderAdminSummaryFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerWorkOrderAdminSummary &&
            (identical(other.address, address) ||
                const DeepCollectionEquality().equals(
                  other.address,
                  address,
                )) &&
            (identical(other.assigneeName, assigneeName) ||
                const DeepCollectionEquality().equals(
                  other.assigneeName,
                  assigneeName,
                )) &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(
                  other.createdAt,
                  createdAt,
                )) &&
            (identical(other.deviceName, deviceName) ||
                const DeepCollectionEquality().equals(
                  other.deviceName,
                  deviceName,
                )) &&
            (identical(other.deviceSn, deviceSn) ||
                const DeepCollectionEquality().equals(
                  other.deviceSn,
                  deviceSn,
                )) &&
            (identical(
                  other.installationTargetLocation,
                  installationTargetLocation,
                ) ||
                const DeepCollectionEquality().equals(
                  other.installationTargetLocation,
                  installationTargetLocation,
                )) &&
            (identical(other.no, no) ||
                const DeepCollectionEquality().equals(other.no, no)) &&
            (identical(other.problemType, problemType) ||
                const DeepCollectionEquality().equals(
                  other.problemType,
                  problemType,
                )) &&
            (identical(other.regionCode, regionCode) ||
                const DeepCollectionEquality().equals(
                  other.regionCode,
                  regionCode,
                )) &&
            (identical(other.regionPath, regionPath) ||
                const DeepCollectionEquality().equals(
                  other.regionPath,
                  regionPath,
                )) &&
            (identical(other.source, source) ||
                const DeepCollectionEquality().equals(other.source, source)) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.transferTargetLocation, transferTargetLocation) ||
                const DeepCollectionEquality().equals(
                  other.transferTargetLocation,
                  transferTargetLocation,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(address) ^
      const DeepCollectionEquality().hash(assigneeName) ^
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(deviceName) ^
      const DeepCollectionEquality().hash(deviceSn) ^
      const DeepCollectionEquality().hash(installationTargetLocation) ^
      const DeepCollectionEquality().hash(no) ^
      const DeepCollectionEquality().hash(problemType) ^
      const DeepCollectionEquality().hash(regionCode) ^
      const DeepCollectionEquality().hash(regionPath) ^
      const DeepCollectionEquality().hash(source) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(transferTargetLocation) ^
      runtimeType.hashCode;
}

extension $HandlerWorkOrderAdminSummaryExtension
    on HandlerWorkOrderAdminSummary {
  HandlerWorkOrderAdminSummary copyWith({
    String? address,
    String? assigneeName,
    String? createdAt,
    String? deviceName,
    String? deviceSn,
    String? installationTargetLocation,
    String? no,
    String? problemType,
    String? regionCode,
    HandlerRegionPathResponse? regionPath,
    String? source,
    String? status,
    String? transferTargetLocation,
  }) {
    return HandlerWorkOrderAdminSummary(
      address: address ?? this.address,
      assigneeName: assigneeName ?? this.assigneeName,
      createdAt: createdAt ?? this.createdAt,
      deviceName: deviceName ?? this.deviceName,
      deviceSn: deviceSn ?? this.deviceSn,
      installationTargetLocation:
          installationTargetLocation ?? this.installationTargetLocation,
      no: no ?? this.no,
      problemType: problemType ?? this.problemType,
      regionCode: regionCode ?? this.regionCode,
      regionPath: regionPath ?? this.regionPath,
      source: source ?? this.source,
      status: status ?? this.status,
      transferTargetLocation:
          transferTargetLocation ?? this.transferTargetLocation,
    );
  }

  HandlerWorkOrderAdminSummary copyWithWrapped({
    Wrapped<String?>? address,
    Wrapped<String?>? assigneeName,
    Wrapped<String?>? createdAt,
    Wrapped<String?>? deviceName,
    Wrapped<String?>? deviceSn,
    Wrapped<String?>? installationTargetLocation,
    Wrapped<String?>? no,
    Wrapped<String?>? problemType,
    Wrapped<String?>? regionCode,
    Wrapped<HandlerRegionPathResponse?>? regionPath,
    Wrapped<String?>? source,
    Wrapped<String?>? status,
    Wrapped<String?>? transferTargetLocation,
  }) {
    return HandlerWorkOrderAdminSummary(
      address: (address != null ? address.value : this.address),
      assigneeName: (assigneeName != null
          ? assigneeName.value
          : this.assigneeName),
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      deviceName: (deviceName != null ? deviceName.value : this.deviceName),
      deviceSn: (deviceSn != null ? deviceSn.value : this.deviceSn),
      installationTargetLocation: (installationTargetLocation != null
          ? installationTargetLocation.value
          : this.installationTargetLocation),
      no: (no != null ? no.value : this.no),
      problemType: (problemType != null ? problemType.value : this.problemType),
      regionCode: (regionCode != null ? regionCode.value : this.regionCode),
      regionPath: (regionPath != null ? regionPath.value : this.regionPath),
      source: (source != null ? source.value : this.source),
      status: (status != null ? status.value : this.status),
      transferTargetLocation: (transferTargetLocation != null
          ? transferTargetLocation.value
          : this.transferTargetLocation),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerWorkOrderInstallationDevice {
  const HandlerWorkOrderInstallationDevice({this.filters, this.model});

  factory HandlerWorkOrderInstallationDevice.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerWorkOrderInstallationDeviceFromJson(json);

  static const toJsonFactory = _$HandlerWorkOrderInstallationDeviceToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerWorkOrderInstallationDeviceToJson(this);

  @JsonKey(
    name: 'filters',
    defaultValue: <HandlerWorkOrderInstallationDeviceFilter>[],
  )
  final List<HandlerWorkOrderInstallationDeviceFilter>? filters;
  @JsonKey(name: 'model')
  final String? model;
  static const fromJsonFactory = _$HandlerWorkOrderInstallationDeviceFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerWorkOrderInstallationDevice &&
            (identical(other.filters, filters) ||
                const DeepCollectionEquality().equals(
                  other.filters,
                  filters,
                )) &&
            (identical(other.model, model) ||
                const DeepCollectionEquality().equals(other.model, model)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(filters) ^
      const DeepCollectionEquality().hash(model) ^
      runtimeType.hashCode;
}

extension $HandlerWorkOrderInstallationDeviceExtension
    on HandlerWorkOrderInstallationDevice {
  HandlerWorkOrderInstallationDevice copyWith({
    List<HandlerWorkOrderInstallationDeviceFilter>? filters,
    String? model,
  }) {
    return HandlerWorkOrderInstallationDevice(
      filters: filters ?? this.filters,
      model: model ?? this.model,
    );
  }

  HandlerWorkOrderInstallationDevice copyWithWrapped({
    Wrapped<List<HandlerWorkOrderInstallationDeviceFilter>?>? filters,
    Wrapped<String?>? model,
  }) {
    return HandlerWorkOrderInstallationDevice(
      filters: (filters != null ? filters.value : this.filters),
      model: (model != null ? model.value : this.model),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerWorkOrderInstallationDeviceFilter {
  const HandlerWorkOrderInstallationDeviceFilter({
    this.module,
    this.name,
    this.seq,
  });

  factory HandlerWorkOrderInstallationDeviceFilter.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerWorkOrderInstallationDeviceFilterFromJson(json);

  static const toJsonFactory = _$HandlerWorkOrderInstallationDeviceFilterToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerWorkOrderInstallationDeviceFilterToJson(this);

  @JsonKey(
    name: 'module',
    toJson: handlerWorkOrderInstallationDeviceFilterModuleNullableToJson,
    fromJson: handlerWorkOrderInstallationDeviceFilterModuleNullableFromJson,
  )
  final enums.HandlerWorkOrderInstallationDeviceFilterModule? module;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'seq')
  final int? seq;
  static const fromJsonFactory =
      _$HandlerWorkOrderInstallationDeviceFilterFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerWorkOrderInstallationDeviceFilter &&
            (identical(other.module, module) ||
                const DeepCollectionEquality().equals(other.module, module)) &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.seq, seq) ||
                const DeepCollectionEquality().equals(other.seq, seq)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(module) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(seq) ^
      runtimeType.hashCode;
}

extension $HandlerWorkOrderInstallationDeviceFilterExtension
    on HandlerWorkOrderInstallationDeviceFilter {
  HandlerWorkOrderInstallationDeviceFilter copyWith({
    enums.HandlerWorkOrderInstallationDeviceFilterModule? module,
    String? name,
    int? seq,
  }) {
    return HandlerWorkOrderInstallationDeviceFilter(
      module: module ?? this.module,
      name: name ?? this.name,
      seq: seq ?? this.seq,
    );
  }

  HandlerWorkOrderInstallationDeviceFilter copyWithWrapped({
    Wrapped<enums.HandlerWorkOrderInstallationDeviceFilterModule?>? module,
    Wrapped<String?>? name,
    Wrapped<int?>? seq,
  }) {
    return HandlerWorkOrderInstallationDeviceFilter(
      module: (module != null ? module.value : this.module),
      name: (name != null ? name.value : this.name),
      seq: (seq != null ? seq.value : this.seq),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HandlerWorkOrderInstallationPlan {
  const HandlerWorkOrderInstallationPlan({
    this.address,
    this.deviceName,
    this.latitude,
    this.longitude,
    this.regionCode,
  });

  factory HandlerWorkOrderInstallationPlan.fromJson(
    Map<String, dynamic> json,
  ) => _$HandlerWorkOrderInstallationPlanFromJson(json);

  static const toJsonFactory = _$HandlerWorkOrderInstallationPlanToJson;
  Map<String, dynamic> toJson() =>
      _$HandlerWorkOrderInstallationPlanToJson(this);

  @JsonKey(name: 'address')
  final String? address;
  @JsonKey(name: 'device_name')
  final String? deviceName;
  @JsonKey(name: 'latitude')
  final double? latitude;
  @JsonKey(name: 'longitude')
  final double? longitude;
  @JsonKey(name: 'region_code')
  final String? regionCode;
  static const fromJsonFactory = _$HandlerWorkOrderInstallationPlanFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HandlerWorkOrderInstallationPlan &&
            (identical(other.address, address) ||
                const DeepCollectionEquality().equals(
                  other.address,
                  address,
                )) &&
            (identical(other.deviceName, deviceName) ||
                const DeepCollectionEquality().equals(
                  other.deviceName,
                  deviceName,
                )) &&
            (identical(other.latitude, latitude) ||
                const DeepCollectionEquality().equals(
                  other.latitude,
                  latitude,
                )) &&
            (identical(other.longitude, longitude) ||
                const DeepCollectionEquality().equals(
                  other.longitude,
                  longitude,
                )) &&
            (identical(other.regionCode, regionCode) ||
                const DeepCollectionEquality().equals(
                  other.regionCode,
                  regionCode,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(address) ^
      const DeepCollectionEquality().hash(deviceName) ^
      const DeepCollectionEquality().hash(latitude) ^
      const DeepCollectionEquality().hash(longitude) ^
      const DeepCollectionEquality().hash(regionCode) ^
      runtimeType.hashCode;
}

extension $HandlerWorkOrderInstallationPlanExtension
    on HandlerWorkOrderInstallationPlan {
  HandlerWorkOrderInstallationPlan copyWith({
    String? address,
    String? deviceName,
    double? latitude,
    double? longitude,
    String? regionCode,
  }) {
    return HandlerWorkOrderInstallationPlan(
      address: address ?? this.address,
      deviceName: deviceName ?? this.deviceName,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      regionCode: regionCode ?? this.regionCode,
    );
  }

  HandlerWorkOrderInstallationPlan copyWithWrapped({
    Wrapped<String?>? address,
    Wrapped<String?>? deviceName,
    Wrapped<double?>? latitude,
    Wrapped<double?>? longitude,
    Wrapped<String?>? regionCode,
  }) {
    return HandlerWorkOrderInstallationPlan(
      address: (address != null ? address.value : this.address),
      deviceName: (deviceName != null ? deviceName.value : this.deviceName),
      latitude: (latitude != null ? latitude.value : this.latitude),
      longitude: (longitude != null ? longitude.value : this.longitude),
      regionCode: (regionCode != null ? regionCode.value : this.regionCode),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class PartnerUploadsPost$RequestBody {
  const PartnerUploadsPost$RequestBody({required this.file});

  factory PartnerUploadsPost$RequestBody.fromJson(Map<String, dynamic> json) =>
      _$PartnerUploadsPost$RequestBodyFromJson(json);

  static const toJsonFactory = _$PartnerUploadsPost$RequestBodyToJson;
  Map<String, dynamic> toJson() => _$PartnerUploadsPost$RequestBodyToJson(this);

  @JsonKey(name: 'file')
  final String file;
  static const fromJsonFactory = _$PartnerUploadsPost$RequestBodyFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is PartnerUploadsPost$RequestBody &&
            (identical(other.file, file) ||
                const DeepCollectionEquality().equals(other.file, file)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(file) ^ runtimeType.hashCode;
}

extension $PartnerUploadsPost$RequestBodyExtension
    on PartnerUploadsPost$RequestBody {
  PartnerUploadsPost$RequestBody copyWith({String? file}) {
    return PartnerUploadsPost$RequestBody(file: file ?? this.file);
  }

  PartnerUploadsPost$RequestBody copyWithWrapped({Wrapped<String>? file}) {
    return PartnerUploadsPost$RequestBody(
      file: (file != null ? file.value : this.file),
    );
  }
}

String? handlerICCardRechargeOrderResponseInitiatorTypeNullableToJson(
  enums.HandlerICCardRechargeOrderResponseInitiatorType?
  handlerICCardRechargeOrderResponseInitiatorType,
) {
  return handlerICCardRechargeOrderResponseInitiatorType?.value;
}

String? handlerICCardRechargeOrderResponseInitiatorTypeToJson(
  enums.HandlerICCardRechargeOrderResponseInitiatorType
  handlerICCardRechargeOrderResponseInitiatorType,
) {
  return handlerICCardRechargeOrderResponseInitiatorType.value;
}

enums.HandlerICCardRechargeOrderResponseInitiatorType
handlerICCardRechargeOrderResponseInitiatorTypeFromJson(
  Object? handlerICCardRechargeOrderResponseInitiatorType, [
  enums.HandlerICCardRechargeOrderResponseInitiatorType? defaultValue,
]) {
  return enums.HandlerICCardRechargeOrderResponseInitiatorType.values
          .firstWhereOrNull(
            (e) => e.value == handlerICCardRechargeOrderResponseInitiatorType,
          ) ??
      defaultValue ??
      enums
          .HandlerICCardRechargeOrderResponseInitiatorType
          .swaggerGeneratedUnknown;
}

enums.HandlerICCardRechargeOrderResponseInitiatorType?
handlerICCardRechargeOrderResponseInitiatorTypeNullableFromJson(
  Object? handlerICCardRechargeOrderResponseInitiatorType, [
  enums.HandlerICCardRechargeOrderResponseInitiatorType? defaultValue,
]) {
  if (handlerICCardRechargeOrderResponseInitiatorType == null) {
    return null;
  }
  return enums.HandlerICCardRechargeOrderResponseInitiatorType.values
          .firstWhereOrNull(
            (e) => e.value == handlerICCardRechargeOrderResponseInitiatorType,
          ) ??
      defaultValue;
}

String handlerICCardRechargeOrderResponseInitiatorTypeExplodedListToJson(
  List<enums.HandlerICCardRechargeOrderResponseInitiatorType>?
  handlerICCardRechargeOrderResponseInitiatorType,
) {
  return handlerICCardRechargeOrderResponseInitiatorType
          ?.map((e) => e.value!)
          .join(',') ??
      '';
}

List<String> handlerICCardRechargeOrderResponseInitiatorTypeListToJson(
  List<enums.HandlerICCardRechargeOrderResponseInitiatorType>?
  handlerICCardRechargeOrderResponseInitiatorType,
) {
  if (handlerICCardRechargeOrderResponseInitiatorType == null) {
    return [];
  }

  return handlerICCardRechargeOrderResponseInitiatorType
      .map((e) => e.value!)
      .toList();
}

List<enums.HandlerICCardRechargeOrderResponseInitiatorType>
handlerICCardRechargeOrderResponseInitiatorTypeListFromJson(
  List? handlerICCardRechargeOrderResponseInitiatorType, [
  List<enums.HandlerICCardRechargeOrderResponseInitiatorType>? defaultValue,
]) {
  if (handlerICCardRechargeOrderResponseInitiatorType == null) {
    return defaultValue ?? [];
  }

  return handlerICCardRechargeOrderResponseInitiatorType
      .map(
        (e) => handlerICCardRechargeOrderResponseInitiatorTypeFromJson(
          e.toString(),
        ),
      )
      .toList();
}

List<enums.HandlerICCardRechargeOrderResponseInitiatorType>?
handlerICCardRechargeOrderResponseInitiatorTypeNullableListFromJson(
  List? handlerICCardRechargeOrderResponseInitiatorType, [
  List<enums.HandlerICCardRechargeOrderResponseInitiatorType>? defaultValue,
]) {
  if (handlerICCardRechargeOrderResponseInitiatorType == null) {
    return defaultValue;
  }

  return handlerICCardRechargeOrderResponseInitiatorType
      .map(
        (e) => handlerICCardRechargeOrderResponseInitiatorTypeFromJson(
          e.toString(),
        ),
      )
      .toList();
}

String? handlerICCardRechargeOrderResponsePartnerTypeNullableToJson(
  enums.HandlerICCardRechargeOrderResponsePartnerType?
  handlerICCardRechargeOrderResponsePartnerType,
) {
  return handlerICCardRechargeOrderResponsePartnerType?.value;
}

String? handlerICCardRechargeOrderResponsePartnerTypeToJson(
  enums.HandlerICCardRechargeOrderResponsePartnerType
  handlerICCardRechargeOrderResponsePartnerType,
) {
  return handlerICCardRechargeOrderResponsePartnerType.value;
}

enums.HandlerICCardRechargeOrderResponsePartnerType
handlerICCardRechargeOrderResponsePartnerTypeFromJson(
  Object? handlerICCardRechargeOrderResponsePartnerType, [
  enums.HandlerICCardRechargeOrderResponsePartnerType? defaultValue,
]) {
  return enums.HandlerICCardRechargeOrderResponsePartnerType.values
          .firstWhereOrNull(
            (e) => e.value == handlerICCardRechargeOrderResponsePartnerType,
          ) ??
      defaultValue ??
      enums
          .HandlerICCardRechargeOrderResponsePartnerType
          .swaggerGeneratedUnknown;
}

enums.HandlerICCardRechargeOrderResponsePartnerType?
handlerICCardRechargeOrderResponsePartnerTypeNullableFromJson(
  Object? handlerICCardRechargeOrderResponsePartnerType, [
  enums.HandlerICCardRechargeOrderResponsePartnerType? defaultValue,
]) {
  if (handlerICCardRechargeOrderResponsePartnerType == null) {
    return null;
  }
  return enums.HandlerICCardRechargeOrderResponsePartnerType.values
          .firstWhereOrNull(
            (e) => e.value == handlerICCardRechargeOrderResponsePartnerType,
          ) ??
      defaultValue;
}

String handlerICCardRechargeOrderResponsePartnerTypeExplodedListToJson(
  List<enums.HandlerICCardRechargeOrderResponsePartnerType>?
  handlerICCardRechargeOrderResponsePartnerType,
) {
  return handlerICCardRechargeOrderResponsePartnerType
          ?.map((e) => e.value!)
          .join(',') ??
      '';
}

List<String> handlerICCardRechargeOrderResponsePartnerTypeListToJson(
  List<enums.HandlerICCardRechargeOrderResponsePartnerType>?
  handlerICCardRechargeOrderResponsePartnerType,
) {
  if (handlerICCardRechargeOrderResponsePartnerType == null) {
    return [];
  }

  return handlerICCardRechargeOrderResponsePartnerType
      .map((e) => e.value!)
      .toList();
}

List<enums.HandlerICCardRechargeOrderResponsePartnerType>
handlerICCardRechargeOrderResponsePartnerTypeListFromJson(
  List? handlerICCardRechargeOrderResponsePartnerType, [
  List<enums.HandlerICCardRechargeOrderResponsePartnerType>? defaultValue,
]) {
  if (handlerICCardRechargeOrderResponsePartnerType == null) {
    return defaultValue ?? [];
  }

  return handlerICCardRechargeOrderResponsePartnerType
      .map(
        (e) =>
            handlerICCardRechargeOrderResponsePartnerTypeFromJson(e.toString()),
      )
      .toList();
}

List<enums.HandlerICCardRechargeOrderResponsePartnerType>?
handlerICCardRechargeOrderResponsePartnerTypeNullableListFromJson(
  List? handlerICCardRechargeOrderResponsePartnerType, [
  List<enums.HandlerICCardRechargeOrderResponsePartnerType>? defaultValue,
]) {
  if (handlerICCardRechargeOrderResponsePartnerType == null) {
    return defaultValue;
  }

  return handlerICCardRechargeOrderResponsePartnerType
      .map(
        (e) =>
            handlerICCardRechargeOrderResponsePartnerTypeFromJson(e.toString()),
      )
      .toList();
}

String? handlerICCardRechargeOrderResponsePaymentMethodNullableToJson(
  enums.HandlerICCardRechargeOrderResponsePaymentMethod?
  handlerICCardRechargeOrderResponsePaymentMethod,
) {
  return handlerICCardRechargeOrderResponsePaymentMethod?.value;
}

String? handlerICCardRechargeOrderResponsePaymentMethodToJson(
  enums.HandlerICCardRechargeOrderResponsePaymentMethod
  handlerICCardRechargeOrderResponsePaymentMethod,
) {
  return handlerICCardRechargeOrderResponsePaymentMethod.value;
}

enums.HandlerICCardRechargeOrderResponsePaymentMethod
handlerICCardRechargeOrderResponsePaymentMethodFromJson(
  Object? handlerICCardRechargeOrderResponsePaymentMethod, [
  enums.HandlerICCardRechargeOrderResponsePaymentMethod? defaultValue,
]) {
  return enums.HandlerICCardRechargeOrderResponsePaymentMethod.values
          .firstWhereOrNull(
            (e) => e.value == handlerICCardRechargeOrderResponsePaymentMethod,
          ) ??
      defaultValue ??
      enums
          .HandlerICCardRechargeOrderResponsePaymentMethod
          .swaggerGeneratedUnknown;
}

enums.HandlerICCardRechargeOrderResponsePaymentMethod?
handlerICCardRechargeOrderResponsePaymentMethodNullableFromJson(
  Object? handlerICCardRechargeOrderResponsePaymentMethod, [
  enums.HandlerICCardRechargeOrderResponsePaymentMethod? defaultValue,
]) {
  if (handlerICCardRechargeOrderResponsePaymentMethod == null) {
    return null;
  }
  return enums.HandlerICCardRechargeOrderResponsePaymentMethod.values
          .firstWhereOrNull(
            (e) => e.value == handlerICCardRechargeOrderResponsePaymentMethod,
          ) ??
      defaultValue;
}

String handlerICCardRechargeOrderResponsePaymentMethodExplodedListToJson(
  List<enums.HandlerICCardRechargeOrderResponsePaymentMethod>?
  handlerICCardRechargeOrderResponsePaymentMethod,
) {
  return handlerICCardRechargeOrderResponsePaymentMethod
          ?.map((e) => e.value!)
          .join(',') ??
      '';
}

List<String> handlerICCardRechargeOrderResponsePaymentMethodListToJson(
  List<enums.HandlerICCardRechargeOrderResponsePaymentMethod>?
  handlerICCardRechargeOrderResponsePaymentMethod,
) {
  if (handlerICCardRechargeOrderResponsePaymentMethod == null) {
    return [];
  }

  return handlerICCardRechargeOrderResponsePaymentMethod
      .map((e) => e.value!)
      .toList();
}

List<enums.HandlerICCardRechargeOrderResponsePaymentMethod>
handlerICCardRechargeOrderResponsePaymentMethodListFromJson(
  List? handlerICCardRechargeOrderResponsePaymentMethod, [
  List<enums.HandlerICCardRechargeOrderResponsePaymentMethod>? defaultValue,
]) {
  if (handlerICCardRechargeOrderResponsePaymentMethod == null) {
    return defaultValue ?? [];
  }

  return handlerICCardRechargeOrderResponsePaymentMethod
      .map(
        (e) => handlerICCardRechargeOrderResponsePaymentMethodFromJson(
          e.toString(),
        ),
      )
      .toList();
}

List<enums.HandlerICCardRechargeOrderResponsePaymentMethod>?
handlerICCardRechargeOrderResponsePaymentMethodNullableListFromJson(
  List? handlerICCardRechargeOrderResponsePaymentMethod, [
  List<enums.HandlerICCardRechargeOrderResponsePaymentMethod>? defaultValue,
]) {
  if (handlerICCardRechargeOrderResponsePaymentMethod == null) {
    return defaultValue;
  }

  return handlerICCardRechargeOrderResponsePaymentMethod
      .map(
        (e) => handlerICCardRechargeOrderResponsePaymentMethodFromJson(
          e.toString(),
        ),
      )
      .toList();
}

String? handlerICCardRechargeOrderResponseRefundStatusNullableToJson(
  enums.HandlerICCardRechargeOrderResponseRefundStatus?
  handlerICCardRechargeOrderResponseRefundStatus,
) {
  return handlerICCardRechargeOrderResponseRefundStatus?.value;
}

String? handlerICCardRechargeOrderResponseRefundStatusToJson(
  enums.HandlerICCardRechargeOrderResponseRefundStatus
  handlerICCardRechargeOrderResponseRefundStatus,
) {
  return handlerICCardRechargeOrderResponseRefundStatus.value;
}

enums.HandlerICCardRechargeOrderResponseRefundStatus
handlerICCardRechargeOrderResponseRefundStatusFromJson(
  Object? handlerICCardRechargeOrderResponseRefundStatus, [
  enums.HandlerICCardRechargeOrderResponseRefundStatus? defaultValue,
]) {
  return enums.HandlerICCardRechargeOrderResponseRefundStatus.values
          .firstWhereOrNull(
            (e) => e.value == handlerICCardRechargeOrderResponseRefundStatus,
          ) ??
      defaultValue ??
      enums
          .HandlerICCardRechargeOrderResponseRefundStatus
          .swaggerGeneratedUnknown;
}

enums.HandlerICCardRechargeOrderResponseRefundStatus?
handlerICCardRechargeOrderResponseRefundStatusNullableFromJson(
  Object? handlerICCardRechargeOrderResponseRefundStatus, [
  enums.HandlerICCardRechargeOrderResponseRefundStatus? defaultValue,
]) {
  if (handlerICCardRechargeOrderResponseRefundStatus == null) {
    return null;
  }
  return enums.HandlerICCardRechargeOrderResponseRefundStatus.values
          .firstWhereOrNull(
            (e) => e.value == handlerICCardRechargeOrderResponseRefundStatus,
          ) ??
      defaultValue;
}

String handlerICCardRechargeOrderResponseRefundStatusExplodedListToJson(
  List<enums.HandlerICCardRechargeOrderResponseRefundStatus>?
  handlerICCardRechargeOrderResponseRefundStatus,
) {
  return handlerICCardRechargeOrderResponseRefundStatus
          ?.map((e) => e.value!)
          .join(',') ??
      '';
}

List<String> handlerICCardRechargeOrderResponseRefundStatusListToJson(
  List<enums.HandlerICCardRechargeOrderResponseRefundStatus>?
  handlerICCardRechargeOrderResponseRefundStatus,
) {
  if (handlerICCardRechargeOrderResponseRefundStatus == null) {
    return [];
  }

  return handlerICCardRechargeOrderResponseRefundStatus
      .map((e) => e.value!)
      .toList();
}

List<enums.HandlerICCardRechargeOrderResponseRefundStatus>
handlerICCardRechargeOrderResponseRefundStatusListFromJson(
  List? handlerICCardRechargeOrderResponseRefundStatus, [
  List<enums.HandlerICCardRechargeOrderResponseRefundStatus>? defaultValue,
]) {
  if (handlerICCardRechargeOrderResponseRefundStatus == null) {
    return defaultValue ?? [];
  }

  return handlerICCardRechargeOrderResponseRefundStatus
      .map(
        (e) => handlerICCardRechargeOrderResponseRefundStatusFromJson(
          e.toString(),
        ),
      )
      .toList();
}

List<enums.HandlerICCardRechargeOrderResponseRefundStatus>?
handlerICCardRechargeOrderResponseRefundStatusNullableListFromJson(
  List? handlerICCardRechargeOrderResponseRefundStatus, [
  List<enums.HandlerICCardRechargeOrderResponseRefundStatus>? defaultValue,
]) {
  if (handlerICCardRechargeOrderResponseRefundStatus == null) {
    return defaultValue;
  }

  return handlerICCardRechargeOrderResponseRefundStatus
      .map(
        (e) => handlerICCardRechargeOrderResponseRefundStatusFromJson(
          e.toString(),
        ),
      )
      .toList();
}

String? handlerICCardRechargeOrderResponseStatusNullableToJson(
  enums.HandlerICCardRechargeOrderResponseStatus?
  handlerICCardRechargeOrderResponseStatus,
) {
  return handlerICCardRechargeOrderResponseStatus?.value;
}

String? handlerICCardRechargeOrderResponseStatusToJson(
  enums.HandlerICCardRechargeOrderResponseStatus
  handlerICCardRechargeOrderResponseStatus,
) {
  return handlerICCardRechargeOrderResponseStatus.value;
}

enums.HandlerICCardRechargeOrderResponseStatus
handlerICCardRechargeOrderResponseStatusFromJson(
  Object? handlerICCardRechargeOrderResponseStatus, [
  enums.HandlerICCardRechargeOrderResponseStatus? defaultValue,
]) {
  return enums.HandlerICCardRechargeOrderResponseStatus.values.firstWhereOrNull(
        (e) => e.value == handlerICCardRechargeOrderResponseStatus,
      ) ??
      defaultValue ??
      enums.HandlerICCardRechargeOrderResponseStatus.swaggerGeneratedUnknown;
}

enums.HandlerICCardRechargeOrderResponseStatus?
handlerICCardRechargeOrderResponseStatusNullableFromJson(
  Object? handlerICCardRechargeOrderResponseStatus, [
  enums.HandlerICCardRechargeOrderResponseStatus? defaultValue,
]) {
  if (handlerICCardRechargeOrderResponseStatus == null) {
    return null;
  }
  return enums.HandlerICCardRechargeOrderResponseStatus.values.firstWhereOrNull(
        (e) => e.value == handlerICCardRechargeOrderResponseStatus,
      ) ??
      defaultValue;
}

String handlerICCardRechargeOrderResponseStatusExplodedListToJson(
  List<enums.HandlerICCardRechargeOrderResponseStatus>?
  handlerICCardRechargeOrderResponseStatus,
) {
  return handlerICCardRechargeOrderResponseStatus
          ?.map((e) => e.value!)
          .join(',') ??
      '';
}

List<String> handlerICCardRechargeOrderResponseStatusListToJson(
  List<enums.HandlerICCardRechargeOrderResponseStatus>?
  handlerICCardRechargeOrderResponseStatus,
) {
  if (handlerICCardRechargeOrderResponseStatus == null) {
    return [];
  }

  return handlerICCardRechargeOrderResponseStatus.map((e) => e.value!).toList();
}

List<enums.HandlerICCardRechargeOrderResponseStatus>
handlerICCardRechargeOrderResponseStatusListFromJson(
  List? handlerICCardRechargeOrderResponseStatus, [
  List<enums.HandlerICCardRechargeOrderResponseStatus>? defaultValue,
]) {
  if (handlerICCardRechargeOrderResponseStatus == null) {
    return defaultValue ?? [];
  }

  return handlerICCardRechargeOrderResponseStatus
      .map(
        (e) => handlerICCardRechargeOrderResponseStatusFromJson(e.toString()),
      )
      .toList();
}

List<enums.HandlerICCardRechargeOrderResponseStatus>?
handlerICCardRechargeOrderResponseStatusNullableListFromJson(
  List? handlerICCardRechargeOrderResponseStatus, [
  List<enums.HandlerICCardRechargeOrderResponseStatus>? defaultValue,
]) {
  if (handlerICCardRechargeOrderResponseStatus == null) {
    return defaultValue;
  }

  return handlerICCardRechargeOrderResponseStatus
      .map(
        (e) => handlerICCardRechargeOrderResponseStatusFromJson(e.toString()),
      )
      .toList();
}

String? handlerPartnerDeviceDetailResponseWaterLevelNullableToJson(
  enums.HandlerPartnerDeviceDetailResponseWaterLevel?
  handlerPartnerDeviceDetailResponseWaterLevel,
) {
  return handlerPartnerDeviceDetailResponseWaterLevel?.value;
}

String? handlerPartnerDeviceDetailResponseWaterLevelToJson(
  enums.HandlerPartnerDeviceDetailResponseWaterLevel
  handlerPartnerDeviceDetailResponseWaterLevel,
) {
  return handlerPartnerDeviceDetailResponseWaterLevel.value;
}

enums.HandlerPartnerDeviceDetailResponseWaterLevel
handlerPartnerDeviceDetailResponseWaterLevelFromJson(
  Object? handlerPartnerDeviceDetailResponseWaterLevel, [
  enums.HandlerPartnerDeviceDetailResponseWaterLevel? defaultValue,
]) {
  return enums.HandlerPartnerDeviceDetailResponseWaterLevel.values
          .firstWhereOrNull(
            (e) => e.value == handlerPartnerDeviceDetailResponseWaterLevel,
          ) ??
      defaultValue ??
      enums
          .HandlerPartnerDeviceDetailResponseWaterLevel
          .swaggerGeneratedUnknown;
}

enums.HandlerPartnerDeviceDetailResponseWaterLevel?
handlerPartnerDeviceDetailResponseWaterLevelNullableFromJson(
  Object? handlerPartnerDeviceDetailResponseWaterLevel, [
  enums.HandlerPartnerDeviceDetailResponseWaterLevel? defaultValue,
]) {
  if (handlerPartnerDeviceDetailResponseWaterLevel == null) {
    return null;
  }
  return enums.HandlerPartnerDeviceDetailResponseWaterLevel.values
          .firstWhereOrNull(
            (e) => e.value == handlerPartnerDeviceDetailResponseWaterLevel,
          ) ??
      defaultValue;
}

String handlerPartnerDeviceDetailResponseWaterLevelExplodedListToJson(
  List<enums.HandlerPartnerDeviceDetailResponseWaterLevel>?
  handlerPartnerDeviceDetailResponseWaterLevel,
) {
  return handlerPartnerDeviceDetailResponseWaterLevel
          ?.map((e) => e.value!)
          .join(',') ??
      '';
}

List<String> handlerPartnerDeviceDetailResponseWaterLevelListToJson(
  List<enums.HandlerPartnerDeviceDetailResponseWaterLevel>?
  handlerPartnerDeviceDetailResponseWaterLevel,
) {
  if (handlerPartnerDeviceDetailResponseWaterLevel == null) {
    return [];
  }

  return handlerPartnerDeviceDetailResponseWaterLevel
      .map((e) => e.value!)
      .toList();
}

List<enums.HandlerPartnerDeviceDetailResponseWaterLevel>
handlerPartnerDeviceDetailResponseWaterLevelListFromJson(
  List? handlerPartnerDeviceDetailResponseWaterLevel, [
  List<enums.HandlerPartnerDeviceDetailResponseWaterLevel>? defaultValue,
]) {
  if (handlerPartnerDeviceDetailResponseWaterLevel == null) {
    return defaultValue ?? [];
  }

  return handlerPartnerDeviceDetailResponseWaterLevel
      .map(
        (e) =>
            handlerPartnerDeviceDetailResponseWaterLevelFromJson(e.toString()),
      )
      .toList();
}

List<enums.HandlerPartnerDeviceDetailResponseWaterLevel>?
handlerPartnerDeviceDetailResponseWaterLevelNullableListFromJson(
  List? handlerPartnerDeviceDetailResponseWaterLevel, [
  List<enums.HandlerPartnerDeviceDetailResponseWaterLevel>? defaultValue,
]) {
  if (handlerPartnerDeviceDetailResponseWaterLevel == null) {
    return defaultValue;
  }

  return handlerPartnerDeviceDetailResponseWaterLevel
      .map(
        (e) =>
            handlerPartnerDeviceDetailResponseWaterLevelFromJson(e.toString()),
      )
      .toList();
}

String? handlerPartnerICCardRechargeRequestPaymentMethodNullableToJson(
  enums.HandlerPartnerICCardRechargeRequestPaymentMethod?
  handlerPartnerICCardRechargeRequestPaymentMethod,
) {
  return handlerPartnerICCardRechargeRequestPaymentMethod?.value;
}

String? handlerPartnerICCardRechargeRequestPaymentMethodToJson(
  enums.HandlerPartnerICCardRechargeRequestPaymentMethod
  handlerPartnerICCardRechargeRequestPaymentMethod,
) {
  return handlerPartnerICCardRechargeRequestPaymentMethod.value;
}

enums.HandlerPartnerICCardRechargeRequestPaymentMethod
handlerPartnerICCardRechargeRequestPaymentMethodFromJson(
  Object? handlerPartnerICCardRechargeRequestPaymentMethod, [
  enums.HandlerPartnerICCardRechargeRequestPaymentMethod? defaultValue,
]) {
  return enums.HandlerPartnerICCardRechargeRequestPaymentMethod.values
          .firstWhereOrNull(
            (e) => e.value == handlerPartnerICCardRechargeRequestPaymentMethod,
          ) ??
      defaultValue ??
      enums
          .HandlerPartnerICCardRechargeRequestPaymentMethod
          .swaggerGeneratedUnknown;
}

enums.HandlerPartnerICCardRechargeRequestPaymentMethod?
handlerPartnerICCardRechargeRequestPaymentMethodNullableFromJson(
  Object? handlerPartnerICCardRechargeRequestPaymentMethod, [
  enums.HandlerPartnerICCardRechargeRequestPaymentMethod? defaultValue,
]) {
  if (handlerPartnerICCardRechargeRequestPaymentMethod == null) {
    return null;
  }
  return enums.HandlerPartnerICCardRechargeRequestPaymentMethod.values
          .firstWhereOrNull(
            (e) => e.value == handlerPartnerICCardRechargeRequestPaymentMethod,
          ) ??
      defaultValue;
}

String handlerPartnerICCardRechargeRequestPaymentMethodExplodedListToJson(
  List<enums.HandlerPartnerICCardRechargeRequestPaymentMethod>?
  handlerPartnerICCardRechargeRequestPaymentMethod,
) {
  return handlerPartnerICCardRechargeRequestPaymentMethod
          ?.map((e) => e.value!)
          .join(',') ??
      '';
}

List<String> handlerPartnerICCardRechargeRequestPaymentMethodListToJson(
  List<enums.HandlerPartnerICCardRechargeRequestPaymentMethod>?
  handlerPartnerICCardRechargeRequestPaymentMethod,
) {
  if (handlerPartnerICCardRechargeRequestPaymentMethod == null) {
    return [];
  }

  return handlerPartnerICCardRechargeRequestPaymentMethod
      .map((e) => e.value!)
      .toList();
}

List<enums.HandlerPartnerICCardRechargeRequestPaymentMethod>
handlerPartnerICCardRechargeRequestPaymentMethodListFromJson(
  List? handlerPartnerICCardRechargeRequestPaymentMethod, [
  List<enums.HandlerPartnerICCardRechargeRequestPaymentMethod>? defaultValue,
]) {
  if (handlerPartnerICCardRechargeRequestPaymentMethod == null) {
    return defaultValue ?? [];
  }

  return handlerPartnerICCardRechargeRequestPaymentMethod
      .map(
        (e) => handlerPartnerICCardRechargeRequestPaymentMethodFromJson(
          e.toString(),
        ),
      )
      .toList();
}

List<enums.HandlerPartnerICCardRechargeRequestPaymentMethod>?
handlerPartnerICCardRechargeRequestPaymentMethodNullableListFromJson(
  List? handlerPartnerICCardRechargeRequestPaymentMethod, [
  List<enums.HandlerPartnerICCardRechargeRequestPaymentMethod>? defaultValue,
]) {
  if (handlerPartnerICCardRechargeRequestPaymentMethod == null) {
    return defaultValue;
  }

  return handlerPartnerICCardRechargeRequestPaymentMethod
      .map(
        (e) => handlerPartnerICCardRechargeRequestPaymentMethodFromJson(
          e.toString(),
        ),
      )
      .toList();
}

String? handlerPartnerICCardResponseStatusNullableToJson(
  enums.HandlerPartnerICCardResponseStatus? handlerPartnerICCardResponseStatus,
) {
  return handlerPartnerICCardResponseStatus?.value;
}

String? handlerPartnerICCardResponseStatusToJson(
  enums.HandlerPartnerICCardResponseStatus handlerPartnerICCardResponseStatus,
) {
  return handlerPartnerICCardResponseStatus.value;
}

enums.HandlerPartnerICCardResponseStatus
handlerPartnerICCardResponseStatusFromJson(
  Object? handlerPartnerICCardResponseStatus, [
  enums.HandlerPartnerICCardResponseStatus? defaultValue,
]) {
  return enums.HandlerPartnerICCardResponseStatus.values.firstWhereOrNull(
        (e) => e.value == handlerPartnerICCardResponseStatus,
      ) ??
      defaultValue ??
      enums.HandlerPartnerICCardResponseStatus.swaggerGeneratedUnknown;
}

enums.HandlerPartnerICCardResponseStatus?
handlerPartnerICCardResponseStatusNullableFromJson(
  Object? handlerPartnerICCardResponseStatus, [
  enums.HandlerPartnerICCardResponseStatus? defaultValue,
]) {
  if (handlerPartnerICCardResponseStatus == null) {
    return null;
  }
  return enums.HandlerPartnerICCardResponseStatus.values.firstWhereOrNull(
        (e) => e.value == handlerPartnerICCardResponseStatus,
      ) ??
      defaultValue;
}

String handlerPartnerICCardResponseStatusExplodedListToJson(
  List<enums.HandlerPartnerICCardResponseStatus>?
  handlerPartnerICCardResponseStatus,
) {
  return handlerPartnerICCardResponseStatus?.map((e) => e.value!).join(',') ??
      '';
}

List<String> handlerPartnerICCardResponseStatusListToJson(
  List<enums.HandlerPartnerICCardResponseStatus>?
  handlerPartnerICCardResponseStatus,
) {
  if (handlerPartnerICCardResponseStatus == null) {
    return [];
  }

  return handlerPartnerICCardResponseStatus.map((e) => e.value!).toList();
}

List<enums.HandlerPartnerICCardResponseStatus>
handlerPartnerICCardResponseStatusListFromJson(
  List? handlerPartnerICCardResponseStatus, [
  List<enums.HandlerPartnerICCardResponseStatus>? defaultValue,
]) {
  if (handlerPartnerICCardResponseStatus == null) {
    return defaultValue ?? [];
  }

  return handlerPartnerICCardResponseStatus
      .map((e) => handlerPartnerICCardResponseStatusFromJson(e.toString()))
      .toList();
}

List<enums.HandlerPartnerICCardResponseStatus>?
handlerPartnerICCardResponseStatusNullableListFromJson(
  List? handlerPartnerICCardResponseStatus, [
  List<enums.HandlerPartnerICCardResponseStatus>? defaultValue,
]) {
  if (handlerPartnerICCardResponseStatus == null) {
    return defaultValue;
  }

  return handlerPartnerICCardResponseStatus
      .map((e) => handlerPartnerICCardResponseStatusFromJson(e.toString()))
      .toList();
}

String? handlerPartnerPaymentMethodsResponsePaymentMethodsNullableToJson(
  enums.HandlerPartnerPaymentMethodsResponsePaymentMethods?
  handlerPartnerPaymentMethodsResponsePaymentMethods,
) {
  return handlerPartnerPaymentMethodsResponsePaymentMethods?.value;
}

String? handlerPartnerPaymentMethodsResponsePaymentMethodsToJson(
  enums.HandlerPartnerPaymentMethodsResponsePaymentMethods
  handlerPartnerPaymentMethodsResponsePaymentMethods,
) {
  return handlerPartnerPaymentMethodsResponsePaymentMethods.value;
}

enums.HandlerPartnerPaymentMethodsResponsePaymentMethods
handlerPartnerPaymentMethodsResponsePaymentMethodsFromJson(
  Object? handlerPartnerPaymentMethodsResponsePaymentMethods, [
  enums.HandlerPartnerPaymentMethodsResponsePaymentMethods? defaultValue,
]) {
  return enums.HandlerPartnerPaymentMethodsResponsePaymentMethods.values
          .firstWhereOrNull(
            (e) =>
                e.value == handlerPartnerPaymentMethodsResponsePaymentMethods,
          ) ??
      defaultValue ??
      enums
          .HandlerPartnerPaymentMethodsResponsePaymentMethods
          .swaggerGeneratedUnknown;
}

enums.HandlerPartnerPaymentMethodsResponsePaymentMethods?
handlerPartnerPaymentMethodsResponsePaymentMethodsNullableFromJson(
  Object? handlerPartnerPaymentMethodsResponsePaymentMethods, [
  enums.HandlerPartnerPaymentMethodsResponsePaymentMethods? defaultValue,
]) {
  if (handlerPartnerPaymentMethodsResponsePaymentMethods == null) {
    return null;
  }
  return enums.HandlerPartnerPaymentMethodsResponsePaymentMethods.values
          .firstWhereOrNull(
            (e) =>
                e.value == handlerPartnerPaymentMethodsResponsePaymentMethods,
          ) ??
      defaultValue;
}

String handlerPartnerPaymentMethodsResponsePaymentMethodsExplodedListToJson(
  List<enums.HandlerPartnerPaymentMethodsResponsePaymentMethods>?
  handlerPartnerPaymentMethodsResponsePaymentMethods,
) {
  return handlerPartnerPaymentMethodsResponsePaymentMethods
          ?.map((e) => e.value!)
          .join(',') ??
      '';
}

List<String> handlerPartnerPaymentMethodsResponsePaymentMethodsListToJson(
  List<enums.HandlerPartnerPaymentMethodsResponsePaymentMethods>?
  handlerPartnerPaymentMethodsResponsePaymentMethods,
) {
  if (handlerPartnerPaymentMethodsResponsePaymentMethods == null) {
    return [];
  }

  return handlerPartnerPaymentMethodsResponsePaymentMethods
      .map((e) => e.value!)
      .toList();
}

List<enums.HandlerPartnerPaymentMethodsResponsePaymentMethods>
handlerPartnerPaymentMethodsResponsePaymentMethodsListFromJson(
  List? handlerPartnerPaymentMethodsResponsePaymentMethods, [
  List<enums.HandlerPartnerPaymentMethodsResponsePaymentMethods>? defaultValue,
]) {
  if (handlerPartnerPaymentMethodsResponsePaymentMethods == null) {
    return defaultValue ?? [];
  }

  return handlerPartnerPaymentMethodsResponsePaymentMethods
      .map(
        (e) => handlerPartnerPaymentMethodsResponsePaymentMethodsFromJson(
          e.toString(),
        ),
      )
      .toList();
}

List<enums.HandlerPartnerPaymentMethodsResponsePaymentMethods>?
handlerPartnerPaymentMethodsResponsePaymentMethodsNullableListFromJson(
  List? handlerPartnerPaymentMethodsResponsePaymentMethods, [
  List<enums.HandlerPartnerPaymentMethodsResponsePaymentMethods>? defaultValue,
]) {
  if (handlerPartnerPaymentMethodsResponsePaymentMethods == null) {
    return defaultValue;
  }

  return handlerPartnerPaymentMethodsResponsePaymentMethods
      .map(
        (e) => handlerPartnerPaymentMethodsResponsePaymentMethodsFromJson(
          e.toString(),
        ),
      )
      .toList();
}

String? handlerPartnerPayoutAccountSaveRequestRecipientTypeNullableToJson(
  enums.HandlerPartnerPayoutAccountSaveRequestRecipientType?
  handlerPartnerPayoutAccountSaveRequestRecipientType,
) {
  return handlerPartnerPayoutAccountSaveRequestRecipientType?.value;
}

String? handlerPartnerPayoutAccountSaveRequestRecipientTypeToJson(
  enums.HandlerPartnerPayoutAccountSaveRequestRecipientType
  handlerPartnerPayoutAccountSaveRequestRecipientType,
) {
  return handlerPartnerPayoutAccountSaveRequestRecipientType.value;
}

enums.HandlerPartnerPayoutAccountSaveRequestRecipientType
handlerPartnerPayoutAccountSaveRequestRecipientTypeFromJson(
  Object? handlerPartnerPayoutAccountSaveRequestRecipientType, [
  enums.HandlerPartnerPayoutAccountSaveRequestRecipientType? defaultValue,
]) {
  return enums.HandlerPartnerPayoutAccountSaveRequestRecipientType.values
          .firstWhereOrNull(
            (e) =>
                e.value == handlerPartnerPayoutAccountSaveRequestRecipientType,
          ) ??
      defaultValue ??
      enums
          .HandlerPartnerPayoutAccountSaveRequestRecipientType
          .swaggerGeneratedUnknown;
}

enums.HandlerPartnerPayoutAccountSaveRequestRecipientType?
handlerPartnerPayoutAccountSaveRequestRecipientTypeNullableFromJson(
  Object? handlerPartnerPayoutAccountSaveRequestRecipientType, [
  enums.HandlerPartnerPayoutAccountSaveRequestRecipientType? defaultValue,
]) {
  if (handlerPartnerPayoutAccountSaveRequestRecipientType == null) {
    return null;
  }
  return enums.HandlerPartnerPayoutAccountSaveRequestRecipientType.values
          .firstWhereOrNull(
            (e) =>
                e.value == handlerPartnerPayoutAccountSaveRequestRecipientType,
          ) ??
      defaultValue;
}

String handlerPartnerPayoutAccountSaveRequestRecipientTypeExplodedListToJson(
  List<enums.HandlerPartnerPayoutAccountSaveRequestRecipientType>?
  handlerPartnerPayoutAccountSaveRequestRecipientType,
) {
  return handlerPartnerPayoutAccountSaveRequestRecipientType
          ?.map((e) => e.value!)
          .join(',') ??
      '';
}

List<String> handlerPartnerPayoutAccountSaveRequestRecipientTypeListToJson(
  List<enums.HandlerPartnerPayoutAccountSaveRequestRecipientType>?
  handlerPartnerPayoutAccountSaveRequestRecipientType,
) {
  if (handlerPartnerPayoutAccountSaveRequestRecipientType == null) {
    return [];
  }

  return handlerPartnerPayoutAccountSaveRequestRecipientType
      .map((e) => e.value!)
      .toList();
}

List<enums.HandlerPartnerPayoutAccountSaveRequestRecipientType>
handlerPartnerPayoutAccountSaveRequestRecipientTypeListFromJson(
  List? handlerPartnerPayoutAccountSaveRequestRecipientType, [
  List<enums.HandlerPartnerPayoutAccountSaveRequestRecipientType>? defaultValue,
]) {
  if (handlerPartnerPayoutAccountSaveRequestRecipientType == null) {
    return defaultValue ?? [];
  }

  return handlerPartnerPayoutAccountSaveRequestRecipientType
      .map(
        (e) => handlerPartnerPayoutAccountSaveRequestRecipientTypeFromJson(
          e.toString(),
        ),
      )
      .toList();
}

List<enums.HandlerPartnerPayoutAccountSaveRequestRecipientType>?
handlerPartnerPayoutAccountSaveRequestRecipientTypeNullableListFromJson(
  List? handlerPartnerPayoutAccountSaveRequestRecipientType, [
  List<enums.HandlerPartnerPayoutAccountSaveRequestRecipientType>? defaultValue,
]) {
  if (handlerPartnerPayoutAccountSaveRequestRecipientType == null) {
    return defaultValue;
  }

  return handlerPartnerPayoutAccountSaveRequestRecipientType
      .map(
        (e) => handlerPartnerPayoutAccountSaveRequestRecipientTypeFromJson(
          e.toString(),
        ),
      )
      .toList();
}

String? handlerPartnerWorkOrderCreateRequestProblemTypeNullableToJson(
  enums.HandlerPartnerWorkOrderCreateRequestProblemType?
  handlerPartnerWorkOrderCreateRequestProblemType,
) {
  return handlerPartnerWorkOrderCreateRequestProblemType?.value;
}

String? handlerPartnerWorkOrderCreateRequestProblemTypeToJson(
  enums.HandlerPartnerWorkOrderCreateRequestProblemType
  handlerPartnerWorkOrderCreateRequestProblemType,
) {
  return handlerPartnerWorkOrderCreateRequestProblemType.value;
}

enums.HandlerPartnerWorkOrderCreateRequestProblemType
handlerPartnerWorkOrderCreateRequestProblemTypeFromJson(
  Object? handlerPartnerWorkOrderCreateRequestProblemType, [
  enums.HandlerPartnerWorkOrderCreateRequestProblemType? defaultValue,
]) {
  return enums.HandlerPartnerWorkOrderCreateRequestProblemType.values
          .firstWhereOrNull(
            (e) => e.value == handlerPartnerWorkOrderCreateRequestProblemType,
          ) ??
      defaultValue ??
      enums
          .HandlerPartnerWorkOrderCreateRequestProblemType
          .swaggerGeneratedUnknown;
}

enums.HandlerPartnerWorkOrderCreateRequestProblemType?
handlerPartnerWorkOrderCreateRequestProblemTypeNullableFromJson(
  Object? handlerPartnerWorkOrderCreateRequestProblemType, [
  enums.HandlerPartnerWorkOrderCreateRequestProblemType? defaultValue,
]) {
  if (handlerPartnerWorkOrderCreateRequestProblemType == null) {
    return null;
  }
  return enums.HandlerPartnerWorkOrderCreateRequestProblemType.values
          .firstWhereOrNull(
            (e) => e.value == handlerPartnerWorkOrderCreateRequestProblemType,
          ) ??
      defaultValue;
}

String handlerPartnerWorkOrderCreateRequestProblemTypeExplodedListToJson(
  List<enums.HandlerPartnerWorkOrderCreateRequestProblemType>?
  handlerPartnerWorkOrderCreateRequestProblemType,
) {
  return handlerPartnerWorkOrderCreateRequestProblemType
          ?.map((e) => e.value!)
          .join(',') ??
      '';
}

List<String> handlerPartnerWorkOrderCreateRequestProblemTypeListToJson(
  List<enums.HandlerPartnerWorkOrderCreateRequestProblemType>?
  handlerPartnerWorkOrderCreateRequestProblemType,
) {
  if (handlerPartnerWorkOrderCreateRequestProblemType == null) {
    return [];
  }

  return handlerPartnerWorkOrderCreateRequestProblemType
      .map((e) => e.value!)
      .toList();
}

List<enums.HandlerPartnerWorkOrderCreateRequestProblemType>
handlerPartnerWorkOrderCreateRequestProblemTypeListFromJson(
  List? handlerPartnerWorkOrderCreateRequestProblemType, [
  List<enums.HandlerPartnerWorkOrderCreateRequestProblemType>? defaultValue,
]) {
  if (handlerPartnerWorkOrderCreateRequestProblemType == null) {
    return defaultValue ?? [];
  }

  return handlerPartnerWorkOrderCreateRequestProblemType
      .map(
        (e) => handlerPartnerWorkOrderCreateRequestProblemTypeFromJson(
          e.toString(),
        ),
      )
      .toList();
}

List<enums.HandlerPartnerWorkOrderCreateRequestProblemType>?
handlerPartnerWorkOrderCreateRequestProblemTypeNullableListFromJson(
  List? handlerPartnerWorkOrderCreateRequestProblemType, [
  List<enums.HandlerPartnerWorkOrderCreateRequestProblemType>? defaultValue,
]) {
  if (handlerPartnerWorkOrderCreateRequestProblemType == null) {
    return defaultValue;
  }

  return handlerPartnerWorkOrderCreateRequestProblemType
      .map(
        (e) => handlerPartnerWorkOrderCreateRequestProblemTypeFromJson(
          e.toString(),
        ),
      )
      .toList();
}

String? handlerPushTokenSaveRequestLocaleNullableToJson(
  enums.HandlerPushTokenSaveRequestLocale? handlerPushTokenSaveRequestLocale,
) {
  return handlerPushTokenSaveRequestLocale?.value;
}

String? handlerPushTokenSaveRequestLocaleToJson(
  enums.HandlerPushTokenSaveRequestLocale handlerPushTokenSaveRequestLocale,
) {
  return handlerPushTokenSaveRequestLocale.value;
}

enums.HandlerPushTokenSaveRequestLocale
handlerPushTokenSaveRequestLocaleFromJson(
  Object? handlerPushTokenSaveRequestLocale, [
  enums.HandlerPushTokenSaveRequestLocale? defaultValue,
]) {
  return enums.HandlerPushTokenSaveRequestLocale.values.firstWhereOrNull(
        (e) => e.value == handlerPushTokenSaveRequestLocale,
      ) ??
      defaultValue ??
      enums.HandlerPushTokenSaveRequestLocale.swaggerGeneratedUnknown;
}

enums.HandlerPushTokenSaveRequestLocale?
handlerPushTokenSaveRequestLocaleNullableFromJson(
  Object? handlerPushTokenSaveRequestLocale, [
  enums.HandlerPushTokenSaveRequestLocale? defaultValue,
]) {
  if (handlerPushTokenSaveRequestLocale == null) {
    return null;
  }
  return enums.HandlerPushTokenSaveRequestLocale.values.firstWhereOrNull(
        (e) => e.value == handlerPushTokenSaveRequestLocale,
      ) ??
      defaultValue;
}

String handlerPushTokenSaveRequestLocaleExplodedListToJson(
  List<enums.HandlerPushTokenSaveRequestLocale>?
  handlerPushTokenSaveRequestLocale,
) {
  return handlerPushTokenSaveRequestLocale?.map((e) => e.value!).join(',') ??
      '';
}

List<String> handlerPushTokenSaveRequestLocaleListToJson(
  List<enums.HandlerPushTokenSaveRequestLocale>?
  handlerPushTokenSaveRequestLocale,
) {
  if (handlerPushTokenSaveRequestLocale == null) {
    return [];
  }

  return handlerPushTokenSaveRequestLocale.map((e) => e.value!).toList();
}

List<enums.HandlerPushTokenSaveRequestLocale>
handlerPushTokenSaveRequestLocaleListFromJson(
  List? handlerPushTokenSaveRequestLocale, [
  List<enums.HandlerPushTokenSaveRequestLocale>? defaultValue,
]) {
  if (handlerPushTokenSaveRequestLocale == null) {
    return defaultValue ?? [];
  }

  return handlerPushTokenSaveRequestLocale
      .map((e) => handlerPushTokenSaveRequestLocaleFromJson(e.toString()))
      .toList();
}

List<enums.HandlerPushTokenSaveRequestLocale>?
handlerPushTokenSaveRequestLocaleNullableListFromJson(
  List? handlerPushTokenSaveRequestLocale, [
  List<enums.HandlerPushTokenSaveRequestLocale>? defaultValue,
]) {
  if (handlerPushTokenSaveRequestLocale == null) {
    return defaultValue;
  }

  return handlerPushTokenSaveRequestLocale
      .map((e) => handlerPushTokenSaveRequestLocaleFromJson(e.toString()))
      .toList();
}

String? handlerPushTokenSaveRequestPlatformNullableToJson(
  enums.HandlerPushTokenSaveRequestPlatform?
  handlerPushTokenSaveRequestPlatform,
) {
  return handlerPushTokenSaveRequestPlatform?.value;
}

String? handlerPushTokenSaveRequestPlatformToJson(
  enums.HandlerPushTokenSaveRequestPlatform handlerPushTokenSaveRequestPlatform,
) {
  return handlerPushTokenSaveRequestPlatform.value;
}

enums.HandlerPushTokenSaveRequestPlatform
handlerPushTokenSaveRequestPlatformFromJson(
  Object? handlerPushTokenSaveRequestPlatform, [
  enums.HandlerPushTokenSaveRequestPlatform? defaultValue,
]) {
  return enums.HandlerPushTokenSaveRequestPlatform.values.firstWhereOrNull(
        (e) => e.value == handlerPushTokenSaveRequestPlatform,
      ) ??
      defaultValue ??
      enums.HandlerPushTokenSaveRequestPlatform.swaggerGeneratedUnknown;
}

enums.HandlerPushTokenSaveRequestPlatform?
handlerPushTokenSaveRequestPlatformNullableFromJson(
  Object? handlerPushTokenSaveRequestPlatform, [
  enums.HandlerPushTokenSaveRequestPlatform? defaultValue,
]) {
  if (handlerPushTokenSaveRequestPlatform == null) {
    return null;
  }
  return enums.HandlerPushTokenSaveRequestPlatform.values.firstWhereOrNull(
        (e) => e.value == handlerPushTokenSaveRequestPlatform,
      ) ??
      defaultValue;
}

String handlerPushTokenSaveRequestPlatformExplodedListToJson(
  List<enums.HandlerPushTokenSaveRequestPlatform>?
  handlerPushTokenSaveRequestPlatform,
) {
  return handlerPushTokenSaveRequestPlatform?.map((e) => e.value!).join(',') ??
      '';
}

List<String> handlerPushTokenSaveRequestPlatformListToJson(
  List<enums.HandlerPushTokenSaveRequestPlatform>?
  handlerPushTokenSaveRequestPlatform,
) {
  if (handlerPushTokenSaveRequestPlatform == null) {
    return [];
  }

  return handlerPushTokenSaveRequestPlatform.map((e) => e.value!).toList();
}

List<enums.HandlerPushTokenSaveRequestPlatform>
handlerPushTokenSaveRequestPlatformListFromJson(
  List? handlerPushTokenSaveRequestPlatform, [
  List<enums.HandlerPushTokenSaveRequestPlatform>? defaultValue,
]) {
  if (handlerPushTokenSaveRequestPlatform == null) {
    return defaultValue ?? [];
  }

  return handlerPushTokenSaveRequestPlatform
      .map((e) => handlerPushTokenSaveRequestPlatformFromJson(e.toString()))
      .toList();
}

List<enums.HandlerPushTokenSaveRequestPlatform>?
handlerPushTokenSaveRequestPlatformNullableListFromJson(
  List? handlerPushTokenSaveRequestPlatform, [
  List<enums.HandlerPushTokenSaveRequestPlatform>? defaultValue,
]) {
  if (handlerPushTokenSaveRequestPlatform == null) {
    return defaultValue;
  }

  return handlerPushTokenSaveRequestPlatform
      .map((e) => handlerPushTokenSaveRequestPlatformFromJson(e.toString()))
      .toList();
}

String? handlerRechargePaymentSessionResponseProviderNullableToJson(
  enums.HandlerRechargePaymentSessionResponseProvider?
  handlerRechargePaymentSessionResponseProvider,
) {
  return handlerRechargePaymentSessionResponseProvider?.value;
}

String? handlerRechargePaymentSessionResponseProviderToJson(
  enums.HandlerRechargePaymentSessionResponseProvider
  handlerRechargePaymentSessionResponseProvider,
) {
  return handlerRechargePaymentSessionResponseProvider.value;
}

enums.HandlerRechargePaymentSessionResponseProvider
handlerRechargePaymentSessionResponseProviderFromJson(
  Object? handlerRechargePaymentSessionResponseProvider, [
  enums.HandlerRechargePaymentSessionResponseProvider? defaultValue,
]) {
  return enums.HandlerRechargePaymentSessionResponseProvider.values
          .firstWhereOrNull(
            (e) => e.value == handlerRechargePaymentSessionResponseProvider,
          ) ??
      defaultValue ??
      enums
          .HandlerRechargePaymentSessionResponseProvider
          .swaggerGeneratedUnknown;
}

enums.HandlerRechargePaymentSessionResponseProvider?
handlerRechargePaymentSessionResponseProviderNullableFromJson(
  Object? handlerRechargePaymentSessionResponseProvider, [
  enums.HandlerRechargePaymentSessionResponseProvider? defaultValue,
]) {
  if (handlerRechargePaymentSessionResponseProvider == null) {
    return null;
  }
  return enums.HandlerRechargePaymentSessionResponseProvider.values
          .firstWhereOrNull(
            (e) => e.value == handlerRechargePaymentSessionResponseProvider,
          ) ??
      defaultValue;
}

String handlerRechargePaymentSessionResponseProviderExplodedListToJson(
  List<enums.HandlerRechargePaymentSessionResponseProvider>?
  handlerRechargePaymentSessionResponseProvider,
) {
  return handlerRechargePaymentSessionResponseProvider
          ?.map((e) => e.value!)
          .join(',') ??
      '';
}

List<String> handlerRechargePaymentSessionResponseProviderListToJson(
  List<enums.HandlerRechargePaymentSessionResponseProvider>?
  handlerRechargePaymentSessionResponseProvider,
) {
  if (handlerRechargePaymentSessionResponseProvider == null) {
    return [];
  }

  return handlerRechargePaymentSessionResponseProvider
      .map((e) => e.value!)
      .toList();
}

List<enums.HandlerRechargePaymentSessionResponseProvider>
handlerRechargePaymentSessionResponseProviderListFromJson(
  List? handlerRechargePaymentSessionResponseProvider, [
  List<enums.HandlerRechargePaymentSessionResponseProvider>? defaultValue,
]) {
  if (handlerRechargePaymentSessionResponseProvider == null) {
    return defaultValue ?? [];
  }

  return handlerRechargePaymentSessionResponseProvider
      .map(
        (e) =>
            handlerRechargePaymentSessionResponseProviderFromJson(e.toString()),
      )
      .toList();
}

List<enums.HandlerRechargePaymentSessionResponseProvider>?
handlerRechargePaymentSessionResponseProviderNullableListFromJson(
  List? handlerRechargePaymentSessionResponseProvider, [
  List<enums.HandlerRechargePaymentSessionResponseProvider>? defaultValue,
]) {
  if (handlerRechargePaymentSessionResponseProvider == null) {
    return defaultValue;
  }

  return handlerRechargePaymentSessionResponseProvider
      .map(
        (e) =>
            handlerRechargePaymentSessionResponseProviderFromJson(e.toString()),
      )
      .toList();
}

String? handlerWorkOrderInstallationDeviceFilterModuleNullableToJson(
  enums.HandlerWorkOrderInstallationDeviceFilterModule?
  handlerWorkOrderInstallationDeviceFilterModule,
) {
  return handlerWorkOrderInstallationDeviceFilterModule?.value;
}

String? handlerWorkOrderInstallationDeviceFilterModuleToJson(
  enums.HandlerWorkOrderInstallationDeviceFilterModule
  handlerWorkOrderInstallationDeviceFilterModule,
) {
  return handlerWorkOrderInstallationDeviceFilterModule.value;
}

enums.HandlerWorkOrderInstallationDeviceFilterModule
handlerWorkOrderInstallationDeviceFilterModuleFromJson(
  Object? handlerWorkOrderInstallationDeviceFilterModule, [
  enums.HandlerWorkOrderInstallationDeviceFilterModule? defaultValue,
]) {
  return enums.HandlerWorkOrderInstallationDeviceFilterModule.values
          .firstWhereOrNull(
            (e) => e.value == handlerWorkOrderInstallationDeviceFilterModule,
          ) ??
      defaultValue ??
      enums
          .HandlerWorkOrderInstallationDeviceFilterModule
          .swaggerGeneratedUnknown;
}

enums.HandlerWorkOrderInstallationDeviceFilterModule?
handlerWorkOrderInstallationDeviceFilterModuleNullableFromJson(
  Object? handlerWorkOrderInstallationDeviceFilterModule, [
  enums.HandlerWorkOrderInstallationDeviceFilterModule? defaultValue,
]) {
  if (handlerWorkOrderInstallationDeviceFilterModule == null) {
    return null;
  }
  return enums.HandlerWorkOrderInstallationDeviceFilterModule.values
          .firstWhereOrNull(
            (e) => e.value == handlerWorkOrderInstallationDeviceFilterModule,
          ) ??
      defaultValue;
}

String handlerWorkOrderInstallationDeviceFilterModuleExplodedListToJson(
  List<enums.HandlerWorkOrderInstallationDeviceFilterModule>?
  handlerWorkOrderInstallationDeviceFilterModule,
) {
  return handlerWorkOrderInstallationDeviceFilterModule
          ?.map((e) => e.value!)
          .join(',') ??
      '';
}

List<String> handlerWorkOrderInstallationDeviceFilterModuleListToJson(
  List<enums.HandlerWorkOrderInstallationDeviceFilterModule>?
  handlerWorkOrderInstallationDeviceFilterModule,
) {
  if (handlerWorkOrderInstallationDeviceFilterModule == null) {
    return [];
  }

  return handlerWorkOrderInstallationDeviceFilterModule
      .map((e) => e.value!)
      .toList();
}

List<enums.HandlerWorkOrderInstallationDeviceFilterModule>
handlerWorkOrderInstallationDeviceFilterModuleListFromJson(
  List? handlerWorkOrderInstallationDeviceFilterModule, [
  List<enums.HandlerWorkOrderInstallationDeviceFilterModule>? defaultValue,
]) {
  if (handlerWorkOrderInstallationDeviceFilterModule == null) {
    return defaultValue ?? [];
  }

  return handlerWorkOrderInstallationDeviceFilterModule
      .map(
        (e) => handlerWorkOrderInstallationDeviceFilterModuleFromJson(
          e.toString(),
        ),
      )
      .toList();
}

List<enums.HandlerWorkOrderInstallationDeviceFilterModule>?
handlerWorkOrderInstallationDeviceFilterModuleNullableListFromJson(
  List? handlerWorkOrderInstallationDeviceFilterModule, [
  List<enums.HandlerWorkOrderInstallationDeviceFilterModule>? defaultValue,
]) {
  if (handlerWorkOrderInstallationDeviceFilterModule == null) {
    return defaultValue;
  }

  return handlerWorkOrderInstallationDeviceFilterModule
      .map(
        (e) => handlerWorkOrderInstallationDeviceFilterModuleFromJson(
          e.toString(),
        ),
      )
      .toList();
}

String? partnerDevicesGetOwnershipNullableToJson(
  enums.PartnerDevicesGetOwnership? partnerDevicesGetOwnership,
) {
  return partnerDevicesGetOwnership?.value;
}

String? partnerDevicesGetOwnershipToJson(
  enums.PartnerDevicesGetOwnership partnerDevicesGetOwnership,
) {
  return partnerDevicesGetOwnership.value;
}

enums.PartnerDevicesGetOwnership partnerDevicesGetOwnershipFromJson(
  Object? partnerDevicesGetOwnership, [
  enums.PartnerDevicesGetOwnership? defaultValue,
]) {
  return enums.PartnerDevicesGetOwnership.values.firstWhereOrNull(
        (e) => e.value == partnerDevicesGetOwnership,
      ) ??
      defaultValue ??
      enums.PartnerDevicesGetOwnership.swaggerGeneratedUnknown;
}

enums.PartnerDevicesGetOwnership? partnerDevicesGetOwnershipNullableFromJson(
  Object? partnerDevicesGetOwnership, [
  enums.PartnerDevicesGetOwnership? defaultValue,
]) {
  if (partnerDevicesGetOwnership == null) {
    return null;
  }
  return enums.PartnerDevicesGetOwnership.values.firstWhereOrNull(
        (e) => e.value == partnerDevicesGetOwnership,
      ) ??
      defaultValue;
}

String partnerDevicesGetOwnershipExplodedListToJson(
  List<enums.PartnerDevicesGetOwnership>? partnerDevicesGetOwnership,
) {
  return partnerDevicesGetOwnership?.map((e) => e.value!).join(',') ?? '';
}

List<String> partnerDevicesGetOwnershipListToJson(
  List<enums.PartnerDevicesGetOwnership>? partnerDevicesGetOwnership,
) {
  if (partnerDevicesGetOwnership == null) {
    return [];
  }

  return partnerDevicesGetOwnership.map((e) => e.value!).toList();
}

List<enums.PartnerDevicesGetOwnership> partnerDevicesGetOwnershipListFromJson(
  List? partnerDevicesGetOwnership, [
  List<enums.PartnerDevicesGetOwnership>? defaultValue,
]) {
  if (partnerDevicesGetOwnership == null) {
    return defaultValue ?? [];
  }

  return partnerDevicesGetOwnership
      .map((e) => partnerDevicesGetOwnershipFromJson(e.toString()))
      .toList();
}

List<enums.PartnerDevicesGetOwnership>?
partnerDevicesGetOwnershipNullableListFromJson(
  List? partnerDevicesGetOwnership, [
  List<enums.PartnerDevicesGetOwnership>? defaultValue,
]) {
  if (partnerDevicesGetOwnership == null) {
    return defaultValue;
  }

  return partnerDevicesGetOwnership
      .map((e) => partnerDevicesGetOwnershipFromJson(e.toString()))
      .toList();
}

String? partnerDevicesGetNetworkStatusNullableToJson(
  enums.PartnerDevicesGetNetworkStatus? partnerDevicesGetNetworkStatus,
) {
  return partnerDevicesGetNetworkStatus?.value;
}

String? partnerDevicesGetNetworkStatusToJson(
  enums.PartnerDevicesGetNetworkStatus partnerDevicesGetNetworkStatus,
) {
  return partnerDevicesGetNetworkStatus.value;
}

enums.PartnerDevicesGetNetworkStatus partnerDevicesGetNetworkStatusFromJson(
  Object? partnerDevicesGetNetworkStatus, [
  enums.PartnerDevicesGetNetworkStatus? defaultValue,
]) {
  return enums.PartnerDevicesGetNetworkStatus.values.firstWhereOrNull(
        (e) => e.value == partnerDevicesGetNetworkStatus,
      ) ??
      defaultValue ??
      enums.PartnerDevicesGetNetworkStatus.swaggerGeneratedUnknown;
}

enums.PartnerDevicesGetNetworkStatus?
partnerDevicesGetNetworkStatusNullableFromJson(
  Object? partnerDevicesGetNetworkStatus, [
  enums.PartnerDevicesGetNetworkStatus? defaultValue,
]) {
  if (partnerDevicesGetNetworkStatus == null) {
    return null;
  }
  return enums.PartnerDevicesGetNetworkStatus.values.firstWhereOrNull(
        (e) => e.value == partnerDevicesGetNetworkStatus,
      ) ??
      defaultValue;
}

String partnerDevicesGetNetworkStatusExplodedListToJson(
  List<enums.PartnerDevicesGetNetworkStatus>? partnerDevicesGetNetworkStatus,
) {
  return partnerDevicesGetNetworkStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> partnerDevicesGetNetworkStatusListToJson(
  List<enums.PartnerDevicesGetNetworkStatus>? partnerDevicesGetNetworkStatus,
) {
  if (partnerDevicesGetNetworkStatus == null) {
    return [];
  }

  return partnerDevicesGetNetworkStatus.map((e) => e.value!).toList();
}

List<enums.PartnerDevicesGetNetworkStatus>
partnerDevicesGetNetworkStatusListFromJson(
  List? partnerDevicesGetNetworkStatus, [
  List<enums.PartnerDevicesGetNetworkStatus>? defaultValue,
]) {
  if (partnerDevicesGetNetworkStatus == null) {
    return defaultValue ?? [];
  }

  return partnerDevicesGetNetworkStatus
      .map((e) => partnerDevicesGetNetworkStatusFromJson(e.toString()))
      .toList();
}

List<enums.PartnerDevicesGetNetworkStatus>?
partnerDevicesGetNetworkStatusNullableListFromJson(
  List? partnerDevicesGetNetworkStatus, [
  List<enums.PartnerDevicesGetNetworkStatus>? defaultValue,
]) {
  if (partnerDevicesGetNetworkStatus == null) {
    return defaultValue;
  }

  return partnerDevicesGetNetworkStatus
      .map((e) => partnerDevicesGetNetworkStatusFromJson(e.toString()))
      .toList();
}

String? partnerDevicesGetRunStatusNullableToJson(
  enums.PartnerDevicesGetRunStatus? partnerDevicesGetRunStatus,
) {
  return partnerDevicesGetRunStatus?.value;
}

String? partnerDevicesGetRunStatusToJson(
  enums.PartnerDevicesGetRunStatus partnerDevicesGetRunStatus,
) {
  return partnerDevicesGetRunStatus.value;
}

enums.PartnerDevicesGetRunStatus partnerDevicesGetRunStatusFromJson(
  Object? partnerDevicesGetRunStatus, [
  enums.PartnerDevicesGetRunStatus? defaultValue,
]) {
  return enums.PartnerDevicesGetRunStatus.values.firstWhereOrNull(
        (e) => e.value == partnerDevicesGetRunStatus,
      ) ??
      defaultValue ??
      enums.PartnerDevicesGetRunStatus.swaggerGeneratedUnknown;
}

enums.PartnerDevicesGetRunStatus? partnerDevicesGetRunStatusNullableFromJson(
  Object? partnerDevicesGetRunStatus, [
  enums.PartnerDevicesGetRunStatus? defaultValue,
]) {
  if (partnerDevicesGetRunStatus == null) {
    return null;
  }
  return enums.PartnerDevicesGetRunStatus.values.firstWhereOrNull(
        (e) => e.value == partnerDevicesGetRunStatus,
      ) ??
      defaultValue;
}

String partnerDevicesGetRunStatusExplodedListToJson(
  List<enums.PartnerDevicesGetRunStatus>? partnerDevicesGetRunStatus,
) {
  return partnerDevicesGetRunStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> partnerDevicesGetRunStatusListToJson(
  List<enums.PartnerDevicesGetRunStatus>? partnerDevicesGetRunStatus,
) {
  if (partnerDevicesGetRunStatus == null) {
    return [];
  }

  return partnerDevicesGetRunStatus.map((e) => e.value!).toList();
}

List<enums.PartnerDevicesGetRunStatus> partnerDevicesGetRunStatusListFromJson(
  List? partnerDevicesGetRunStatus, [
  List<enums.PartnerDevicesGetRunStatus>? defaultValue,
]) {
  if (partnerDevicesGetRunStatus == null) {
    return defaultValue ?? [];
  }

  return partnerDevicesGetRunStatus
      .map((e) => partnerDevicesGetRunStatusFromJson(e.toString()))
      .toList();
}

List<enums.PartnerDevicesGetRunStatus>?
partnerDevicesGetRunStatusNullableListFromJson(
  List? partnerDevicesGetRunStatus, [
  List<enums.PartnerDevicesGetRunStatus>? defaultValue,
]) {
  if (partnerDevicesGetRunStatus == null) {
    return defaultValue;
  }

  return partnerDevicesGetRunStatus
      .map((e) => partnerDevicesGetRunStatusFromJson(e.toString()))
      .toList();
}

String? partnerMessagesGetAcceptLanguageNullableToJson(
  enums.PartnerMessagesGetAcceptLanguage? partnerMessagesGetAcceptLanguage,
) {
  return partnerMessagesGetAcceptLanguage?.value;
}

String? partnerMessagesGetAcceptLanguageToJson(
  enums.PartnerMessagesGetAcceptLanguage partnerMessagesGetAcceptLanguage,
) {
  return partnerMessagesGetAcceptLanguage.value;
}

enums.PartnerMessagesGetAcceptLanguage partnerMessagesGetAcceptLanguageFromJson(
  Object? partnerMessagesGetAcceptLanguage, [
  enums.PartnerMessagesGetAcceptLanguage? defaultValue,
]) {
  return enums.PartnerMessagesGetAcceptLanguage.values.firstWhereOrNull(
        (e) => e.value == partnerMessagesGetAcceptLanguage,
      ) ??
      defaultValue ??
      enums.PartnerMessagesGetAcceptLanguage.swaggerGeneratedUnknown;
}

enums.PartnerMessagesGetAcceptLanguage?
partnerMessagesGetAcceptLanguageNullableFromJson(
  Object? partnerMessagesGetAcceptLanguage, [
  enums.PartnerMessagesGetAcceptLanguage? defaultValue,
]) {
  if (partnerMessagesGetAcceptLanguage == null) {
    return null;
  }
  return enums.PartnerMessagesGetAcceptLanguage.values.firstWhereOrNull(
        (e) => e.value == partnerMessagesGetAcceptLanguage,
      ) ??
      defaultValue;
}

String partnerMessagesGetAcceptLanguageExplodedListToJson(
  List<enums.PartnerMessagesGetAcceptLanguage>?
  partnerMessagesGetAcceptLanguage,
) {
  return partnerMessagesGetAcceptLanguage?.map((e) => e.value!).join(',') ?? '';
}

List<String> partnerMessagesGetAcceptLanguageListToJson(
  List<enums.PartnerMessagesGetAcceptLanguage>?
  partnerMessagesGetAcceptLanguage,
) {
  if (partnerMessagesGetAcceptLanguage == null) {
    return [];
  }

  return partnerMessagesGetAcceptLanguage.map((e) => e.value!).toList();
}

List<enums.PartnerMessagesGetAcceptLanguage>
partnerMessagesGetAcceptLanguageListFromJson(
  List? partnerMessagesGetAcceptLanguage, [
  List<enums.PartnerMessagesGetAcceptLanguage>? defaultValue,
]) {
  if (partnerMessagesGetAcceptLanguage == null) {
    return defaultValue ?? [];
  }

  return partnerMessagesGetAcceptLanguage
      .map((e) => partnerMessagesGetAcceptLanguageFromJson(e.toString()))
      .toList();
}

List<enums.PartnerMessagesGetAcceptLanguage>?
partnerMessagesGetAcceptLanguageNullableListFromJson(
  List? partnerMessagesGetAcceptLanguage, [
  List<enums.PartnerMessagesGetAcceptLanguage>? defaultValue,
]) {
  if (partnerMessagesGetAcceptLanguage == null) {
    return defaultValue;
  }

  return partnerMessagesGetAcceptLanguage
      .map((e) => partnerMessagesGetAcceptLanguageFromJson(e.toString()))
      .toList();
}

String? partnerMessagesGetTypeNullableToJson(
  enums.PartnerMessagesGetType? partnerMessagesGetType,
) {
  return partnerMessagesGetType?.value;
}

String? partnerMessagesGetTypeToJson(
  enums.PartnerMessagesGetType partnerMessagesGetType,
) {
  return partnerMessagesGetType.value;
}

enums.PartnerMessagesGetType partnerMessagesGetTypeFromJson(
  Object? partnerMessagesGetType, [
  enums.PartnerMessagesGetType? defaultValue,
]) {
  return enums.PartnerMessagesGetType.values.firstWhereOrNull(
        (e) => e.value == partnerMessagesGetType,
      ) ??
      defaultValue ??
      enums.PartnerMessagesGetType.swaggerGeneratedUnknown;
}

enums.PartnerMessagesGetType? partnerMessagesGetTypeNullableFromJson(
  Object? partnerMessagesGetType, [
  enums.PartnerMessagesGetType? defaultValue,
]) {
  if (partnerMessagesGetType == null) {
    return null;
  }
  return enums.PartnerMessagesGetType.values.firstWhereOrNull(
        (e) => e.value == partnerMessagesGetType,
      ) ??
      defaultValue;
}

String partnerMessagesGetTypeExplodedListToJson(
  List<enums.PartnerMessagesGetType>? partnerMessagesGetType,
) {
  return partnerMessagesGetType?.map((e) => e.value!).join(',') ?? '';
}

List<String> partnerMessagesGetTypeListToJson(
  List<enums.PartnerMessagesGetType>? partnerMessagesGetType,
) {
  if (partnerMessagesGetType == null) {
    return [];
  }

  return partnerMessagesGetType.map((e) => e.value!).toList();
}

List<enums.PartnerMessagesGetType> partnerMessagesGetTypeListFromJson(
  List? partnerMessagesGetType, [
  List<enums.PartnerMessagesGetType>? defaultValue,
]) {
  if (partnerMessagesGetType == null) {
    return defaultValue ?? [];
  }

  return partnerMessagesGetType
      .map((e) => partnerMessagesGetTypeFromJson(e.toString()))
      .toList();
}

List<enums.PartnerMessagesGetType>? partnerMessagesGetTypeNullableListFromJson(
  List? partnerMessagesGetType, [
  List<enums.PartnerMessagesGetType>? defaultValue,
]) {
  if (partnerMessagesGetType == null) {
    return defaultValue;
  }

  return partnerMessagesGetType
      .map((e) => partnerMessagesGetTypeFromJson(e.toString()))
      .toList();
}

String? partnerMessagesIdGetAcceptLanguageNullableToJson(
  enums.PartnerMessagesIdGetAcceptLanguage? partnerMessagesIdGetAcceptLanguage,
) {
  return partnerMessagesIdGetAcceptLanguage?.value;
}

String? partnerMessagesIdGetAcceptLanguageToJson(
  enums.PartnerMessagesIdGetAcceptLanguage partnerMessagesIdGetAcceptLanguage,
) {
  return partnerMessagesIdGetAcceptLanguage.value;
}

enums.PartnerMessagesIdGetAcceptLanguage
partnerMessagesIdGetAcceptLanguageFromJson(
  Object? partnerMessagesIdGetAcceptLanguage, [
  enums.PartnerMessagesIdGetAcceptLanguage? defaultValue,
]) {
  return enums.PartnerMessagesIdGetAcceptLanguage.values.firstWhereOrNull(
        (e) => e.value == partnerMessagesIdGetAcceptLanguage,
      ) ??
      defaultValue ??
      enums.PartnerMessagesIdGetAcceptLanguage.swaggerGeneratedUnknown;
}

enums.PartnerMessagesIdGetAcceptLanguage?
partnerMessagesIdGetAcceptLanguageNullableFromJson(
  Object? partnerMessagesIdGetAcceptLanguage, [
  enums.PartnerMessagesIdGetAcceptLanguage? defaultValue,
]) {
  if (partnerMessagesIdGetAcceptLanguage == null) {
    return null;
  }
  return enums.PartnerMessagesIdGetAcceptLanguage.values.firstWhereOrNull(
        (e) => e.value == partnerMessagesIdGetAcceptLanguage,
      ) ??
      defaultValue;
}

String partnerMessagesIdGetAcceptLanguageExplodedListToJson(
  List<enums.PartnerMessagesIdGetAcceptLanguage>?
  partnerMessagesIdGetAcceptLanguage,
) {
  return partnerMessagesIdGetAcceptLanguage?.map((e) => e.value!).join(',') ??
      '';
}

List<String> partnerMessagesIdGetAcceptLanguageListToJson(
  List<enums.PartnerMessagesIdGetAcceptLanguage>?
  partnerMessagesIdGetAcceptLanguage,
) {
  if (partnerMessagesIdGetAcceptLanguage == null) {
    return [];
  }

  return partnerMessagesIdGetAcceptLanguage.map((e) => e.value!).toList();
}

List<enums.PartnerMessagesIdGetAcceptLanguage>
partnerMessagesIdGetAcceptLanguageListFromJson(
  List? partnerMessagesIdGetAcceptLanguage, [
  List<enums.PartnerMessagesIdGetAcceptLanguage>? defaultValue,
]) {
  if (partnerMessagesIdGetAcceptLanguage == null) {
    return defaultValue ?? [];
  }

  return partnerMessagesIdGetAcceptLanguage
      .map((e) => partnerMessagesIdGetAcceptLanguageFromJson(e.toString()))
      .toList();
}

List<enums.PartnerMessagesIdGetAcceptLanguage>?
partnerMessagesIdGetAcceptLanguageNullableListFromJson(
  List? partnerMessagesIdGetAcceptLanguage, [
  List<enums.PartnerMessagesIdGetAcceptLanguage>? defaultValue,
]) {
  if (partnerMessagesIdGetAcceptLanguage == null) {
    return defaultValue;
  }

  return partnerMessagesIdGetAcceptLanguage
      .map((e) => partnerMessagesIdGetAcceptLanguageFromJson(e.toString()))
      .toList();
}

String? partnerRechargeOrdersGetStatusNullableToJson(
  enums.PartnerRechargeOrdersGetStatus? partnerRechargeOrdersGetStatus,
) {
  return partnerRechargeOrdersGetStatus?.value;
}

String? partnerRechargeOrdersGetStatusToJson(
  enums.PartnerRechargeOrdersGetStatus partnerRechargeOrdersGetStatus,
) {
  return partnerRechargeOrdersGetStatus.value;
}

enums.PartnerRechargeOrdersGetStatus partnerRechargeOrdersGetStatusFromJson(
  Object? partnerRechargeOrdersGetStatus, [
  enums.PartnerRechargeOrdersGetStatus? defaultValue,
]) {
  return enums.PartnerRechargeOrdersGetStatus.values.firstWhereOrNull(
        (e) => e.value == partnerRechargeOrdersGetStatus,
      ) ??
      defaultValue ??
      enums.PartnerRechargeOrdersGetStatus.swaggerGeneratedUnknown;
}

enums.PartnerRechargeOrdersGetStatus?
partnerRechargeOrdersGetStatusNullableFromJson(
  Object? partnerRechargeOrdersGetStatus, [
  enums.PartnerRechargeOrdersGetStatus? defaultValue,
]) {
  if (partnerRechargeOrdersGetStatus == null) {
    return null;
  }
  return enums.PartnerRechargeOrdersGetStatus.values.firstWhereOrNull(
        (e) => e.value == partnerRechargeOrdersGetStatus,
      ) ??
      defaultValue;
}

String partnerRechargeOrdersGetStatusExplodedListToJson(
  List<enums.PartnerRechargeOrdersGetStatus>? partnerRechargeOrdersGetStatus,
) {
  return partnerRechargeOrdersGetStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> partnerRechargeOrdersGetStatusListToJson(
  List<enums.PartnerRechargeOrdersGetStatus>? partnerRechargeOrdersGetStatus,
) {
  if (partnerRechargeOrdersGetStatus == null) {
    return [];
  }

  return partnerRechargeOrdersGetStatus.map((e) => e.value!).toList();
}

List<enums.PartnerRechargeOrdersGetStatus>
partnerRechargeOrdersGetStatusListFromJson(
  List? partnerRechargeOrdersGetStatus, [
  List<enums.PartnerRechargeOrdersGetStatus>? defaultValue,
]) {
  if (partnerRechargeOrdersGetStatus == null) {
    return defaultValue ?? [];
  }

  return partnerRechargeOrdersGetStatus
      .map((e) => partnerRechargeOrdersGetStatusFromJson(e.toString()))
      .toList();
}

List<enums.PartnerRechargeOrdersGetStatus>?
partnerRechargeOrdersGetStatusNullableListFromJson(
  List? partnerRechargeOrdersGetStatus, [
  List<enums.PartnerRechargeOrdersGetStatus>? defaultValue,
]) {
  if (partnerRechargeOrdersGetStatus == null) {
    return defaultValue;
  }

  return partnerRechargeOrdersGetStatus
      .map((e) => partnerRechargeOrdersGetStatusFromJson(e.toString()))
      .toList();
}

String? partnerWorkOrdersGetStatusNullableToJson(
  enums.PartnerWorkOrdersGetStatus? partnerWorkOrdersGetStatus,
) {
  return partnerWorkOrdersGetStatus?.value;
}

String? partnerWorkOrdersGetStatusToJson(
  enums.PartnerWorkOrdersGetStatus partnerWorkOrdersGetStatus,
) {
  return partnerWorkOrdersGetStatus.value;
}

enums.PartnerWorkOrdersGetStatus partnerWorkOrdersGetStatusFromJson(
  Object? partnerWorkOrdersGetStatus, [
  enums.PartnerWorkOrdersGetStatus? defaultValue,
]) {
  return enums.PartnerWorkOrdersGetStatus.values.firstWhereOrNull(
        (e) => e.value == partnerWorkOrdersGetStatus,
      ) ??
      defaultValue ??
      enums.PartnerWorkOrdersGetStatus.swaggerGeneratedUnknown;
}

enums.PartnerWorkOrdersGetStatus? partnerWorkOrdersGetStatusNullableFromJson(
  Object? partnerWorkOrdersGetStatus, [
  enums.PartnerWorkOrdersGetStatus? defaultValue,
]) {
  if (partnerWorkOrdersGetStatus == null) {
    return null;
  }
  return enums.PartnerWorkOrdersGetStatus.values.firstWhereOrNull(
        (e) => e.value == partnerWorkOrdersGetStatus,
      ) ??
      defaultValue;
}

String partnerWorkOrdersGetStatusExplodedListToJson(
  List<enums.PartnerWorkOrdersGetStatus>? partnerWorkOrdersGetStatus,
) {
  return partnerWorkOrdersGetStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> partnerWorkOrdersGetStatusListToJson(
  List<enums.PartnerWorkOrdersGetStatus>? partnerWorkOrdersGetStatus,
) {
  if (partnerWorkOrdersGetStatus == null) {
    return [];
  }

  return partnerWorkOrdersGetStatus.map((e) => e.value!).toList();
}

List<enums.PartnerWorkOrdersGetStatus> partnerWorkOrdersGetStatusListFromJson(
  List? partnerWorkOrdersGetStatus, [
  List<enums.PartnerWorkOrdersGetStatus>? defaultValue,
]) {
  if (partnerWorkOrdersGetStatus == null) {
    return defaultValue ?? [];
  }

  return partnerWorkOrdersGetStatus
      .map((e) => partnerWorkOrdersGetStatusFromJson(e.toString()))
      .toList();
}

List<enums.PartnerWorkOrdersGetStatus>?
partnerWorkOrdersGetStatusNullableListFromJson(
  List? partnerWorkOrdersGetStatus, [
  List<enums.PartnerWorkOrdersGetStatus>? defaultValue,
]) {
  if (partnerWorkOrdersGetStatus == null) {
    return defaultValue;
  }

  return partnerWorkOrdersGetStatus
      .map((e) => partnerWorkOrdersGetStatusFromJson(e.toString()))
      .toList();
}

String? partnerWorkOrdersGetStatusGroupNullableToJson(
  enums.PartnerWorkOrdersGetStatusGroup? partnerWorkOrdersGetStatusGroup,
) {
  return partnerWorkOrdersGetStatusGroup?.value;
}

String? partnerWorkOrdersGetStatusGroupToJson(
  enums.PartnerWorkOrdersGetStatusGroup partnerWorkOrdersGetStatusGroup,
) {
  return partnerWorkOrdersGetStatusGroup.value;
}

enums.PartnerWorkOrdersGetStatusGroup partnerWorkOrdersGetStatusGroupFromJson(
  Object? partnerWorkOrdersGetStatusGroup, [
  enums.PartnerWorkOrdersGetStatusGroup? defaultValue,
]) {
  return enums.PartnerWorkOrdersGetStatusGroup.values.firstWhereOrNull(
        (e) => e.value == partnerWorkOrdersGetStatusGroup,
      ) ??
      defaultValue ??
      enums.PartnerWorkOrdersGetStatusGroup.swaggerGeneratedUnknown;
}

enums.PartnerWorkOrdersGetStatusGroup?
partnerWorkOrdersGetStatusGroupNullableFromJson(
  Object? partnerWorkOrdersGetStatusGroup, [
  enums.PartnerWorkOrdersGetStatusGroup? defaultValue,
]) {
  if (partnerWorkOrdersGetStatusGroup == null) {
    return null;
  }
  return enums.PartnerWorkOrdersGetStatusGroup.values.firstWhereOrNull(
        (e) => e.value == partnerWorkOrdersGetStatusGroup,
      ) ??
      defaultValue;
}

String partnerWorkOrdersGetStatusGroupExplodedListToJson(
  List<enums.PartnerWorkOrdersGetStatusGroup>? partnerWorkOrdersGetStatusGroup,
) {
  return partnerWorkOrdersGetStatusGroup?.map((e) => e.value!).join(',') ?? '';
}

List<String> partnerWorkOrdersGetStatusGroupListToJson(
  List<enums.PartnerWorkOrdersGetStatusGroup>? partnerWorkOrdersGetStatusGroup,
) {
  if (partnerWorkOrdersGetStatusGroup == null) {
    return [];
  }

  return partnerWorkOrdersGetStatusGroup.map((e) => e.value!).toList();
}

List<enums.PartnerWorkOrdersGetStatusGroup>
partnerWorkOrdersGetStatusGroupListFromJson(
  List? partnerWorkOrdersGetStatusGroup, [
  List<enums.PartnerWorkOrdersGetStatusGroup>? defaultValue,
]) {
  if (partnerWorkOrdersGetStatusGroup == null) {
    return defaultValue ?? [];
  }

  return partnerWorkOrdersGetStatusGroup
      .map((e) => partnerWorkOrdersGetStatusGroupFromJson(e.toString()))
      .toList();
}

List<enums.PartnerWorkOrdersGetStatusGroup>?
partnerWorkOrdersGetStatusGroupNullableListFromJson(
  List? partnerWorkOrdersGetStatusGroup, [
  List<enums.PartnerWorkOrdersGetStatusGroup>? defaultValue,
]) {
  if (partnerWorkOrdersGetStatusGroup == null) {
    return defaultValue;
  }

  return partnerWorkOrdersGetStatusGroup
      .map((e) => partnerWorkOrdersGetStatusGroupFromJson(e.toString()))
      .toList();
}

// ignore: unused_element
String? _dateToJson(DateTime? date) {
  if (date == null) {
    return null;
  }

  final year = date.year.toString();
  final month = date.month < 10 ? '0${date.month}' : date.month.toString();
  final day = date.day < 10 ? '0${date.day}' : date.day.toString();

  return '$year-$month-$day';
}

class Wrapped<T> {
  final T value;
  const Wrapped.value(this.value);
}
