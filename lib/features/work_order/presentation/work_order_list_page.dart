import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/contracts/work_order/work_order_models.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/time/bangkok_time.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/common/presentation/partner_labels.dart';
import 'package:partner/features/work_order/application/work_order_list_cubit.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class WorkOrderListPage extends StatelessWidget {
  const WorkOrderListPage({super.key, this.cubit});

  final WorkOrderListCubit? cubit;

  @override
  Widget build(BuildContext context) {
    final provided = cubit;
    if (provided != null) {
      return BlocProvider.value(
        value: provided,
        child: const _WorkOrderListView(),
      );
    }
    return BlocProvider(
      create: (_) => getIt<WorkOrderListCubit>()..load(),
      child: const _WorkOrderListView(),
    );
  }
}

class _WorkOrderListView extends StatelessWidget {
  const _WorkOrderListView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.repairOrders)),
      body: BlocBuilder<WorkOrderListCubit, WorkOrderListState>(
        builder: (context, state) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: AppSegmentedTabs<bool>(
                  selected: state.showHistory,
                  items: [
                    AppSegmentItem(value: false, label: l10n.repairTabActive),
                    AppSegmentItem(value: true, label: l10n.repairTabHistory),
                  ],
                  onChanged: (value) =>
                      context.read<WorkOrderListCubit>().setShowHistory(value),
                ),
              ),
              Expanded(
                child: AppPagedListView<WorkOrderSummaryDto>(
                  items: state.visibleItems,
                  total: state.total,
                  loading: state.loading,
                  loadingMore: state.loadingMore,
                  error: state.error,
                  onRefresh: () => context.read<WorkOrderListCubit>().refresh(),
                  onLoadMore: () =>
                      context.read<WorkOrderListCubit>().loadMore(),
                  itemBuilder: (context, item) => _WorkOrderCard(item: item),
                  emptyIcon: Icons.build_circle_outlined,
                  emptyTitle: l10n.noWorkOrders,
                  loadFailedLabel: l10n.loadFailed,
                  tryAgainLabel: l10n.tryAgain,
                  retryLabel: l10n.retry,
                  allLoadedLabel: l10n.noMore,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _WorkOrderCard extends StatelessWidget {
  const _WorkOrderCard({required this.item});

  final WorkOrderSummaryDto item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: () => context.push('/repair/${item.no}'),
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
                    label: workOrderStatusLabel(l10n, item.status),
                    tone: workOrderStatusTone(item.status),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${item.deviceName}（${item.deviceSn}）',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              if (item.status == 'pending' && item.assigneeName.isNotEmpty) ...[
                Text(
                  '${l10n.workOrderAssignee}: ${item.assigneeName}',
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
              ],
              Row(
                children: [
                  Expanded(
                    child: Text(
                      problemTypeLabel(l10n, item.problemType),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  Text(
                    formatBangkokDateTimeString(item.createdAt),
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
              if (item.status == 'closed' && item.closeReason.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '${l10n.workOrderClosedReason}: ${item.closeReason}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
