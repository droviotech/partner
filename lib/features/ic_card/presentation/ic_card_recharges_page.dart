import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/contracts/ic_card/ic_card_models.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/time/bangkok_time.dart';
import 'package:partner/core/utils/money_format.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/common/presentation/partner_labels.dart';
import 'package:partner/features/ic_card/application/recharge_history_cubit.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class ICCardRechargesPage extends StatelessWidget {
  const ICCardRechargesPage({super.key, this.cubit});

  final RechargeHistoryCubit? cubit;

  @override
  Widget build(BuildContext context) {
    final provided = cubit;
    if (provided != null) {
      return BlocProvider.value(value: provided, child: const _RechargesView());
    }
    return BlocProvider(
      create: (_) => getIt<RechargeHistoryCubit>()..load(),
      child: const _RechargesView(),
    );
  }
}

class _RechargesView extends StatelessWidget {
  const _RechargesView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.rechargeRecords)),
      body: BlocBuilder<RechargeHistoryCubit, RechargeHistoryState>(
        builder: (context, state) => AppPagedListView<RechargeOrderDto>(
          items: state.items,
          total: state.total,
          loading: state.loading,
          loadingMore: state.loadingMore,
          error: state.error,
          onRefresh: () => context.read<RechargeHistoryCubit>().refresh(),
          onLoadMore: () => context.read<RechargeHistoryCubit>().loadMore(),
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          header: Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: AppSectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.rechargeTotal,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    formatBaht(state.paidTotalCents),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          itemBuilder: (context, order) => _RechargeOrderCard(
            order: order,
            channelLabel: rechargeChannelLabel(l10n, order.paymentMethod),
          ),
          emptyIcon: Icons.receipt_long_outlined,
          emptyTitle: l10n.noRechargeRecords,
          loadFailedLabel: l10n.loadFailed,
          tryAgainLabel: l10n.tryAgain,
          retryLabel: l10n.retry,
          allLoadedLabel: l10n.noMore,
        ),
      ),
    );
  }
}

class _RechargeOrderCard extends StatelessWidget {
  const _RechargeOrderCard({required this.order, required this.channelLabel});

  final RechargeOrderDto order;
  final String channelLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      child: InkWell(
        onLongPress: () => _showCopySheet(context),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      order.cardNo,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    formatBaht(order.amountCents),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      order.orderNo,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    channelLabel,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      formatBangkokDateTimeString(order.createdAt),
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.textTertiary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  AppStatusChip(
                    label: rechargeStatusLabel(l10n, order.status),
                    tone: rechargeStatusTone(order.status),
                  ),
                  if (order.abnormal) ...[
                    const SizedBox(width: AppSpacing.xs),
                    AppStatusChip(
                      label: l10n.rechargeAbnormal,
                      tone: AppStatusTone.danger,
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showCopySheet(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final value = await showModalBottomSheet<String>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.copy_outlined),
              title: Text('${l10n.copy} ${l10n.icCardNo}'),
              subtitle: Text(order.cardNo),
              onTap: () => Navigator.of(sheetContext).pop(order.cardNo),
            ),
            ListTile(
              leading: const Icon(Icons.copy_outlined),
              title: Text('${l10n.copy} ${l10n.rechargeOrderNo}'),
              subtitle: Text(order.orderNo),
              onTap: () => Navigator.of(sheetContext).pop(order.orderNo),
            ),
          ],
        ),
      ),
    );
    if (value == null || value.isEmpty || !context.mounted) return;
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.copied)));
  }
}
