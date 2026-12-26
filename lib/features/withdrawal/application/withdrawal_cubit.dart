import 'package:injectable/injectable.dart';
import 'package:partner/contracts/withdrawal/withdrawal_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/features/withdrawal/application/withdrawal_list_state.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

@injectable
class WithdrawalCubit extends SafeCubit<WithdrawalListState> {
  WithdrawalCubit({required WithdrawalRepository repository})
    : _repository = repository,
      super(const WithdrawalListState());

  final WithdrawalRepository _repository;
  static const _pageSize = 20;
  int _page = 1;

  Future<void> load() async {
    _page = 1;
    emit(state.copyWith(loading: true, clearError: true));
    try {
      final result = await _repository.listWithdrawals(
        status: state.status,
        no: state.no,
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
      final result = await _repository.listWithdrawals(
        status: state.status,
        no: state.no,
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

  Future<void> setStatus(String? status) {
    emit(state.copyWith(status: status, clearStatus: status == null));
    return load();
  }

  Future<void> setNo(String no) {
    emit(state.copyWith(no: no.trim()));
    return load();
  }
}
