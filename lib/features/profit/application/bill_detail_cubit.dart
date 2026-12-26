import 'package:injectable/injectable.dart';
import 'package:partner/contracts/profit/profit_models.dart';
import 'package:partner/contracts/profit/profit_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

class BillDetailState {
  const BillDetailState({this.detail, this.loading = false, this.error});

  final CommissionBillDetailDto? detail;
  final bool loading;
  final String? error;
}

@injectable
class BillDetailCubit extends SafeCubit<BillDetailState> {
  BillDetailCubit({required ProfitRepository repository})
    : _repository = repository,
      super(const BillDetailState());

  final ProfitRepository _repository;

  Future<void> load(String billNo) async {
    emit(const BillDetailState(loading: true));
    try {
      final detail = await _repository.billDetail(billNo);
      emit(BillDetailState(detail: detail));
    } on ApiException catch (e) {
      emit(BillDetailState(error: e.code ?? e.type.name));
    }
  }
}
