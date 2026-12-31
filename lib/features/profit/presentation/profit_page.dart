import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/contracts/profit/profit_models.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/design/app_text_styles.dart';
import 'package:partner/core/utils/money_format.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/common/presentation/partner_labels.dart';
import 'package:partner/features/common/presentation/date_range_filter_button.dart';
import 'package:partner/features/profit/application/profit_cubit.dart';
import 'package:partner/features/profit/application/profit_state.dart';
import 'package:partner/features/profit/presentation/profit_blockers.dart';
import 'package:partner/features/withdrawal/application/withdrawal_apply_cubit.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class ProfitPage extends StatelessWidget {
  const ProfitPage({super.key, this.cubit, this.applyCubit});

  final ProfitCubit? cubit;
  final WithdrawalApplyCubit? applyCubit;

  @override
  Widget build(BuildContext context) {
    final providedCubit = cubit;
    final providedApply = applyCubit;
    if (providedCubit != null && providedApply != null) {
      return MultiBlocProvider(
        providers: [
          BlocProvider.value(value: providedCubit),
          BlocProvider.value(value: providedApply),
        ],
        child: const _ProfitView(),
      );
    }
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<ProfitCubit>()..load()),
        BlocProvider(create: (_) => getIt<WithdrawalApplyCubit>()),
      ],
      child: const _ProfitView(),
    );
  }
}

class _ProfitView extends StatelessWidget {
  const _ProfitView();

  Future<void> _applyWithdraw(
    BuildContext context,
    FinanceSummaryDto summary,
  ) async {
    final l10n = AppLocalizations.of(context);
    final applyCubit = context.read<WithdrawalApplyCubit>();
    final profitCubit = context.read<ProfitCubit>();
    final amount = formatBaht(summary.appliableCents);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.withdrawApplyTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.withdrawCurrentAmount,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              amount,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              l10n.profitMinWithdrawHint(formatBaht(summary.minWithdrawCents)),
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.withdrawSubmit),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    final second = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.withdrawConfirmTitle(amount)),
        content: Text(l10n.withdrawConfirmNote),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.confirm),
          ),
        ],
      ),
    );
    if (second != true || !context.mounted) return;

    final ok = await applyCubit.submit();
    if (!context.mounted) return;
    if (ok) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.withdrawSubmitted)));
      await profitCubit.refresh();
      return;
    }

    // 历史分润重算等会让可提现金额变动，提交被拒后先刷新三卡与提现资格，
    // 再按最新余额给出具体原因（如低于提现门槛、暂无可提现金额），不用笼统的「操作失败」
    await profitCubit.refresh();
    if (!context.mounted) return;
    final latest = profitCubit.state.summary ?? summary;
    final rejected =
        applyCubit.state.error == 'PARTNER_WITHDRAWAL_NOT_ELIGIBLE';
    final message = rejected
        ? withdrawalBlockersText(l10n, applyCubit.state.blockers, latest) ??
              l10n.profitBlockedGeneric
        : l10n.unknownError;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.profitOrders),
        actions: [
          TextButton(
            onPressed: () => context.push('/withdrawals'),
            child: Text(l10n.withdrawalRecords),
          ),
        ],
      ),
      body: BlocBuilder<ProfitCubit, ProfitState>(
        builder: (context, state) {
          final summary = state.summary;
          if (summary == null && state.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (summary == null && state.error != null) {
            return AppEmptyState(
              icon: Icons.cloud_off_outlined,
              title: l10n.loadFailed,
              actionLabel: l10n.retry,
              onAction: () => context.read<ProfitCubit>().load(),
            );
          }
          if (summary == null) return const SizedBox.shrink();

          final canApply = summary.withdrawalEligibility.eligible;
          final blocker = canApply
              ? null
              : withdrawalBlockerText(
                  l10n,
                  summary.withdrawalEligibility,
                  summary,
                );
          final showPayoutLink = isPayoutGuidanceBlocker(
            summary.withdrawalEligibility.blockers,
          );
          final header = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: _AmountCard(
                      label: l10n.homeSettling,
                      cents: summary.settlingCents,
                      color: AppColors.warning,
                      background: AppColors.warningSoft,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: _AmountCard(
                      label: l10n.homeWithdrawable,
                      cents: summary.appliableCents,
                      color: AppColors.primary,
                      background: AppColors.primarySoft,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: _AmountCard(
                      label: l10n.homeSettled,
                      cents: summary.settledCents,
                      color: AppColors.success,
                      background: AppColors.successSoft,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              AppPrimaryButton(
                label: l10n.profitApplyWithdraw,
                onPressed: canApply
                    ? () => _applyWithdraw(context, summary)
                    : null,
              ),
              if (blocker != null) ...[
                const SizedBox(height: AppSpacing.xs),
                Text(
                  blocker,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
              if (showPayoutLink)
                Center(
                  child: TextButton(
                    onPressed: () async {
                      await context.push('/payout-account');
                      if (!context.mounted) return;
                      // 收款账户保存后返回分润订单需要刷新结算卡与提现资格
                      await context.read<ProfitCubit>().load();
                    },
                    child: Text(l10n.payoutAccountTitle),
                  ),
                ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      style: AppTextStyles.searchText,
                      textInputAction: TextInputAction.search,
                      onSubmitted: (value) =>
                          context.read<ProfitCubit>().setBillNo(value),
                      decoration: InputDecoration(
                        hintText: l10n.billNo,
                        hintStyle: AppTextStyles.searchHint,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 150),
                    child: DateRangeFilterButton(
                      preset: state.preset,
                      startDate: state.startDate,
                      endDate: state.endDate,
                      onChanged: (selection) =>
                          context.read<ProfitCubit>().setPreset(
                            selection.preset,
                            customStart: selection.customStart,
                            customEnd: selection.customEnd,
                          ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
            ],
          );
          return AppPagedListView<CommissionBillDto>(
            header: header,
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.xl,
            ),
            items: state.bills,
            total: state.total,
            loading: state.loading,
            loadingMore: state.loadingMore,
            error: state.error,
            onRefresh: () => context.read<ProfitCubit>().refresh(),
            onLoadMore: () => context.read<ProfitCubit>().loadMore(),
            itemBuilder: (context, bill) => _BillCard(bill: bill),
            emptyIcon: Icons.receipt_long_outlined,
            emptyTitle: l10n.profitNoBills,
            loadFailedLabel: l10n.loadFailed,
            tryAgainLabel: l10n.tryAgain,
            retryLabel: l10n.retry,
            allLoadedLabel: l10n.noMore,
          );
        },
      ),
    );
  }
}

class _AmountCard extends StatelessWidget {
  const _AmountCard({
    required this.label,
    required this.cents,
    required this.color,
    required this.background,
  });

  final String label;
  final int cents;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 11, color: color),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.xs),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              formatBaht(cents),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: cents < 0 ? AppColors.error : color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BillCard extends StatelessWidget {
  const _BillCard({required this.bill});

  final CommissionBillDto bill;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: () => context.push('/profit/${bill.billNo}'),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      bill.billNo,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    formatBaht(bill.amountCents),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${l10n.billOrderCount} ${bill.orderCount} · ${waterVolumeSummary(l10n, bill.pureVolumeMl, bill.mineralVolumeMl)}',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                bill.businessDate,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
