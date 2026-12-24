import 'package:injectable/injectable.dart';
import 'package:partner/contracts/common/json_utils.dart';
import 'package:partner/contracts/order/order_models.dart';
import 'package:partner/contracts/order/order_repository.dart';
import 'package:partner/core/api/api_client.dart';
import 'package:partner/core/api/pagination.dart';

@LazySingleton(as: OrderRepository)
class HttpOrderRepository implements OrderRepository {
  HttpOrderRepository({required ApiClient client}) : _client = client;

  final ApiClient _client;

  @override
  Future<PageResult<PartnerOrderDto>> listOrders({
    int? deviceId,
    String? keyword,
    String? startDate,
    String? endDate,
    int page = 1,
    int pageSize = 20,
  }) => _client.get<PageResult<PartnerOrderDto>>(
    'orders',
    query: {
      'device_id': ?deviceId,
      if (keyword != null && keyword.isNotEmpty) 'keyword': keyword,
      if (startDate != null && startDate.isNotEmpty) 'start_date': startDate,
      if (endDate != null && endDate.isNotEmpty) 'end_date': endDate,
      'page': page,
      'page_size': pageSize,
    },
    decode: (json) => PageResult.fromJson(
      asMap(json) ?? const {},
      (item) => PartnerOrderDto.fromJson(asMap(item) ?? const {}),
    ),
  );
}
