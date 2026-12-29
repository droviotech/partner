import 'package:partner/contracts/device/device_models.dart';

/// 设备列表状态筛选：全部为空串，其余对应首页在线/离线/异常设备
abstract final class DeviceListStatusFilter {
  static const all = '';
  static const online = 'online';
  static const offline = 'offline';
  static const abnormal = 'abnormal';
}

class DeviceListState {
  const DeviceListState({
    this.items = const [],
    this.total = 0,
    this.loading = false,
    this.loadingMore = false,
    this.error,
    this.keyword = '',
    this.statusFilter = DeviceListStatusFilter.all,
  });

  final List<PartnerDeviceDto> items;
  final int total;
  final bool loading;
  final bool loadingMore;
  final String? error;
  final String keyword;
  final String statusFilter;

  bool get hasMore => items.length < total;

  DeviceListState copyWith({
    List<PartnerDeviceDto>? items,
    int? total,
    bool? loading,
    bool? loadingMore,
    String? error,
    bool clearError = false,
    String? keyword,
    String? statusFilter,
  }) => DeviceListState(
    items: items ?? this.items,
    total: total ?? this.total,
    loading: loading ?? this.loading,
    loadingMore: loadingMore ?? this.loadingMore,
    error: clearError ? null : error ?? this.error,
    keyword: keyword ?? this.keyword,
    statusFilter: statusFilter ?? this.statusFilter,
  );
}
