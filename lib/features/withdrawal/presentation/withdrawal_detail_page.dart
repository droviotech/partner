import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/contracts/withdrawal/withdrawal_models.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/time/bangkok_time.dart';
import 'package:partner/core/utils/money_format.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/common/presentation/partner_labels.dart';
import 'package:partner/features/withdrawal/application/withdrawal_detail_cubit.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class WithdrawalDetailPage extends StatelessWidget {
  const WithdrawalDetailPage({
    super.key,
    required this.withdrawalId,
    this.cubit,
  });

  final int withdrawalId;
  final WithdrawalDetailCubit? cubit;

  @override
  Widget build(BuildContext context) {
    final provided = cubit;
    if (provided != null) {
      return BlocProvider.value(
        value: provided,
        child: _WithdrawalDetailView(withdrawalId: withdrawalId),
      );
    }
    return BlocProvider(
      create: (_) => getIt<WithdrawalDetailCubit>()..load(withdrawalId),
      child: _WithdrawalDetailView(withdrawalId: withdrawalId),
    );
  }
}

class _WithdrawalDetailView extends StatelessWidget {
  const _WithdrawalDetailView({required this.withdrawalId});

  final int withdrawalId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.withdrawalDetail)),
      body: BlocBuilder<WithdrawalDetailCubit, WithdrawalDetailState>(
        builder: (context, state) => AppAsyncView<WithdrawalDetailDto>(
          value: state.detail,
          loading: state.loading,
          error: state.error,
          onRetry: () =>
              context.read<WithdrawalDetailCubit>().load(withdrawalId),
          loadFailedTitle: l10n.loadFailed,
          tryAgainLabel: l10n.tryAgain,
          retryLabel: l10n.retry,
          builder: (context, detail) {
            final timeline = _timelineItems(l10n, detail);
            return ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                AppSectionCard(
                  title: l10n.withdrawalInfo,
                  child: Column(
                    children: [
                      AppInfoRow(label: l10n.withdrawalNo, value: detail.no),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.xs,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                l10n.withdrawalStatus,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                            AppStatusChip(
                              label: withdrawalStatusLabel(l10n, detail.status),
                              tone: withdrawalStatusTone(detail.status),
                            ),
                          ],
                        ),
                      ),
                      AppInfoRow(
                        label: l10n.withdrawalAppliedAmount,
                        value: formatBaht(detail.appliedAmountCents),
                      ),
                      if (detail.payAmountCents > 0 ||
                          detail.approvedAmountCents > 0)
                        AppInfoRow(
                          label: l10n.withdrawalPayAmount,
                          value: detail.payAmountCents > 0
                              ? formatBaht(detail.payAmountCents)
                              : '—',
                        ),
                      if (detail.providerTransferNo.isNotEmpty)
                        AppInfoRow(
                          label: l10n.withdrawalTransferNo,
                          value: detail.providerTransferNo,
                        ),
                      if (detail.adjustReason.isNotEmpty)
                        AppInfoRow(
                          label: l10n.withdrawalAdjustReason,
                          value: detail.adjustReason,
                        ),
                      if (detail.rejectReason.isNotEmpty)
                        AppInfoRow(
                          label: l10n.withdrawalRejectReason,
                          value: detail.rejectReason,
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                if (detail.payoutSnapshot != null &&
                    detail.payoutSnapshot!.isNotEmpty) ...[
                  AppSectionCard(
                    title: l10n.withdrawalPayoutAccount,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${detail.payoutSnapshot!['bank_code'] ?? ''} · ••••${detail.payoutSnapshot!['account_last4'] ?? ''}',
                          style: const TextStyle(fontSize: 13),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${detail.payoutSnapshot!['holder_name'] ?? ''}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                ],
                AppSectionCard(
                  title: l10n.withdrawalTimeline,
                  child: timeline.isEmpty
                      ? Text(
                          l10n.noData,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        )
                      : AppTimeline(items: timeline),
                ),
                const SizedBox(height: AppSpacing.xl),
              ],
            );
          },
        ),
      ),
    );
  }

  List<AppTimelineItem> _timelineItems(
    AppLocalizations l10n,
    WithdrawalDetailDto detail,
  ) {
    return detail.events
        .map((event) {
          final note = event.eventType == 'pay_failed'
              ? withdrawalFailureReasonLabel(l10n, event.note)
              : event.note.trim();
          final parts = <String>[
            if (note != null && note.isNotEmpty) note,
            if (event.providerTransferNo.trim().isNotEmpty)
              '${l10n.withdrawalTransferNo}: ${event.providerTransferNo.trim()}',
            if (event.operatorName.trim().isNotEmpty) event.operatorName.trim(),
          ];
          return AppTimelineItem(
            title: withdrawalEventLabel(l10n, event.eventType),
            subtitle: parts.isEmpty ? null : parts.join(' · '),
            time: formatBangkokDateTimeString(event.createdAt),
          );
        })
        .toList(growable: false);
  }
}
