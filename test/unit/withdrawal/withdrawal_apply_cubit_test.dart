import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/withdrawal/withdrawal_models.dart';
import 'package:partner/contracts/withdrawal/withdrawal_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/api/pagination.dart';
import 'package:partner/features/withdrawal/application/withdrawal_apply_cubit.dart';

import '../../support/fake_repositories.dart';

class ControlledWithdrawalRepository implements WithdrawalRepository {
  final List<String> keys = [];
  final List<ApiException?> errors = [];
  int calls = 0;

  @override
  Future<WithdrawalDetailDto> createWithdrawal({
    required String idempotencyKey,
  }) async {
    keys.add(idempotencyKey);
    calls += 1;
    final error = errors.isEmpty ? null : errors.removeAt(0);
    if (error != null) throw error;
    return FakeWithdrawalRepository().withdrawalDetail(1);
  }

  @override
  Future<PageResult<WithdrawalDto>> listWithdrawals({
    String? status,
    String? no,
    int page = 1,
    int pageSize = 20,
  }) async => const PageResult(items: [], total: 0);

  @override
  Future<WithdrawalDetailDto> withdrawalDetail(int id) async =>
      FakeWithdrawalRepository().withdrawalDetail(id);
}

void main() {
  test('超时重试复用幂等键，成功后下一次申请换新键', () async {
    final repository = ControlledWithdrawalRepository()
      ..errors.addAll([
        const ApiException(type: ApiErrorType.timeout),
        null,
        null,
      ]);
    final cubit = WithdrawalApplyCubit(repository: repository);

    expect(await cubit.submit(), isFalse);
    expect(await cubit.submit(), isTrue);
    expect(repository.keys[0], repository.keys[1]);
    expect(cubit.state.success, isTrue);

    await cubit.submit();
    expect(repository.keys[2], isNot(repository.keys[0]));
  });

  test('申请被拒时保留 details.blockers 供页面展示原因', () async {
    final repository = ControlledWithdrawalRepository()
      ..errors.add(
        const ApiException(
          type: ApiErrorType.business,
          statusCode: 409,
          code: 'PARTNER_WITHDRAWAL_NOT_ELIGIBLE',
          details: {
            'blockers': ['below_min_withdraw'],
          },
        ),
      );
    final cubit = WithdrawalApplyCubit(repository: repository);
    expect(await cubit.submit(), isFalse);
    expect(cubit.state.error, 'PARTNER_WITHDRAWAL_NOT_ELIGIBLE');
    expect(cubit.state.blockers, ['below_min_withdraw']);
  });

  test('业务失败后清除旧幂等键', () async {
    final repository = ControlledWithdrawalRepository()
      ..errors.addAll([
        const ApiException(
          type: ApiErrorType.business,
          code: 'PARTNER_WITHDRAWAL_NOT_ELIGIBLE',
        ),
        null,
      ]);
    final cubit = WithdrawalApplyCubit(repository: repository);
    expect(await cubit.submit(), isFalse);
    expect(cubit.state.error, 'PARTNER_WITHDRAWAL_NOT_ELIGIBLE');
    expect(await cubit.submit(), isTrue);
    expect(repository.keys[1], isNot(repository.keys[0]));
  });
}
