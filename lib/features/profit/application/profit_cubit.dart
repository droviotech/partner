import 'package:injectable/injectable.dart';
import 'package:partner/contracts/profit/profit_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/utils/business_date.dart';
import 'package:partner/features/profit/application/profit_state.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

@injectable
class ProfitCubit extends SafeCubit<ProfitState> {
  ProfitCubit({required ProfitRepository repository})
    : _repository = repository,
      super(const ProfitState());

  final ProfitRepository _repository;
  static const _pageSize = 20;
  int _page = 1;

  Future<void> load() async {
    _page = 1;
    emit(state.copyWith(loading: true, clearError: true));
    try {
      final summary = await _repository.financeSummary();
      final bills = await _repository.listBills(
        billNo: state.billNo,
        startDate: state.startDate,
        endDate: state.endDate,
        page: 1,
        pageSize: _pageSize,
      );
      emit(
        state.copyWith(
          summary: summary,
          bills: bills.items,
          total: bills.total,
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
      final result = await _repository.listBills(
        billNo: state.billNo,
        startDate: state.startDate,
        endDate: state.endDate,
        page: nextPage,
        pageSize: _pageSize,
      );
      _page = nextPage;
      emit(
        state.copyWith(
          bills: [...state.bills, ...result.items],
          total: result.total,
          loadingMore: false,
        ),
      );
    } on ApiException catch (e) {
      emit(state.copyWith(loadingMore: false, error: e.code ?? e.type.name));
    }
  }

  Future<void> setBillNo(String billNo) {
    // 搜索是重新拉取第一页：先清掉旧账单，列表在加载期间显示 loading 动画
    emit(state.copyWith(billNo: billNo.trim(), bills: const [], total: 0));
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
        bills: const [],
        total: 0,
      ),
    );
    return load();
  }
}
