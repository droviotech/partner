import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/contracts/work_order/work_order_models.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/time/bangkok_time.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/common/presentation/partner_labels.dart';
import 'package:partner/features/work_order/application/work_order_detail_cubit.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class WorkOrderDetailPage extends StatelessWidget {
  const WorkOrderDetailPage({super.key, required this.orderNo, this.cubit});

  final String orderNo;
  final WorkOrderDetailCubit? cubit;

  @override
  Widget build(BuildContext context) {
    final provided = cubit;
    if (provided != null) {
      return BlocProvider.value(
        value: provided,
        child: _WorkOrderDetailView(orderNo: orderNo),
      );
    }
    return BlocProvider(
      create: (_) => getIt<WorkOrderDetailCubit>()..load(orderNo),
      child: _WorkOrderDetailView(orderNo: orderNo),
    );
  }
}

class _WorkOrderDetailView extends StatelessWidget {
  const _WorkOrderDetailView({required this.orderNo});

  final String orderNo;

  Future<void> _cancel(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.repairCancelConfirmTitle),
        content: Text(l10n.repairCancelConfirmMessage),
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
    if (confirmed != true || !context.mounted) return;
    final ok = await context.read<WorkOrderDetailCubit>().cancel(orderNo);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok ? l10n.repairCancelSuccess : l10n.unknownError),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocBuilder<WorkOrderDetailCubit, WorkOrderDetailState>(
      builder: (context, state) {
        final detail = state.detail;
        return Scaffold(
          appBar: AppBar(title: Text(l10n.workOrderDetail)),
          body: AppAsyncView<WorkOrderDetailDto>(
            value: detail,
            loading: state.loading,
            error: state.error,
            onRetry: () => context.read<WorkOrderDetailCubit>().load(orderNo),
            loadFailedTitle: l10n.loadFailed,
            tryAgainLabel: l10n.tryAgain,
            retryLabel: l10n.retry,
            builder: (context, detail) => ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                AppSectionCard(
                  title: l10n.workOrderInfo,
                  child: Column(
                    children: [
                      AppInfoRow(label: l10n.orderNo, value: detail.no),
                      AppInfoRow(label: 'SN', value: detail.deviceSn),
                      AppInfoRow(
                        label: l10n.repairProblemType,
                        value: problemTypeLabel(l10n, detail.problemType),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                l10n.workOrderStatus,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                            AppStatusChip(
                              label: workOrderStatusLabel(l10n, detail.status),
                              tone: workOrderStatusTone(detail.status),
                            ),
                          ],
                        ),
                      ),
                      AppInfoRow(
                        label: l10n.timeLabel,
                        value: formatBangkokDateTimeString(detail.createdAt),
                      ),
                      if (detail.closeReason.isNotEmpty)
                        AppInfoRow(
                          label: l10n.workOrderClosedReason,
                          value: detail.closeReason,
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppSectionCard(
                  title: l10n.workOrderDescription,
                  child: Text(
                    detail.description.isEmpty ? '--' : detail.description,
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
                if (detail.assigneeName.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.lg),
                  AppSectionCard(
                    title: l10n.workOrderAssignee,
                    child: Column(
                      children: [
                        AppInfoRow(
                          label: l10n.workOrderAssignee,
                          value: detail.assigneeName,
                        ),
                        if (detail.assigneePhone.isNotEmpty)
                          AppInfoRow(
                            label: l10n.phone,
                            value: detail.assigneePhone,
                          ),
                      ],
                    ),
                  ),
                ],
                if (detail.attachmentUrls.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.lg),
                  AppSectionCard(
                    title: l10n.repairPhotos,
                    child: Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: detail.attachmentUrls
                          .asMap()
                          .entries
                          .map(
                            (entry) => GestureDetector(
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => AppPhotoGalleryPage(
                                    photos: detail.attachmentUrls,
                                    initialIndex: entry.key,
                                  ),
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  entry.value,
                                  width: 84,
                                  height: 84,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) => const SizedBox(
                                    width: 84,
                                    height: 84,
                                    child: Icon(Icons.broken_image_outlined),
                                  ),
                                ),
                              ),
                            ),
                          )
                          .toList(growable: false),
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                AppSectionCard(
                  title: l10n.workOrderTimeline,
                  child: AppTimeline(items: _timelineItems(l10n, detail)),
                ),
                const SizedBox(height: AppSpacing.xl),
              ],
            ),
          ),
          bottomNavigationBar: (detail != null && detail.status == 'pending')
              ? AppBottomActions(
                  primaryLabel: l10n.repairCancel,
                  onPrimary: state.cancelling ? null : () => _cancel(context),
                  primaryBackgroundColor: AppColors.error,
                  primaryForegroundColor: Colors.white,
                  primaryLoading: state.cancelling,
                )
              : null,
        );
      },
    );
  }

  List<AppTimelineItem> _timelineItems(
    AppLocalizations l10n,
    WorkOrderDetailDto detail,
  ) {
    final items = detail.events
        .map(
          (event) => AppTimelineItem(
            title: workOrderEventLabel(l10n, event.eventType),
            subtitle: event.note.isEmpty ? null : event.note,
            time: formatBangkokDateTimeString(event.createdAt),
          ),
        )
        .toList(growable: true);
    if (items.isEmpty) {
      items.add(
        AppTimelineItem(
          title: l10n.workOrderEventCreated,
          time: formatBangkokDateTimeString(detail.createdAt),
        ),
      );
    }
    final hasReceivedEvent = detail.events.any(
      (event) => event.eventType == 'received',
    );
    if (detail.status == 'pending' && !hasReceivedEvent) {
      items.add(
        AppTimelineItem(title: l10n.workOrderEventReceived, done: false),
      );
    } else if (detail.status == 'processing' &&
        !detail.events.any((event) => event.eventType == 'completed')) {
      items.add(
        AppTimelineItem(title: l10n.workOrderEventCompleted, done: false),
      );
    }
    return items;
  }
}
