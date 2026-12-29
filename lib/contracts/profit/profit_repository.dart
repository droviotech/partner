import 'package:partner/contracts/profit/profit_models.dart';
import 'package:partner/core/api/pagination.dart';

abstract class ProfitRepository {
  Future<PageResult<CommissionBillDto>> listBills({
    String? billNo,
    String? startDate,
    String? endDate,
    int page = 1,
    int pageSize = 20,
  });

  Future<CommissionBillDetailDto> billDetail(String billNo);

  Future<PageResult<CommissionBillOrderDto>> billOrders(
    String billNo, {
    int page = 1,
    int pageSize = 20,
  });

  Future<FinanceSummaryDto> financeSummary();
}
