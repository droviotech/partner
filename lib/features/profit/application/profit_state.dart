import 'package:partner/contracts/profit/profit_models.dart';
import 'package:partner/core/utils/business_date.dart';

class ProfitState {
  const ProfitState({
    this.summary,
    this.bills = const [],
    this.total = 0,
    this.loading = false,
    this.loadingMore = false,
    this.error,
    this.billNo = '',
    this.preset = DateRangePreset.all,
    this.startDate,
    this.endDate,
  });

  final FinanceSummaryDto? summary;
  final List<CommissionBillDto> bills;
  final int total;
  final bool loading;
  final bool loadingMore;
  final String? error;
  final String billNo;
  final DateRangePreset preset;
  final String? startDate;
  final String? endDate;

  bool get hasMore => bills.length < total;

  ProfitState copyWith({
    FinanceSummaryDto? summary,
    List<CommissionBillDto>? bills,
    int? total,
    bool? loading,
    bool? loadingMore,
    String? error,
    bool clearError = false,
    String? billNo,
    DateRangePreset? preset,
    String? startDate,
    String? endDate,
    bool clearCustomDates = false,
  }) => ProfitState(
    summary: summary ?? this.summary,
    bills: bills ?? this.bills,
    total: total ?? this.total,
    loading: loading ?? this.loading,
    loadingMore: loadingMore ?? this.loadingMore,
    error: clearError ? null : error ?? this.error,
    billNo: billNo ?? this.billNo,
    preset: preset ?? this.preset,
    startDate: clearCustomDates ? null : startDate ?? this.startDate,
    endDate: clearCustomDates ? null : endDate ?? this.endDate,
  );
}
