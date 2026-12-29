import 'package:injectable/injectable.dart';
import 'package:partner/contracts/common/json_utils.dart';
import 'package:partner/contracts/device/device_models.dart';
import 'package:partner/contracts/device/device_repository.dart';
import 'package:partner/core/api/api_client.dart';
import 'package:partner/core/api/pagination.dart';

@LazySingleton(as: DeviceRepository)
class HttpDeviceRepository implements DeviceRepository {
  HttpDeviceRepository({required ApiClient client}) : _client = client;

  final ApiClient _client;

  @override
  Future<PageResult<PartnerDeviceDto>> listDevices({
    String? keyword,
    String? ownership,
    String? networkStatus,
    String? runStatus,
    bool? abnormal,
    int page = 1,
    int pageSize = 20,
  }) => _client.get<PageResult<PartnerDeviceDto>>(
    'devices',
    query: {
      if (keyword != null && keyword.isNotEmpty) 'keyword': keyword,
      if (ownership != null && ownership.isNotEmpty) 'ownership': ownership,
      if (networkStatus != null && networkStatus.isNotEmpty)
        'network_status': networkStatus,
      if (runStatus != null && runStatus.isNotEmpty) 'run_status': runStatus,
      if (abnormal == true) 'abnormal': 'true',
      'page': page,
      'page_size': pageSize,
    },
    decode: (json) => PageResult.fromJson(
      asMap(json) ?? const {},
      (item) => PartnerDeviceDto.fromJson(asMap(item) ?? const {}),
    ),
  );

  @override
  Future<PartnerDeviceDetailDto> deviceDetail(int id) =>
      _client.get<PartnerDeviceDetailDto>(
        'devices/$id',
        decode: (json) =>
            PartnerDeviceDetailDto.fromJson(asMap(json) ?? const {}),
      );
}
