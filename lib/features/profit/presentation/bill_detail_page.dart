import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/contracts/profit/profit_models.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/time/bangkok_time.dart';
import 'package:partner/core/utils/money_format.dart';
import 'package:partner/core/utils/volume_format.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/common/presentation/partner_labels.dart';
import 'package:partner/features/profit/application/bill_detail_cubit.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class BillDetailPage extends StatelessWidget {
  const BillDetailPage({super.key, required this.billNo, this.cubit});

  final String billNo;
  final BillDetailCubit? cubit;

  @override
  Widget build(BuildContext context) {
    final provided = cubit;
    if (provided != null) {
      return BlocProvider.value(
        value: provided,
        child: _BillDetailView(billNo: billNo),
      );
    }
    return BlocProvider(
      create: (_) => getIt<BillDetailCubit>()..load(billNo),
      child: _BillDetailView(billNo: billNo),
    );
  }
}

class _BillDetailView extends StatelessWidget {
  const _BillDetailView({required this.billNo});

  final String billNo;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.billDetail)),
      body: BlocBuilder<BillDetailCubit, BillDetailState>(
        builder: (context, state) {
          final detail = state.detail;
          return AppPagedListView<CommissionBillOrderDto>(
            header: detail == null ? null : _buildHeader(context, detail),
            items: state.orders,
            total: state.ordersTotal,
            loading: state.loading,
            loadingMore: state.loadingMore,
            error: state.error,
            onRefresh: () => context.read<BillDetailCubit>().load(billNo),
            onLoadMore: () => context.read<BillDetailCubit>().loadMoreOrders(),
            itemBuilder: (context, order) => _BillOrderRow(order: order),
            emptyIcon: Icons.receipt_long_outlined,
            emptyTitle: l10n.noOrders,
            loadFailedLabel: l10n.loadFailed,
            tryAgainLabel: l10n.tryAgain,
            retryLabel: l10n.retry,
            allLoadedLabel: l10n.noMore,
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, CommissionBillDetailDto detail) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSectionCard(
          title: l10n.billSummary,
          child: Column(
            children: [
              AppInfoRow(label: l10n.billNo, value: detail.billNo),
              AppInfoRow(label: l10n.timeLabel, value: detail.businessDate),
              AppInfoRow(
                label: l10n.billDeviceCount,
                value: '${detail.deviceCount}',
              ),
              AppInfoRow(
                label: l10n.billOrderCount,
                value: '${detail.orderCount}',
              ),
              AppInfoRow(
                label: l10n.billTotalVolume,
                value: waterVolumeSummary(
                  l10n,
                  detail.pureVolumeMl,
                  detail.mineralVolumeMl,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppSectionCard(
          title: l10n.billTotalProfit,
          child: Column(
            children: [
              AppInfoRow(
                label: l10n.billPureProfit,
                value: formatBaht(detail.pureAmountCents),
              ),
              AppInfoRow(
                label: l10n.billMineralProfit,
                value: formatBaht(detail.mineralAmountCents),
              ),
              AppInfoRow(
                label: l10n.billTotal,
                value: formatBaht(detail.amountCents),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          l10n.billOrderDetails,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
      ],
    );
  }
}

class _BillOrderRow extends StatelessWidget {
  const _BillOrderRow({required this.order});

  final CommissionBillOrderDto order;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    order.orderNo,
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
                Text(
                  formatBaht(order.amountCents),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              '${order.deviceSn} · ${waterTypeLabel(l10n, order.waterType)} · ${formatVolumeMl(order.volumeMl)}',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              formatBangkokDateTimeString(order.businessAt),
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
