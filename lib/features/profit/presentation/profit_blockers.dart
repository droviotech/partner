import 'package:partner/contracts/common/finance_status.dart';
import 'package:partner/contracts/profit/profit_models.dart';
import 'package:partner/core/utils/money_format.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

/// 按后端固定顺序把 eligibility.blockers 映射为当前语言提示。
String? withdrawalBlockerText(
  AppLocalizations l10n,
  EligibilityDto eligibility,
  FinanceSummaryDto summary,
) {
  if (eligibility.eligible) return null;
  return withdrawalBlockersText(l10n, eligibility.blockers, summary) ??
      l10n.profitBlockedGeneric;
}

/// 把一组提现阻塞码映射为当前语言提示，无匹配返回 null。
///
/// 阻塞码同时用于 H05 的 withdrawal_eligibility.blockers 与申请提现被拒时
/// PARTNER_WITHDRAWAL_NOT_ELIGIBLE 错误响应的 details.blockers。
String? withdrawalBlockersText(
  AppLocalizations l10n,
  List<String> blockers,
  FinanceSummaryDto summary,
) {
  for (final code in blockers) {
    final message = switch (code) {
      'partner_disabled' => l10n.profitPartnerDisabled,
      'payout_not_registered' => l10n.profitPayoutNotRegistered,
      'payout_not_ready' => l10n.profitPayoutNotReady,
      'active_withdrawal' => l10n.profitActiveWithdrawal,
      'no_withdrawable_amount' => l10n.profitNoWithdrawable,
      'below_min_withdraw' => l10n.profitBelowMin(
        formatBaht(summary.appliableCents),
        formatBaht(summary.minWithdrawCents),
      ),
      _ => null,
    };
    if (message != null) return message;
  }
  return null;
}

bool isPayoutGuidanceBlocker(List<String> blockers) =>
    blockers.contains('payout_not_registered') ||
    blockers.contains('payout_not_ready');
