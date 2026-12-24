import 'package:partner/contracts/withdrawal/withdrawal_models.dart';
import 'package:partner/core/api/pagination.dart';

abstract class WithdrawalRepository {
  Future<PageResult<WithdrawalDto>> listWithdrawals({
    String? status,
    String? no,
    int page = 1,
    int pageSize = 20,
  });

  Future<WithdrawalDetailDto> withdrawalDetail(int id);

  Future<WithdrawalDetailDto> createWithdrawal({
    required String idempotencyKey,
  });
}
