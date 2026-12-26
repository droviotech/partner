import 'package:injectable/injectable.dart';
import 'package:partner/contracts/common/json_utils.dart';
import 'package:partner/contracts/payout/payout_models.dart';
import 'package:partner/contracts/payout/payout_repository.dart';
import 'package:partner/core/api/api_client.dart';

@LazySingleton(as: PayoutRepository)
class HttpPayoutRepository implements PayoutRepository {
  HttpPayoutRepository({required ApiClient client}) : _client = client;

  final ApiClient _client;

  @override
  Future<PayoutAccountDto> getAccount() => _client.get<PayoutAccountDto>(
    'payout-account',
    decode: (json) => PayoutAccountDto.fromJson(asMap(json) ?? const {}),
  );

  @override
  Future<List<PartnerBankDto>> banks() => _client.get<List<PartnerBankDto>>(
    'payout-account/banks',
    decode: (json) =>
        asMapList(json).map(PartnerBankDto.fromJson).toList(growable: false),
  );

  @override
  Future<PayoutAccountDto> saveAccount(
    PayoutAccountSaveParams params, {
    required String idempotencyKey,
  }) => _client.put<PayoutAccountDto>(
    'payout-account',
    body: params.toJson(),
    headers: {'Idempotency-Key': idempotencyKey},
    decode: (json) => PayoutAccountDto.fromJson(asMap(json) ?? const {}),
  );
}
