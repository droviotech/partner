import 'package:injectable/injectable.dart';
import 'package:partner/contracts/work_order/work_order_models.dart';
import 'package:partner/contracts/work_order/work_order_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

class WorkOrderListState {
  const WorkOrderListState({
    this.items = const [],
    this.total = 0,
    this.loading = false,
    this.loadingMore = false,
    this.error,
    this.showHistory = false,
  });

  final List<WorkOrderSummaryDto> items;
  final int total;
  final bool loading;
  final bool loadingMore;
  final String? error;
  final bool showHistory;

  bool get hasMore => items.length < total;

  List<WorkOrderSummaryDto> get visibleItems => items;

  WorkOrderListState copyWith({
    List<WorkOrderSummaryDto>? items,
    int? total,
    bool? loading,
    bool? loadingMore,
    String? error,
    bool clearError = false,
    bool? showHistory,
  }) => WorkOrderListState(
    items: items ?? this.items,
    total: total ?? this.total,
    loading: loading ?? this.loading,
    loadingMore: loadingMore ?? this.loadingMore,
    error: clearError ? null : error ?? this.error,
    showHistory: showHistory ?? this.showHistory,
  );
}

@injectable
class WorkOrderListCubit extends SafeCubit<WorkOrderListState> {
  WorkOrderListCubit({required WorkOrderRepository repository})
    : _repository = repository,
      super(const WorkOrderListState());

  final WorkOrderRepository _repository;
  static const _pageSize = 20;
  int _page = 1;

  Future<void> load() async {
    _page = 1;
    emit(state.copyWith(loading: true, clearError: true));
    try {
      final result = await _repository.listWorkOrders(
        statusGroup: state.showHistory ? 'history' : 'active',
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
      final result = await _repository.listWorkOrders(
        statusGroup: state.showHistory ? 'history' : 'active',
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

  Future<void> setShowHistory(bool value) {
    emit(state.copyWith(showHistory: value));
    return load();
  }
}
