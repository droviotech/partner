import 'package:partner/contracts/order/order_models.dart';
import 'package:partner/core/api/pagination.dart';

abstract class OrderRepository {
  Future<PageResult<PartnerOrderDto>> listOrders({
    int? deviceId,
    String? keyword,
    String? startDate,
    String? endDate,
    int page = 1,
    int pageSize = 20,
  });
}
