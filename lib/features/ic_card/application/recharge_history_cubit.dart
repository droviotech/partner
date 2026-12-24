import 'package:injectable/injectable.dart';
import 'package:partner/contracts/ic_card/ic_card_models.dart';
import 'package:partner/contracts/ic_card/ic_card_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

class RechargeHistoryState {
  const RechargeHistoryState({
    this.items = const [],
    this.total = 0,
    this.paidTotalCents = 0,
    this.loading = false,
    this.loadingMore = false,
    this.error,
  });

  final List<RechargeOrderDto> items;
  final int total;
  final int paidTotalCents;
  final bool loading;
  final bool loadingMore;
  final String? error;

  bool get hasMore => items.length < total;

  RechargeHistoryState copyWith({
    List<RechargeOrderDto>? items,
    int? total,
    int? paidTotalCents,
    bool? loading,
    bool? loadingMore,
    String? error,
    bool clearError = false,
  }) => RechargeHistoryState(
    items: items ?? this.items,
    total: total ?? this.total,
    paidTotalCents: paidTotalCents ?? this.paidTotalCents,
    loading: loading ?? this.loading,
    loadingMore: loadingMore ?? this.loadingMore,
    error: clearError ? null : error ?? this.error,
  );
}

@injectable
class RechargeHistoryCubit extends SafeCubit<RechargeHistoryState> {
  RechargeHistoryCubit({required ICCardRepository repository})
    : _repository = repository,
      super(const RechargeHistoryState());

  final ICCardRepository _repository;
  static const _pageSize = 20;
  int _page = 1;

  Future<void> load() async {
    _page = 1;
    emit(state.copyWith(loading: true, clearError: true));
    try {
      final result = await _repository.listRechargeOrders(
        page: 1,
        pageSize: _pageSize,
      );
      emit(
        state.copyWith(
          items: result.items,
          total: result.total,
          paidTotalCents: result.paidTotalCents,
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
      final result = await _repository.listRechargeOrders(
        page: nextPage,
        pageSize: _pageSize,
      );
      _page = nextPage;
      emit(
        state.copyWith(
          items: [...state.items, ...result.items],
          total: result.total,
          paidTotalCents: result.paidTotalCents,
          loadingMore: false,
        ),
      );
    } on ApiException catch (e) {
      emit(state.copyWith(loadingMore: false, error: e.code ?? e.type.name));
    }
  }
}
