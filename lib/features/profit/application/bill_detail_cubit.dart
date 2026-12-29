import 'package:injectable/injectable.dart';
import 'package:partner/contracts/profit/profit_models.dart';
import 'package:partner/contracts/profit/profit_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/api/pagination.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

class BillDetailState {
  const BillDetailState({
    this.detail,
    this.orders = const [],
    this.ordersTotal = 0,
    this.loading = false,
    this.loadingMore = false,
    this.error,
  });

  final CommissionBillDetailDto? detail;
  final List<CommissionBillOrderDto> orders;
  final int ordersTotal;
  final bool loading;
  final bool loadingMore;
  final String? error;

  bool get hasMoreOrders => orders.length < ordersTotal;

  BillDetailState copyWith({
    CommissionBillDetailDto? detail,
    List<CommissionBillOrderDto>? orders,
    int? ordersTotal,
    bool? loading,
    bool? loadingMore,
    String? error,
    bool clearError = false,
  }) => BillDetailState(
    detail: detail ?? this.detail,
    orders: orders ?? this.orders,
    ordersTotal: ordersTotal ?? this.ordersTotal,
    loading: loading ?? this.loading,
    loadingMore: loadingMore ?? this.loadingMore,
    error: clearError ? null : (error ?? this.error),
  );
}

@injectable
class BillDetailCubit extends SafeCubit<BillDetailState> {
  BillDetailCubit({required ProfitRepository repository})
    : _repository = repository,
      super(const BillDetailState());

  final ProfitRepository _repository;
  static const _ordersPageSize = 20;
  String? _billNo;
  int _ordersPage = 1;

  Future<void> load(String billNo) async {
    _billNo = billNo;
    _ordersPage = 1;
    emit(const BillDetailState(loading: true));
    try {
      // 账单汇总与第一页取水订单明细并行请求，两个接口都完成后才结束 loading
      final results = await Future.wait<Object>([
        _repository.billDetail(billNo),
        _repository.billOrders(billNo, page: 1, pageSize: _ordersPageSize),
      ]);
      final detail = results[0] as CommissionBillDetailDto;
      final orders = results[1] as PageResult<CommissionBillOrderDto>;
      emit(
        BillDetailState(
          detail: detail,
          orders: orders.items,
          ordersTotal: orders.total,
        ),
      );
    } on ApiException catch (e) {
      emit(BillDetailState(error: e.code ?? e.type.name));
    }
  }

  Future<void> loadMoreOrders() async {
    final billNo = _billNo;
    if (billNo == null ||
        state.loading ||
        state.loadingMore ||
        !state.hasMoreOrders) {
      return;
    }
    final nextPage = _ordersPage + 1;
    emit(state.copyWith(loadingMore: true, clearError: true));
    try {
      final result = await _repository.billOrders(
        billNo,
        page: nextPage,
        pageSize: _ordersPageSize,
      );
      _ordersPage = nextPage;
      emit(
        state.copyWith(
          orders: [...state.orders, ...result.items],
          ordersTotal: result.total,
          loadingMore: false,
        ),
      );
    } on ApiException catch (e) {
      emit(state.copyWith(loadingMore: false, error: e.code ?? e.type.name));
    }
  }
}
