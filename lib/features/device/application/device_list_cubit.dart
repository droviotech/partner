import 'package:injectable/injectable.dart';
import 'package:partner/contracts/device/device_models.dart';
import 'package:partner/contracts/device/device_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/auth/session_store.dart';
import 'package:partner/core/database/identity_cache_store.dart';
import 'package:partner/features/device/application/device_list_state.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

class _CachedDevices {
  const _CachedDevices(this.items, this.total);

  final List<PartnerDeviceDto> items;
  final int total;
}

@injectable
class DeviceListCubit extends SafeCubit<DeviceListState> {
  DeviceListCubit({
    required DeviceRepository repository,
    required IdentityCacheStore cacheStore,
    required SessionStore sessionStore,
  }) : _repository = repository,
       _cacheStore = cacheStore,
       _sessionStore = sessionStore,
       super(const DeviceListState());

  final DeviceRepository _repository;
  final IdentityCacheStore _cacheStore;
  final SessionStore _sessionStore;
  static const _pageSize = 20;
  static const _cacheKey = 'devices';
  static const _cacheTtl = Duration(seconds: 30);
  int _page = 1;

  Future<void> load({bool force = false}) async {
    _page = 1;
    emit(state.copyWith(loading: true, clearError: true));
    final scopeId = await _sessionStore.readSubjectId();
    final unfiltered =
        state.keyword.isEmpty &&
        state.statusFilter == DeviceListStatusFilter.all;
    if (!force && unfiltered && scopeId != null) {
      final cached = _cacheStore.read<_CachedDevices>(
        scopeId,
        _cacheKey,
        maxAge: _cacheTtl,
      );
      if (cached != null) {
        emit(
          state.copyWith(
            items: cached.items,
            total: cached.total,
            loading: false,
            clearError: true,
          ),
        );
        return;
      }
    }
    try {
      final result = await _repository.listDevices(
        keyword: state.keyword,
        networkStatus: _networkStatusParam,
        abnormal: _abnormalParam,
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
      if (scopeId != null && unfiltered && _page == 1) {
        _cacheStore.write(
          scopeId,
          _cacheKey,
          _CachedDevices(result.items, result.total),
        );
      }
    } on ApiException catch (e) {
      emit(state.copyWith(loading: false, error: e.code ?? e.type.name));
    }
  }

  Future<void> refresh() => load(force: true);

  Future<void> loadMore() async {
    if (state.loading || state.loadingMore || !state.hasMore) return;
    final nextPage = _page + 1;
    emit(state.copyWith(loadingMore: true, clearError: true));
    try {
      final result = await _repository.listDevices(
        keyword: state.keyword,
        networkStatus: _networkStatusParam,
        abnormal: _abnormalParam,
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

  Future<void> applyFilter({String? keyword, String? statusFilter}) {
    emit(state.copyWith(keyword: keyword, statusFilter: statusFilter));
    return load();
  }

  String? get _networkStatusParam =>
      state.statusFilter == DeviceListStatusFilter.online ||
          state.statusFilter == DeviceListStatusFilter.offline
      ? state.statusFilter
      : null;

  bool? get _abnormalParam =>
      state.statusFilter == DeviceListStatusFilter.abnormal ? true : null;
}
