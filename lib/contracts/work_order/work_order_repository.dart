import 'package:partner/contracts/work_order/work_order_models.dart';
import 'package:partner/core/api/pagination.dart';

abstract class WorkOrderRepository {
  Future<PageResult<WorkOrderSummaryDto>> listWorkOrders({
    String? status,
    String? statusGroup,
    String? problemType,
    String? keyword,
    int page = 1,
    int pageSize = 20,
  });

  Future<WorkOrderDetailDto> workOrderDetail(String no);

  Future<WorkOrderDetailDto> createWorkOrder(
    WorkOrderCreateParams params, {
    required String idempotencyKey,
  });

  Future<void> cancelWorkOrder(String no, {required String idempotencyKey});

  Future<String> uploadImage(String filePath);
}
