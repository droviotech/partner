import 'package:injectable/injectable.dart';
import 'package:partner/contracts/device/device_repository.dart';
import 'package:partner/contracts/order/order_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/utils/business_date.dart';
import 'package:partner/features/order/application/order_list_state.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

@injectable
class OrderListCubit extends SafeCubit<OrderListState> {
  OrderListCubit({
    required OrderRepository orderRepository,
    required DeviceRepository deviceRepository,
  }) : _orderRepository = orderRepository,
       _deviceRepository = deviceRepository,
       super(const OrderListState());

  final OrderRepository _orderRepository;
  final DeviceRepository _deviceRepository;
  static const _pageSize = 20;
  int _page = 1;

  Future<void> init({
    String? deviceSn,
    String? initialDate,
    String? initialPreset,
  }) async {
    final date = initialDate?.trim() ?? '';
    final requested = _presetOf(initialPreset);

    final DateRangePreset preset;
    if (requested == null) {
      preset = date.isEmpty ? DateRangePreset.all : DateRangePreset.custom;
    } else if (requested == DateRangePreset.custom && date.isEmpty) {
      preset = DateRangePreset.all;
    } else {
      preset = requested;
    }

    final range = preset == DateRangePreset.custom
        ? BusinessDateRange(
            start: date.isEmpty ? null : date,
            end: date.isEmpty ? null : date,
          )
        : resolveBusinessDateRange(preset);

    emit(
      state.copyWith(
        keyword: deviceSn?.trim() ?? '',
        clearDevice: true,
        preset: preset,
        startDate: range.start,
        endDate: range.end,
        clearCustomDates: range.start == null && range.end == null,
        loading: true,
        clearError: true,
      ),
    );
    try {
      final devices = await _deviceRepository.listDevices(pageSize: 100);
      emit(state.copyWith(devices: devices.items));
    } on ApiException {
      // 设备下拉加载失败不影响订单列表本身
    }
    await load();
  }

  DateRangePreset? _presetOf(String? value) {
    final key = value?.trim() ?? '';
    if (key.isEmpty) return null;
    for (final preset in DateRangePreset.values) {
      if (preset.name == key) return preset;
    }
    return null;
  }

  Future<void> load() async {
    _page = 1;
    emit(state.copyWith(loading: true, clearError: true));
    try {
      final result = await _orderRepository.listOrders(
        deviceId: state.deviceId,
        keyword: state.keyword,
        startDate: state.startDate,
        endDate: state.endDate,
        page: 1,
        pageSize: _pageSize,
      );
      emit(
        state.copyWith(
          items: result.items,
          total: result.total,
          loading: false,
          clearError: true,
        ),
      );
    } on ApiException catch (e) {
      emit(state.copyWith(loading: false, error: e.code ?? e.type.name));
    }
  }

  Future<void> refresh() => load();

  Future<void> loadMore() async {
    if (state.loading || state.loadingMore || !state.hasMore) return;
    final nextPage = _page + 1;
    emit(state.copyWith(loadingMore: true));
    try {
      final result = await _orderRepository.listOrders(
        deviceId: state.deviceId,
        keyword: state.keyword,
        startDate: state.startDate,
        endDate: state.endDate,
        page: nextPage,
        pageSize: _pageSize,
      );
      _page = nextPage;
      emit(
        state.copyWith(
          items: [...state.items, ...result.items],
          total: result.total,
          loadingMore: false,
        ),
      );
    } on ApiException catch (e) {
      emit(state.copyWith(loadingMore: false, error: e.code ?? e.type.name));
    }
  }

  Future<void> setDevice(int? deviceId) {
    emit(state.copyWith(deviceId: deviceId, clearDevice: deviceId == null));
    return load();
  }

  Future<void> setKeyword(String keyword) {
    final next = keyword.trim();
    if (next == state.keyword) return Future<void>.value();
    emit(state.copyWith(keyword: next));
    return load();
  }

  Future<void> setPreset(
    DateRangePreset preset, {
    DateTime? customStart,
    DateTime? customEnd,
  }) {
    final range = resolveBusinessDateRange(
      preset,
      customStart: customStart == null ? null : formatBusinessDate(customStart),
      customEnd: customEnd == null ? null : formatBusinessDate(customEnd),
    );
    emit(
      state.copyWith(
        preset: preset,
        startDate: range.start,
        endDate: range.end,
        clearCustomDates: range.start == null && range.end == null,
      ),
    );
    return load();
  }
}
