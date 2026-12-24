import 'package:injectable/injectable.dart';
import 'package:partner/contracts/common/finance_status.dart';
import 'package:partner/contracts/payout/payout_models.dart';
import 'package:partner/contracts/payout/payout_repository.dart';
import 'package:partner/contracts/profit/profit_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/api/idempotency_key.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

class PayoutAccountState {
  const PayoutAccountState({
    this.account,
    this.banks = const [],
    this.readiness,
    this.loading = false,
    this.saving = false,
    this.error,
  });

  final PayoutAccountDto? account;
  final List<PartnerBankDto> banks;
  final PayoutReadinessDto? readiness;
  final bool loading;
  final bool saving;
  final String? error;
}

@injectable
class PayoutAccountCubit extends SafeCubit<PayoutAccountState> {
  PayoutAccountCubit({
    required PayoutRepository payoutRepository,
    required ProfitRepository profitRepository,
  }) : _payoutRepository = payoutRepository,
       _profitRepository = profitRepository,
       super(const PayoutAccountState());

  final PayoutRepository _payoutRepository;
  final ProfitRepository _profitRepository;
  String? _pendingKey;
  String? _pendingSignature;

  Future<void> load() async {
    emit(
      PayoutAccountState(
        account: state.account,
        banks: state.banks,
        readiness: state.readiness,
        loading: true,
      ),
    );
    try {
      final account = await _payoutRepository.getAccount();
      final banks = await _payoutRepository.banks();
      PayoutReadinessDto? readiness = state.readiness;
      try {
        readiness = (await _profitRepository.financeSummary()).payoutReadiness;
      } on ApiException {
        // 收款就绪度读取失败不阻塞表单展示
      }
      emit(
        PayoutAccountState(
          account: account,
          banks: banks,
          readiness: readiness,
        ),
      );
    } on ApiException catch (e) {
      emit(
        PayoutAccountState(
          account: state.account,
          banks: state.banks,
          readiness: state.readiness,
          error: e.code ?? e.type.name,
        ),
      );
    }
  }

  Future<bool> save(PayoutAccountSaveParams params) async {
    if (state.saving) return false;
    final signature = params.toJson().toString();
    if (_pendingKey == null || _pendingSignature != signature) {
      _pendingKey = generateIdempotencyKey();
      _pendingSignature = signature;
    }
    emit(
      PayoutAccountState(
        account: state.account,
        banks: state.banks,
        readiness: state.readiness,
        saving: true,
      ),
    );
    try {
      final account = await _payoutRepository.saveAccount(
        params,
        idempotencyKey: _pendingKey!,
      );
      _pendingKey = null;
      _pendingSignature = null;
      PayoutReadinessDto? readiness = state.readiness;
      try {
        readiness = (await _profitRepository.financeSummary()).payoutReadiness;
      } on ApiException {
        // 忽略就绪度刷新失败
      }
      emit(
        PayoutAccountState(
          account: account,
          banks: state.banks,
          readiness: readiness,
        ),
      );
      return true;
    } on ApiException catch (e) {
      final retryable =
          e.type == ApiErrorType.timeout ||
          e.type == ApiErrorType.network ||
          e.type == ApiErrorType.server ||
          e.type == ApiErrorType.unknown;
      if (!retryable) {
        _pendingKey = null;
        _pendingSignature = null;
      }
      emit(
        PayoutAccountState(
          account: state.account,
          banks: state.banks,
          readiness: state.readiness,
          error: e.code ?? e.type.name,
        ),
      );
      return false;
    }
  }
}
