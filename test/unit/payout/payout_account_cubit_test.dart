import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/payout/payout_models.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/features/payout/application/payout_account_cubit.dart';

import '../../support/fake_repositories.dart';

class FlakyPayoutRepository extends FakePayoutRepository {
  final List<String> keys = [];
  final List<ApiException?> errors = [];

  @override
  Future<PayoutAccountDto> saveAccount(
    PayoutAccountSaveParams params, {
    required String idempotencyKey,
  }) async {
    keys.add(idempotencyKey);
    final error = errors.isEmpty ? null : errors.removeAt(0);
    if (error != null) throw error;
    return super.saveAccount(params, idempotencyKey: idempotencyKey);
  }
}

void main() {
  const params = PayoutAccountSaveParams(
    recipientType: 'individual',
    recipientName: '张三',
    bankCode: 'kbank',
    accountNo: '1234567890',
    holderName: '张三',
  );

  test('保存超时重试复用同一幂等键', () async {
    final payout = FlakyPayoutRepository()
      ..errors.addAll([const ApiException(type: ApiErrorType.timeout), null]);
    final cubit = PayoutAccountCubit(
      payoutRepository: payout,
      profitRepository: FakeProfitRepository(),
    );

    expect(await cubit.save(params), isFalse);
    expect(await cubit.save(params), isTrue);
    expect(payout.keys[0], payout.keys[1]);
    expect(payout.lastParams?.accountNo, '1234567890');
  });

  test('修改请求内容时生成新的幂等键', () async {
    final payout = FlakyPayoutRepository()
      ..errors.addAll([const ApiException(type: ApiErrorType.timeout), null]);
    final cubit = PayoutAccountCubit(
      payoutRepository: payout,
      profitRepository: FakeProfitRepository(),
    );
    await cubit.save(params);
    await cubit.save(
      const PayoutAccountSaveParams(
        recipientType: 'individual',
        recipientName: '张三',
        bankCode: 'kbank',
        accountNo: '9999999999',
        holderName: '张三',
      ),
    );
    expect(payout.keys[0], isNot(payout.keys[1]));
  });
}
