import 'package:injectable/injectable.dart';
import 'package:partner/contracts/common/json_utils.dart';
import 'package:partner/contracts/profit/profit_models.dart';
import 'package:partner/contracts/profit/profit_repository.dart';
import 'package:partner/core/api/api_client.dart';
import 'package:partner/core/api/pagination.dart';

@LazySingleton(as: ProfitRepository)
class HttpProfitRepository implements ProfitRepository {
  HttpProfitRepository({required ApiClient client}) : _client = client;

  final ApiClient _client;

  @override
  Future<PageResult<CommissionBillDto>> listBills({
    String? billNo,
    String? startDate,
    String? endDate,
    int page = 1,
    int pageSize = 20,
  }) => _client.get<PageResult<CommissionBillDto>>(
    'commission-bills',
    query: {
      if (billNo != null && billNo.isNotEmpty) 'bill_no': billNo,
      if (startDate != null && startDate.isNotEmpty) 'start_date': startDate,
      if (endDate != null && endDate.isNotEmpty) 'end_date': endDate,
      'page': page,
      'page_size': pageSize,
    },
    decode: (json) => PageResult.fromJson(
      asMap(json) ?? const {},
      (item) => CommissionBillDto.fromJson(asMap(item) ?? const {}),
    ),
  );

  @override
  Future<CommissionBillDetailDto> billDetail(String billNo) =>
      _client.get<CommissionBillDetailDto>(
        'commission-bills/${Uri.encodeComponent(billNo)}',
        decode: (json) =>
            CommissionBillDetailDto.fromJson(asMap(json) ?? const {}),
      );

  @override
  Future<PageResult<CommissionBillOrderDto>> billOrders(
    String billNo, {
    int page = 1,
    int pageSize = 20,
  }) => _client.get<PageResult<CommissionBillOrderDto>>(
    'commission-bills/${Uri.encodeComponent(billNo)}/orders',
    query: {'page': page, 'page_size': pageSize},
    decode: (json) => PageResult.fromJson(
      asMap(json) ?? const {},
      (item) => CommissionBillOrderDto.fromJson(asMap(item) ?? const {}),
    ),
  );

  @override
  Future<FinanceSummaryDto> financeSummary() => _client.get<FinanceSummaryDto>(
    'finance/summary',
    decode: (json) => FinanceSummaryDto.fromJson(asMap(json) ?? const {}),
  );
}
