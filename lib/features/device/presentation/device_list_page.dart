import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/contracts/device/device_models.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/utils/volume_format.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/common/presentation/partner_labels.dart';
import 'package:partner/features/device/application/device_list_cubit.dart';
import 'package:partner/features/device/application/device_list_state.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class DeviceListPage extends StatefulWidget {
  const DeviceListPage({
    super.key,
    this.cubit,
    this.initialStatusFilter,
    this.statusRequestId = 0,
  });

  final DeviceListCubit? cubit;
  final String? initialStatusFilter;
  final int statusRequestId;

  @override
  State<DeviceListPage> createState() => _DeviceListPageState();
}

class _DeviceListPageState extends State<DeviceListPage> {
  DeviceListCubit? _ownedCubit;

  DeviceListCubit get _cubit => widget.cubit ?? _ownedCubit!;

  @override
  void initState() {
    super.initState();
    if (widget.cubit == null) {
      final cubit = getIt<DeviceListCubit>();
      _ownedCubit = cubit;
      final initial = widget.initialStatusFilter ?? DeviceListStatusFilter.all;
      if (initial.isEmpty) {
        cubit.load();
      } else {
        cubit.applyFilter(statusFilter: initial);
      }
    }
  }

  @override
  void didUpdateWidget(covariant DeviceListPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.statusRequestId != widget.statusRequestId ||
        oldWidget.initialStatusFilter != widget.initialStatusFilter) {
      _cubit.applyFilter(
        statusFilter: widget.initialStatusFilter ?? DeviceListStatusFilter.all,
      );
    }
  }

  @override
  void dispose() {
    _ownedCubit?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(value: _cubit, child: const _DeviceListView());
  }
}

class _DeviceListView extends StatefulWidget {
  const _DeviceListView();

  @override
  State<_DeviceListView> createState() => _DeviceListViewState();
}

class _DeviceListViewState extends State<_DeviceListView> {
  final _searchController = TextEditingController();

  Future<void> _scanDeviceCode() async {
    final cubit = context.read<DeviceListCubit>();
    final code = await context.push<String>('/scan');
    if (!mounted) return;
    final value = code?.trim();
    if (value == null || value.isEmpty) return;
    _searchController
      ..text = value
      ..selection = TextSelection.collapsed(offset: value.length);
    setState(() {});
    await cubit.applyFilter(keyword: value);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.devices)),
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
              controller: _searchController,
              textInputAction: TextInputAction.search,
              onChanged: (_) => setState(() {}),
              onSubmitted: (value) => context
                  .read<DeviceListCubit>()
                  .applyFilter(keyword: value.trim()),
              decoration: InputDecoration(
                hintText: l10n.deviceSearchHint,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (_searchController.text.isNotEmpty)
                      IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                          context.read<DeviceListCubit>().applyFilter(
                            keyword: '',
                          );
                        },
                      ),
                    IconButton(
                      tooltip: l10n.scan,
                      icon: const Icon(Icons.qr_code_scanner),
                      onPressed: _scanDeviceCode,
                    ),
                  ],
                ),
                suffixIconConstraints: const BoxConstraints(minHeight: 48),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              0,
              AppSpacing.lg,
              AppSpacing.sm,
            ),
            child: BlocBuilder<DeviceListCubit, DeviceListState>(
              builder: (context, state) => AppSegmentedTabs<String>(
                selected: state.statusFilter,
                items: [
                  AppSegmentItem(
                    value: DeviceListStatusFilter.all,
                    label: l10n.all,
                  ),
                  AppSegmentItem(
                    value: DeviceListStatusFilter.online,
                    label: l10n.networkOnline,
                  ),
                  AppSegmentItem(
                    value: DeviceListStatusFilter.offline,
                    label: l10n.networkOffline,
                  ),
                  AppSegmentItem(
                    value: DeviceListStatusFilter.abnormal,
                    label: l10n.deviceFilterAbnormal,
                  ),
                ],
                onChanged: (value) => context
                    .read<DeviceListCubit>()
                    .applyFilter(statusFilter: value),
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<DeviceListCubit, DeviceListState>(
              builder: (context, state) => AppPagedListView<PartnerDeviceDto>(
                items: state.items,
                total: state.total,
                loading: state.loading,
                loadingMore: state.loadingMore,
                error: state.error,
                onRefresh: () => context.read<DeviceListCubit>().refresh(),
                onLoadMore: () => context.read<DeviceListCubit>().loadMore(),
                itemBuilder: (context, device) => _DeviceCard(device: device),
                emptyIcon: Icons.devices_other_outlined,
                emptyTitle: l10n.noDevices,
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

class _DeviceCard extends StatelessWidget {
  const _DeviceCard({required this.device});

  final PartnerDeviceDto device;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: () => context.push('/devices/${device.id}'),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      device.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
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
                ],
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                '${device.sn} · ${device.model}',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
              if (device.address.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  device.address,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: _VolumeValue(
                      label: l10n.todayVolume,
                      value: formatVolumeMl(device.todayVolumeMl),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: _VolumeValue(
                      label: l10n.tenureVolume,
                      value: formatVolumeMl(device.tenureVolumeMl),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VolumeValue extends StatelessWidget {
  const _VolumeValue({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
