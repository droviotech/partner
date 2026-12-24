import 'package:partner/contracts/payout/payout_models.dart';

abstract class PayoutRepository {
  Future<PayoutAccountDto> getAccount();

  Future<List<PartnerBankDto>> banks();

  Future<PayoutAccountDto> saveAccount(
    PayoutAccountSaveParams params, {
    required String idempotencyKey,
  });
}
