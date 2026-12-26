import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/common/finance_status.dart';
import 'package:partner/contracts/withdrawal/withdrawal_models.dart';
import 'package:partner/core/api/pagination.dart';
import 'package:partner/features/withdrawal/application/withdrawal_cubit.dart';
import 'package:partner/features/withdrawal/presentation/withdrawals_page.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

import '../../support/fake_repositories.dart';

class _WithdrawalListRepository extends FakeWithdrawalRepository {
  @override
  Future<PageResult<WithdrawalDto>> listWithdrawals({
    String? status,
    String? no,
    int page = 1,
    int pageSize = 20,
  }) async => const PageResult(
    items: [
      WithdrawalDto(
        id: 1,
        no: 'WD-20261221-001',
        partnerId: 7,
        partnerCode: 'OWN-001',
        partnerName: '测试机主',
        partnerType: 'owner',
        appliedAmountCents: 40000,
        approvedAmountCents: 0,
        payAmountCents: 0,
        status: 'pending_approval',
        appliedAt: '2026-12-21T02:00:00Z',
        approvedAt: '',
        paidAt: '',
        failedAt: '',
        adjustReason: '',
        rejectReason: '',
        minWithdrawCents: 10000,
        providerTransferNo: '',
        payoutSnapshot: null,
        payoutReadiness: PayoutReadinessDto(ready: true, blockers: []),
      ),
    ],
    total: 1,
  );
}

Widget _app(Widget home) => MaterialApp(
  locale: const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  supportedLocales: const [
    Locale('th'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  ],
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: home,
);

void main() {
  testWidgets('提现记录时间固定展示在卡片底部', (tester) async {
    final cubit = WithdrawalCubit(repository: _WithdrawalListRepository());
    await cubit.load();
    addTearDown(cubit.close);

    await tester.pumpWidget(_app(WithdrawalsPage(cubit: cubit)));
    await tester.pumpAndSettle();

    final amount = tester.getTopLeft(find.text('申请金额 ฿400'));
    final time = tester.getTopLeft(find.text('2026-12-21 09:00'));
    expect(amount.dy, lessThan(time.dy));
  });
}
