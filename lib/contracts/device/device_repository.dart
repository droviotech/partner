import 'package:partner/contracts/device/device_models.dart';
import 'package:partner/core/api/pagination.dart';

abstract class DeviceRepository {
  Future<PageResult<PartnerDeviceDto>> listDevices({
    String? keyword,
    String? ownership,
    String? networkStatus,
    String? runStatus,
    bool? abnormal,
    int page = 1,
    int pageSize = 20,
  });

  Future<PartnerDeviceDetailDto> deviceDetail(int id);
}
