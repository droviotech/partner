import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/work_order/work_order_models.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/features/work_order/application/work_order_form_cubit.dart';

import '../../support/fake_repositories.dart';

class RecordingWorkOrderRepository extends FakeWorkOrderRepository {
  final List<String> uploadPaths = [];
  final List<WorkOrderCreateParams> created = [];
  final List<String> keys = [];

  @override
  Future<String> uploadImage(String filePath) async {
    uploadPaths.add(filePath);
    return 'https://cdn.example.com/$filePath';
  }

  @override
  Future<WorkOrderDetailDto> createWorkOrder(
    WorkOrderCreateParams params, {
    required String idempotencyKey,
  }) async {
    created.add(params);
    keys.add(idempotencyKey);
    return workOrderDetail('WO-20261221-001');
  }
}

void main() {
  test('上传照片后提交带上附件地址与幂等键', () async {
    final repository = RecordingWorkOrderRepository();
    final cubit = WorkOrderFormCubit(repository: repository);
    cubit.init(deviceId: 1);
    cubit.setDescription('设备不出水');
    await cubit.addPhoto('/tmp/a.jpg');
    expect(cubit.state.photos.single.url, 'https://cdn.example.com//tmp/a.jpg');

    final created = await cubit.submit();
    expect(created, isNotNull);
    expect(repository.created.single.deviceId, 1);
    expect(repository.created.single.attachmentUrls, [
      'https://cdn.example.com//tmp/a.jpg',
    ]);
    expect(repository.keys.single, matches(RegExp(r'^[0-9a-f]{32}$')));
  });

  test('未选设备或未填描述不提交', () async {
    final repository = RecordingWorkOrderRepository();
    final cubit = WorkOrderFormCubit(repository: repository);
    cubit.init();
    expect(await cubit.submit(), isNull);
    expect(repository.created, isEmpty);
  });

  test('上传失败时阻止提交', () async {
    final repository = _FailingUploadRepository();
    final cubit = WorkOrderFormCubit(repository: repository);
    cubit.init(deviceId: 1);
    cubit.setDescription('设备不出水');
    await cubit.addPhoto('/tmp/a.jpg');
    expect(cubit.state.hasPhotoError, isTrue);
    expect(await cubit.submit(), isNull);
  });
}

class _FailingUploadRepository extends RecordingWorkOrderRepository {
  @override
  Future<String> uploadImage(String filePath) async {
    throw const ApiException(type: ApiErrorType.server);
  }
}
