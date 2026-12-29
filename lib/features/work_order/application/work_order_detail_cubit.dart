import 'package:injectable/injectable.dart';
import 'package:partner/contracts/work_order/work_order_models.dart';
import 'package:partner/contracts/work_order/work_order_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/api/idempotency_key.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

class WorkOrderDetailState {
  const WorkOrderDetailState({
    this.detail,
    this.loading = false,
    this.cancelling = false,
    this.error,
  });

  final WorkOrderDetailDto? detail;
  final bool loading;
  final bool cancelling;
  final String? error;
}

@injectable
class WorkOrderDetailCubit extends SafeCubit<WorkOrderDetailState> {
  WorkOrderDetailCubit({required WorkOrderRepository repository})
    : _repository = repository,
      super(const WorkOrderDetailState());

  final WorkOrderRepository _repository;
  String? _pendingCancelKey;
  String? _pendingCancelNo;

  Future<void> load(String no) async {
    emit(const WorkOrderDetailState(loading: true));
    try {
      final detail = await _repository.workOrderDetail(no);
      emit(WorkOrderDetailState(detail: detail));
    } on ApiException catch (e) {
      emit(WorkOrderDetailState(error: e.code ?? e.type.name));
    }
  }

  /// 下拉刷新：保留当前详情，按最新状态覆盖
  Future<void> refresh(String no) async {
    final current = state.detail;
    if (current == null) return load(no);
    emit(WorkOrderDetailState(detail: current, loading: true));
    try {
      final detail = await _repository.workOrderDetail(no);
      emit(WorkOrderDetailState(detail: detail));
    } on ApiException catch (_) {
      emit(WorkOrderDetailState(detail: current));
    }
  }

  Future<bool> cancel(String no) async {
    if (state.cancelling) return false;
    if (_pendingCancelKey == null || _pendingCancelNo != no) {
      _pendingCancelKey = generateIdempotencyKey();
      _pendingCancelNo = no;
    }
    emit(WorkOrderDetailState(detail: state.detail, cancelling: true));
    try {
      await _repository.cancelWorkOrder(no, idempotencyKey: _pendingCancelKey!);
      _pendingCancelKey = null;
      _pendingCancelNo = null;
      emit(WorkOrderDetailState(detail: state.detail));
      await load(no);
      return true;
    } on ApiException catch (e) {
      final retryable =
          e.type == ApiErrorType.timeout ||
          e.type == ApiErrorType.network ||
          e.type == ApiErrorType.server ||
          e.type == ApiErrorType.unknown;
      if (!retryable) {
        _pendingCancelKey = null;
        _pendingCancelNo = null;
      }
      emit(
        WorkOrderDetailState(
          detail: state.detail,
          error: e.code ?? e.type.name,
        ),
      );
      return false;
    }
  }
}
