import 'package:injectable/injectable.dart';
import 'package:partner/contracts/common/json_utils.dart';
import 'package:partner/contracts/home/home_models.dart';
import 'package:partner/contracts/home/home_repository.dart';
import 'package:partner/core/api/api_client.dart';

@LazySingleton(as: HomeRepository)
class HttpHomeRepository implements HomeRepository {
  HttpHomeRepository({required ApiClient client}) : _client = client;

  final ApiClient _client;

  @override
  Future<PartnerHomeDto> loadHome() => _client.get<PartnerHomeDto>(
    'home',
    decode: (json) => PartnerHomeDto.fromJson(asMap(json) ?? const {}),
  );
}
