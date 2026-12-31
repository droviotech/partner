import 'package:injectable/injectable.dart';
import 'package:partner/contracts/withdrawal/withdrawal_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/api/idempotency_key.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

class WithdrawalApplyState {
  const WithdrawalApplyState({
    this.submitting = false,
    this.success = false,
    this.error,
    this.blockers = const [],
  });

  final bool submitting;
  final bool success;
  final String? error;

  /// 申请被拒时后端返回的提现阻塞码（PARTNER_WITHDRAWAL_NOT_ELIGIBLE 的 details.blockers）
  final List<String> blockers;
}

@injectable
class WithdrawalApplyCubit extends SafeCubit<WithdrawalApplyState> {
  WithdrawalApplyCubit({required WithdrawalRepository repository})
    : _repository = repository,
      super(const WithdrawalApplyState());

  final WithdrawalRepository _repository;
  String? _pendingKey;

  String? get pendingKey => _pendingKey;

  Future<bool> submit() async {
    if (state.submitting) return false;
    final key = _pendingKey ??= generateIdempotencyKey();
    emit(const WithdrawalApplyState(submitting: true));
    try {
      await _repository.createWithdrawal(idempotencyKey: key);
      _pendingKey = null;
      emit(const WithdrawalApplyState(success: true));
      return true;
    } on ApiException catch (e) {
      final retryable =
          e.type == ApiErrorType.timeout ||
          e.type == ApiErrorType.network ||
          e.type == ApiErrorType.server ||
          e.type == ApiErrorType.unknown;
      if (!retryable) {
        _pendingKey = null;
      }
      final rawBlockers = e.details?['blockers'];
      emit(
        WithdrawalApplyState(
          error: e.code ?? e.type.name,
          blockers: rawBlockers is List
              ? rawBlockers.whereType<String>().toList(growable: false)
              : const [],
        ),
      );
      return false;
    }
  }

  void reset() => emit(const WithdrawalApplyState());
}
