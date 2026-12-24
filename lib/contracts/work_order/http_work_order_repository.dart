import 'package:injectable/injectable.dart';
import 'package:partner/contracts/common/json_utils.dart';
import 'package:partner/contracts/work_order/work_order_models.dart';
import 'package:partner/contracts/work_order/work_order_repository.dart';
import 'package:partner/core/api/api_client.dart';
import 'package:partner/core/api/pagination.dart';

@LazySingleton(as: WorkOrderRepository)
class HttpWorkOrderRepository implements WorkOrderRepository {
  HttpWorkOrderRepository({required ApiClient client}) : _client = client;

  final ApiClient _client;

  @override
  Future<PageResult<WorkOrderSummaryDto>> listWorkOrders({
    String? status,
    String? statusGroup,
    String? problemType,
    String? keyword,
    int page = 1,
    int pageSize = 20,
  }) => _client.get<PageResult<WorkOrderSummaryDto>>(
    'work-orders',
    query: {
      if (status != null && status.isNotEmpty) 'status': status,
      if (statusGroup != null && statusGroup.isNotEmpty)
        'status_group': statusGroup,
      if (problemType != null && problemType.isNotEmpty)
        'problem_type': problemType,
      if (keyword != null && keyword.isNotEmpty) 'keyword': keyword,
      'page': page,
      'page_size': pageSize,
    },
    decode: (json) => PageResult.fromJson(
      asMap(json) ?? const {},
      (item) => WorkOrderSummaryDto.fromJson(asMap(item) ?? const {}),
    ),
  );

  @override
  Future<WorkOrderDetailDto> workOrderDetail(String no) =>
      _client.get<WorkOrderDetailDto>(
        'work-orders/${Uri.encodeComponent(no)}',
        decode: (json) => WorkOrderDetailDto.fromJson(asMap(json) ?? const {}),
      );

  @override
  Future<WorkOrderDetailDto> createWorkOrder(
    WorkOrderCreateParams params, {
    required String idempotencyKey,
  }) => _client.post<WorkOrderDetailDto>(
    'work-orders',
    body: params.toJson(),
    headers: {'Idempotency-Key': idempotencyKey},
    decode: (json) => WorkOrderDetailDto.fromJson(asMap(json) ?? const {}),
  );

  @override
  Future<void> cancelWorkOrder(String no, {required String idempotencyKey}) =>
      _client.post<dynamic>(
        'work-orders/${Uri.encodeComponent(no)}/cancel',
        headers: {'Idempotency-Key': idempotencyKey},
      );

  @override
  Future<String> uploadImage(String filePath) async {
    final response = await _client.postMultipart<Map<String, dynamic>>(
      'uploads',
      filePath: filePath,
      fieldName: 'file',
      decode: (json) => asMap(json) ?? const {},
    );
    return asString(response['url']);
  }
}
