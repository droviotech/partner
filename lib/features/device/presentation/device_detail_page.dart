import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/contracts/device/device_models.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/time/bangkok_time.dart';
import 'package:partner/core/utils/money_format.dart';
import 'package:partner/core/utils/volume_format.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/auth/application/auth_cubit.dart';
import 'package:partner/features/common/presentation/partner_labels.dart';
import 'package:partner/features/device/application/device_detail_cubit.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class DeviceDetailPage extends StatelessWidget {
  const DeviceDetailPage({super.key, required this.deviceId, this.cubit});

  final int deviceId;
  final DeviceDetailCubit? cubit;

  @override
  Widget build(BuildContext context) {
    final provided = cubit;
    if (provided != null) {
      return BlocProvider.value(
        value: provided,
        child: _DeviceDetailView(deviceId: deviceId),
      );
    }
    return BlocProvider(
      create: (_) => getIt<DeviceDetailCubit>()..load(deviceId),
      child: _DeviceDetailView(deviceId: deviceId),
    );
  }
}

class _DeviceDetailView extends StatelessWidget {
  const _DeviceDetailView({required this.deviceId});

  final int deviceId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocBuilder<DeviceDetailCubit, DeviceDetailState>(
      builder: (context, state) {
        final detail = state.detail;
        final isOwner =
            context.watch<AuthCubit>().state.profile?.isOwner ?? false;
        return Scaffold(
          appBar: AppBar(title: Text(l10n.deviceDetail)),
          body: AppAsyncView<PartnerDeviceDetailDto>(
            value: detail,
            loading: state.loading,
            error: state.error,
            onRetry: () => context.read<DeviceDetailCubit>().load(deviceId),
            loadFailedTitle: l10n.loadFailed,
            tryAgainLabel: l10n.tryAgain,
            retryLabel: l10n.retry,
            builder: (context, detail) => _buildContent(context, detail),
          ),
          bottomNavigationBar: (detail != null && isOwner)
              ? AppBottomActions(
                  primaryLabel: l10n.startRepair,
                  primaryIcon: Icons.build_outlined,
                  onPrimary: () => _createRepair(context, detail),
                )
              : null,
        );
      },
    );
  }

  Widget _buildContent(BuildContext context, PartnerDeviceDetailDto detail) {
    final l10n = AppLocalizations.of(context);
    final device = detail.device;
    final active = detail.workOrders
        .where((wo) => wo.status == 'pending' || wo.status == 'processing')
        .toList(growable: false);
    final history = detail.workOrders
        .where((wo) => wo.status != 'pending' && wo.status != 'processing')
        .toList(growable: false);
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        AppSectionCard(
          title: l10n.deviceInfo,
          child: Column(
            children: [
              AppInfoRow(label: l10n.deviceName, value: device.name),
              AppInfoRow(label: 'SN', value: device.sn),
              AppInfoRow(label: l10n.deviceModel, value: device.model),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.deviceStatus,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    AppStatusChip(
                      label: networkStatusLabel(l10n, device.networkStatus),
                      tone: networkStatusTone(device.networkStatus),
                      showDot: true,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    AppStatusChip(
                      label: runStatusLabel(l10n, device.runStatus),
                      tone: runStatusTone(device.runStatus),
                    ),
                  ],
                ),
              ),
              AppInfoRow(
                label: l10n.deviceOwnership,
                value: ownershipLabel(l10n, device.ownership),
              ),
              if (device.address.isNotEmpty)
                AppInfoRow(label: l10n.deviceLocation, value: device.address),
              AppInfoRow(
                label: l10n.todayVolume,
                value: formatVolumeMl(device.todayVolumeMl),
              ),
              AppInfoRow(
                label: l10n.tenureVolume,
                value: formatVolumeMl(device.tenureVolumeMl),
              ),
              AppInfoRow(
                label: l10n.deviceWaterLevel,
                value: waterLevelLabel(l10n, detail.waterLevel),
              ),
              AppInfoRow(
                label: l10n.deviceTds,
                value: detail.tdsPure == null ? '—' : '${detail.tdsPure} ppm',
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppSectionCard(
          title: l10n.deviceActiveWorkOrders,
          child: active.isEmpty
              ? Text(
                  l10n.noWorkOrders,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                )
              : Column(
                  children: active
                      .map((wo) => _WorkOrderRow(workOrder: wo))
                      .toList(growable: false),
                ),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppSectionCard(
          title: l10n.deviceRecentOrders,
          child: detail.recentOrders.isEmpty
              ? Text(
                  l10n.noOrders,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                )
              : Column(
                  children: detail.recentOrders
                      .map(
                        (order) => _RecentOrderRow(
                          order: order,
                          onTap: () =>
                              context.push('/orders?device=${device.sn}'),
                        ),
                      )
                      .toList(growable: false),
                ),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppSectionCard(
          title: l10n.deviceHistoryWorkOrders,
          child: history.isEmpty
              ? Text(
                  l10n.noWorkOrders,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                )
              : Column(
                  children: history
                      .map((wo) => _WorkOrderRow(workOrder: wo))
                      .toList(growable: false),
                ),
        ),
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }

  Future<void> _createRepair(
    BuildContext context,
    PartnerDeviceDetailDto detail,
  ) async {
    final device = detail.device;
    final created = await context.push<bool>(
      Uri(
        path: '/repair/create',
        queryParameters: {
          'device_id': '${device.id}',
          'device_sn': device.sn,
          'device_name': device.name,
        },
      ).toString(),
    );
    if (!context.mounted || created != true) return;
    await context.read<DeviceDetailCubit>().load(device.id);
  }
}

class _WorkOrderRow extends StatelessWidget {
  const _WorkOrderRow({required this.workOrder});

  final PartnerWorkOrderBriefDto workOrder;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return InkWell(
      onTap: () => context.push('/repair/${workOrder.no}'),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    workOrder.no,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    problemTypeLabel(l10n, workOrder.problemType),
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            AppStatusChip(
              label: workOrderStatusLabel(l10n, workOrder.status),
              tone: workOrderStatusTone(workOrder.status),
            ),
            const SizedBox(width: AppSpacing.xs),
            const Icon(
              Icons.chevron_right,
              size: 18,
              color: AppColors.textTertiary,
            ),
          ],
        ),
      ),
    );
  }
}

class _RecentOrderRow extends StatelessWidget {
  const _RecentOrderRow({required this.order, required this.onTap});

  final PartnerWaterOrderBriefDto order;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${waterTypeLabel(l10n, order.waterType)} · ${formatVolumeMl(order.actualVolumeMl)}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    formatBangkokDateTimeString(order.completedAt),
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              formatBaht(order.profitAmountCents),
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
