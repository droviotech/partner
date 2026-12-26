import 'package:partner/contracts/device/device_models.dart';
import 'package:partner/contracts/order/order_models.dart';
import 'package:partner/core/utils/business_date.dart';

class OrderListState {
  const OrderListState({
    this.items = const [],
    this.total = 0,
    this.loading = false,
    this.loadingMore = false,
    this.error,
    this.devices = const [],
    this.deviceId,
    this.keyword = '',
    this.preset = DateRangePreset.all,
    this.startDate,
    this.endDate,
  });

  final List<PartnerOrderDto> items;
  final int total;
  final bool loading;
  final bool loadingMore;
  final String? error;
  final List<PartnerDeviceDto> devices;
  final int? deviceId;
  final String keyword;
  final DateRangePreset preset;
  final String? startDate;
  final String? endDate;

  bool get hasMore => items.length < total;

  OrderListState copyWith({
    List<PartnerOrderDto>? items,
    int? total,
    bool? loading,
    bool? loadingMore,
    String? error,
    bool clearError = false,
    List<PartnerDeviceDto>? devices,
    int? deviceId,
    bool clearDevice = false,
    String? keyword,
    DateRangePreset? preset,
    String? startDate,
    String? endDate,
    bool clearCustomDates = false,
  }) => OrderListState(
    items: items ?? this.items,
    total: total ?? this.total,
    loading: loading ?? this.loading,
    loadingMore: loadingMore ?? this.loadingMore,
    error: clearError ? null : error ?? this.error,
    devices: devices ?? this.devices,
    deviceId: clearDevice ? null : deviceId ?? this.deviceId,
    keyword: keyword ?? this.keyword,
    preset: preset ?? this.preset,
    startDate: clearCustomDates ? null : startDate ?? this.startDate,
    endDate: clearCustomDates ? null : endDate ?? this.endDate,
  );
}
