import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/contracts/withdrawal/withdrawal_models.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/design/app_text_styles.dart';
import 'package:partner/core/time/bangkok_time.dart';
import 'package:partner/core/utils/money_format.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/common/presentation/partner_labels.dart';
import 'package:partner/features/withdrawal/application/withdrawal_cubit.dart';
import 'package:partner/features/withdrawal/application/withdrawal_list_state.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class WithdrawalsPage extends StatelessWidget {
  const WithdrawalsPage({super.key, this.cubit});

  final WithdrawalCubit? cubit;

  @override
  Widget build(BuildContext context) {
    final provided = cubit;
    if (provided != null) {
      return BlocProvider.value(
        value: provided,
        child: const _WithdrawalsView(),
      );
    }
    return BlocProvider(
      create: (_) => getIt<WithdrawalCubit>()..load(),
      child: const _WithdrawalsView(),
    );
  }
}

class _WithdrawalsView extends StatelessWidget {
  const _WithdrawalsView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.withdrawalRecords)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.sm,
            ),
            child: TextField(
              style: AppTextStyles.searchText,
              textInputAction: TextInputAction.search,
              onSubmitted: (value) =>
                  context.read<WithdrawalCubit>().setNo(value),
              decoration: InputDecoration(
                hintText: l10n.withdrawalSearchHint,
                hintStyle: AppTextStyles.searchHint,
              ),
            ),
          ),
          BlocBuilder<WithdrawalCubit, WithdrawalListState>(
            buildWhen: (prev, next) => prev.status != next.status,
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: AppScrollableTabs<String>(
                  selected: state.status ?? '',
                  items: [
                    AppSegmentItem(value: '', label: l10n.withdrawalAll),
                    AppSegmentItem(
                      value: 'pending_approval',
                      label: l10n.withdrawalStatusPendingApproval,
                    ),
                    AppSegmentItem(
                      value: 'paying',
                      label: l10n.withdrawalStatusPaying,
                    ),
                    AppSegmentItem(
                      value: 'paid',
                      label: l10n.withdrawalStatusPaid,
                    ),
                    AppSegmentItem(
                      value: 'pay_failed',
                      label: l10n.withdrawalStatusFailed,
                    ),
                    AppSegmentItem(
                      value: 'rejected',
                      label: l10n.withdrawalStatusRejected,
                    ),
                  ],
                  onChanged: (value) => context
                      .read<WithdrawalCubit>()
                      .setStatus(value.isEmpty ? null : value),
                ),
              );
            },
          ),
          const SizedBox(height: AppSpacing.sm),
          Expanded(
            child: BlocBuilder<WithdrawalCubit, WithdrawalListState>(
              builder: (context, state) => AppPagedListView<WithdrawalDto>(
                items: state.items,
                total: state.total,
                loading: state.loading,
                loadingMore: state.loadingMore,
                error: state.error,
                onRefresh: () => context.read<WithdrawalCubit>().refresh(),
                onLoadMore: () => context.read<WithdrawalCubit>().loadMore(),
                itemBuilder: (context, item) => _WithdrawalCard(
                  item: item,
                  onTap: () => _openDetail(context, item.id),
                ),
                emptyIcon: Icons.account_balance_wallet_outlined,
                emptyTitle: l10n.noWithdrawals,
                loadFailedLabel: l10n.loadFailed,
                tryAgainLabel: l10n.tryAgain,
                retryLabel: l10n.retry,
                allLoadedLabel: l10n.noMore,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> _openDetail(BuildContext context, int id) =>
    context.push<void>('/withdrawals/$id');

class _WithdrawalCard extends StatelessWidget {
  const _WithdrawalCard({required this.item, required this.onTap});

  final WithdrawalDto item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item.no,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  AppStatusChip(
                    label: withdrawalStatusLabel(l10n, item.status),
                    tone: withdrawalStatusTone(item.status),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${l10n.withdrawalAppliedAmount} ${formatBaht(item.appliedAmountCents)}',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  if (withdrawalShowsPayAmount(item.status))
                    Text(
                      '${l10n.withdrawalPayAmount} ${formatBaht(item.payAmountCents)}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                formatBangkokDateTimeString(item.appliedAt),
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
