import 'package:partner/contracts/device/device_models.dart';

class DeviceListState {
  const DeviceListState({
    this.items = const [],
    this.total = 0,
    this.loading = false,
    this.loadingMore = false,
    this.error,
    this.keyword = '',
  });

  final List<PartnerDeviceDto> items;
  final int total;
  final bool loading;
  final bool loadingMore;
  final String? error;
  final String keyword;

  bool get hasMore => items.length < total;

  DeviceListState copyWith({
    List<PartnerDeviceDto>? items,
    int? total,
    bool? loading,
    bool? loadingMore,
    String? error,
    bool clearError = false,
    String? keyword,
  }) => DeviceListState(
    items: items ?? this.items,
    total: total ?? this.total,
    loading: loading ?? this.loading,
    loadingMore: loadingMore ?? this.loadingMore,
    error: clearError ? null : error ?? this.error,
    keyword: keyword ?? this.keyword,
  );
}
