import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/common/finance_status.dart';
import 'package:partner/contracts/profit/profit_models.dart';
import 'package:partner/features/profit/presentation/profit_blockers.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

void main() {
  testWidgets('按 blocker 顺序生成提示并标记收款引导', (tester) async {
    late AppLocalizations l10n;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hans',
        ),
        supportedLocales: const [
          Locale('th'),
          Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
        ],
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Builder(
          builder: (context) {
            l10n = AppLocalizations.of(context);
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    const summary = FinanceSummaryDto(
      unsettledCents: 5000,
      settlingCents: 0,
      appliableCents: 5000,
      settledCents: 0,
      minWithdrawCents: 10000,
      withdrawalEligibility: EligibilityDto(
        eligible: false,
        blockers: ['below_min_withdraw', 'payout_not_ready'],
      ),
      payoutReadiness: PayoutReadinessDto(ready: true, blockers: []),
    );
    expect(
      withdrawalBlockerText(l10n, summary.withdrawalEligibility, summary),
      '可提现 ฿50，低于提现门槛 ฿100',
    );
    expect(isPayoutGuidanceBlocker(['below_min_withdraw']), isFalse);
    expect(isPayoutGuidanceBlocker(['payout_not_ready']), isTrue);
  });
}
