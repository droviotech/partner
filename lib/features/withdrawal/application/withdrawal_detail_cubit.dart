import 'package:injectable/injectable.dart';
import 'package:partner/contracts/withdrawal/withdrawal_models.dart';
import 'package:partner/contracts/withdrawal/withdrawal_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

class WithdrawalDetailState {
  const WithdrawalDetailState({this.detail, this.loading = false, this.error});

  final WithdrawalDetailDto? detail;
  final bool loading;
  final String? error;
}

@injectable
class WithdrawalDetailCubit extends SafeCubit<WithdrawalDetailState> {
  WithdrawalDetailCubit({required WithdrawalRepository repository})
    : _repository = repository,
      super(const WithdrawalDetailState());

  final WithdrawalRepository _repository;

  Future<void> load(int id) async {
    emit(const WithdrawalDetailState(loading: true));
    try {
      final detail = await _repository.withdrawalDetail(id);
      emit(WithdrawalDetailState(detail: detail));
    } on ApiException catch (e) {
      emit(WithdrawalDetailState(error: e.code ?? e.type.name));
    }
  }
}
