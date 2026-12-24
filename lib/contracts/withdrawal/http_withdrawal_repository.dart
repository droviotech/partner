import 'package:injectable/injectable.dart';
import 'package:partner/contracts/common/json_utils.dart';
import 'package:partner/contracts/withdrawal/withdrawal_models.dart';
import 'package:partner/contracts/withdrawal/withdrawal_repository.dart';
import 'package:partner/core/api/api_client.dart';
import 'package:partner/core/api/pagination.dart';

@LazySingleton(as: WithdrawalRepository)
class HttpWithdrawalRepository implements WithdrawalRepository {
  HttpWithdrawalRepository({required ApiClient client}) : _client = client;

  final ApiClient _client;

  @override
  Future<PageResult<WithdrawalDto>> listWithdrawals({
    String? status,
    String? no,
    int page = 1,
    int pageSize = 20,
  }) => _client.get<PageResult<WithdrawalDto>>(
    'withdrawals',
    query: {
      if (status != null && status.isNotEmpty) 'status': status,
      if (no != null && no.isNotEmpty) 'no': no,
      'page': page,
      'page_size': pageSize,
    },
    decode: (json) => PageResult.fromJson(
      asMap(json) ?? const {},
      (item) => WithdrawalDto.fromJson(asMap(item) ?? const {}),
    ),
  );

  @override
  Future<WithdrawalDetailDto> withdrawalDetail(int id) =>
      _client.get<WithdrawalDetailDto>(
        'withdrawals/$id',
        decode: (json) => WithdrawalDetailDto.fromJson(asMap(json) ?? const {}),
      );

  @override
  Future<WithdrawalDetailDto> createWithdrawal({
    required String idempotencyKey,
  }) => _client.post<WithdrawalDetailDto>(
    'withdrawals',
    headers: {'Idempotency-Key': idempotencyKey},
    decode: (json) => WithdrawalDetailDto.fromJson(asMap(json) ?? const {}),
  );
}
