import 'package:injectable/injectable.dart';
import 'package:partner/contracts/ic_card/ic_card_models.dart';
import 'package:partner/contracts/ic_card/ic_card_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

class ICCardState {
  const ICCardState({this.card, this.loading = false, this.error});

  final ICCardDto? card;
  final bool loading;
  final String? error;
}

@injectable
class ICCardCubit extends SafeCubit<ICCardState> {
  ICCardCubit({required ICCardRepository repository})
    : _repository = repository,
      super(const ICCardState());

  final ICCardRepository _repository;

  /// 清空上次查询结果（无效卡号提交后不保留旧卡余额与充值入口）
  void clear() => emit(const ICCardState());

  Future<void> query(String cardNo) async {
    emit(const ICCardState(loading: true));
    try {
      final card = await _repository.queryCard(cardNo);
      emit(ICCardState(card: card));
    } on ApiException catch (e) {
      emit(ICCardState(error: e.code ?? e.type.name));
    }
  }
}
