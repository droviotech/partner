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
        builder: (context, state) => AppAsyncView<CommissionBillDetailDto>(
          value: state.detail,
          loading: state.loading,
          error: state.error,
          onRetry: () => context.read<BillDetailCubit>().load(billNo),
          loadFailedTitle: l10n.loadFailed,
          tryAgainLabel: l10n.tryAgain,
          retryLabel: l10n.retry,
          builder: (context, detail) => ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              AppSectionCard(
                title: l10n.billSummary,
                child: Column(
                  children: [
                    AppInfoRow(label: l10n.billNo, value: detail.billNo),
                    AppInfoRow(
                      label: l10n.timeLabel,
                      value: detail.businessDate,
                    ),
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
              AppSectionCard(
                title: l10n.billOrderDetails,
                child: detail.orders.isEmpty
                    ? Text(
                        l10n.noOrders,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      )
                    : Column(
                        children: detail.orders
                            .map((order) => _BillOrderRow(order: order))
                            .toList(growable: false),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BillOrderRow extends StatelessWidget {
  const _BillOrderRow({required this.order});

  final CommissionBillOrderDto order;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  order.orderNo,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              Text(
                formatBaht(order.amountCents),
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            '${order.deviceSn} · ${waterTypeLabel(l10n, order.waterType)} · ${formatVolumeMl(order.volumeMl)}',
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
          ),
          Text(
            formatBangkokDateTimeString(order.businessAt),
            style: const TextStyle(fontSize: 10, color: AppColors.textTertiary),
          ),
        ],
      ),
    );
  }
}
