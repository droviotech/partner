import 'package:partner/contracts/withdrawal/withdrawal_models.dart';

class WithdrawalListState {
  const WithdrawalListState({
    this.items = const [],
    this.total = 0,
    this.loading = false,
    this.loadingMore = false,
    this.error,
    this.status,
    this.no = '',
  });

  final List<WithdrawalDto> items;
  final int total;
  final bool loading;
  final bool loadingMore;
  final String? error;
  final String? status;
  final String no;

  bool get hasMore => items.length < total;

  WithdrawalListState copyWith({
    List<WithdrawalDto>? items,
    int? total,
    bool? loading,
    bool? loadingMore,
    String? error,
    bool clearError = false,
    String? status,
    bool clearStatus = false,
    String? no,
  }) => WithdrawalListState(
    items: items ?? this.items,
    total: total ?? this.total,
    loading: loading ?? this.loading,
    loadingMore: loadingMore ?? this.loadingMore,
    error: clearError ? null : error ?? this.error,
    status: clearStatus ? null : status ?? this.status,
    no: no ?? this.no,
  );
}
