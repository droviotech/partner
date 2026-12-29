import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/native/media_gateway.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/work_order/application/work_order_form_cubit.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class WorkOrderCreatePage extends StatelessWidget {
  const WorkOrderCreatePage({
    super.key,
    this.initialDeviceId,
    this.initialDeviceName = '',
    this.initialDeviceSn = '',
    this.cubit,
    this.mediaGateway,
  });

  final int? initialDeviceId;
  final String initialDeviceName;
  final String initialDeviceSn;
  final WorkOrderFormCubit? cubit;
  final MediaGateway? mediaGateway;

  @override
  Widget build(BuildContext context) {
    final provided = cubit;
    final gateway = mediaGateway ?? getIt<MediaGateway>();
    if (provided != null) {
      return BlocProvider.value(
        value: provided,
        child: _WorkOrderCreateView(
          mediaGateway: gateway,
          deviceName: initialDeviceName,
          deviceSn: initialDeviceSn,
        ),
      );
    }
    return BlocProvider(
      create: (_) =>
          getIt<WorkOrderFormCubit>()..init(deviceId: initialDeviceId),
      child: _WorkOrderCreateView(
        mediaGateway: gateway,
        deviceName: initialDeviceName,
        deviceSn: initialDeviceSn,
      ),
    );
  }
}

class _WorkOrderCreateView extends StatefulWidget {
  const _WorkOrderCreateView({
    required this.mediaGateway,
    required this.deviceName,
    required this.deviceSn,
  });

  final MediaGateway mediaGateway;
  final String deviceName;
  final String deviceSn;

  @override
  State<_WorkOrderCreateView> createState() => _WorkOrderCreateViewState();
}

class _WorkOrderCreateViewState extends State<_WorkOrderCreateView> {
  final _descriptionController = TextEditingController();

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  void _previewPhoto(BuildContext context, int index) {
    final photos = context.read<WorkOrderFormCubit>().state.photos;
    if (photos.isEmpty) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AppPhotoGalleryPage(
          photos: photos.map((photo) => photo.path).toList(growable: false),
          initialIndex: index,
          isLocalFile: true,
        ),
      ),
    );
  }

  Future<void> _addPhoto() async {
    final path = await widget.mediaGateway.pickPhoto(
      source: MediaSource.camera,
    );
    if (path == null || !mounted) return;
    await context.read<WorkOrderFormCubit>().addPhoto(path);
  }

  String _deviceSummary(String empty) {
    final name = widget.deviceName.trim();
    final sn = widget.deviceSn.trim();
    if (name.isNotEmpty && sn.isNotEmpty) return '$name（$sn）';
    if (name.isNotEmpty) return name;
    if (sn.isNotEmpty) return sn;
    return empty;
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<WorkOrderFormCubit>();
    final state = cubit.state;
    String? message;
    if (state.selectedDeviceId == null) {
      message = l10n.repairDeviceMissing;
    } else if (state.description.trim().isEmpty) {
      message = l10n.repairDescriptionRequired;
    } else if (state.uploading || state.hasPhotoError) {
      message = l10n.tryAgain;
    }
    if (message != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
      return;
    }
    final typeLabel = _problemTypeLabel(l10n, state.problemType);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.repairConfirmTitle),
        content: Text(
          l10n.repairConfirmMessage(
            _deviceSummary('—'),
            typeLabel,
            state.description.trim(),
          ),
        ),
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
    if (confirmed != true || !mounted) return;
    final created = await cubit.submit();
    if (!mounted) return;
    if (created != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.repairSubmitted)));
      if (created.no.isNotEmpty) {
        context.pushReplacement('/repair/${created.no}');
      } else if (context.canPop()) {
        context.pop(true);
      } else {
        context.go('/repair');
      }
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.unknownError)));
    }
  }

  String _problemTypeLabel(AppLocalizations l10n, String type) {
    switch (type) {
      case 'device_fault':
        return l10n.repairProblemDeviceFault;
      case 'filter_expired':
        return l10n.repairProblemFilterExpired;
      case 'no_external_water':
        return l10n.repairProblemNoExternalWater;
      default:
        return l10n.repairProblemOther;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocBuilder<WorkOrderFormCubit, WorkOrderFormState>(
      builder: (context, state) {
        final hasDevice = state.selectedDeviceId != null;
        final canSubmit =
            hasDevice &&
            state.description.trim().isNotEmpty &&
            !state.submitting &&
            !state.uploading;
        return Scaffold(
          appBar: AppBar(title: Text(l10n.createRepair)),
          body: ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              AppSectionCard(
                title: l10n.deviceInfo,
                child: Column(
                  children: [
                    AppInfoRow(
                      label: l10n.deviceName,
                      value: widget.deviceName.trim().isEmpty
                          ? '—'
                          : widget.deviceName.trim(),
                    ),
                    AppInfoRow(
                      label: 'SN',
                      value: widget.deviceSn.trim().isEmpty
                          ? '—'
                          : widget.deviceSn.trim(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppFormField(
                label: l10n.repairProblemType,
                required: true,
                child: AppFilterChips<String>(
                  selected: state.problemType,
                  items: [
                    AppFilterItem(
                      value: 'device_fault',
                      label: l10n.repairProblemDeviceFault,
                    ),
                    AppFilterItem(
                      value: 'filter_expired',
                      label: l10n.repairProblemFilterExpired,
                    ),
                    AppFilterItem(
                      value: 'no_external_water',
                      label: l10n.repairProblemNoExternalWater,
                    ),
                    AppFilterItem(
                      value: 'other',
                      label: l10n.repairProblemOther,
                    ),
                  ],
                  onChanged: (value) =>
                      context.read<WorkOrderFormCubit>().setProblemType(value),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppFormField(
                label: l10n.repairDescription,
                required: true,
                child: TextField(
                  controller: _descriptionController,
                  minLines: 4,
                  maxLines: 6,
                  onChanged: (value) =>
                      context.read<WorkOrderFormCubit>().setDescription(value),
                  decoration: InputDecoration(
                    hintText: l10n.repairDescriptionHint,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppFormField(
                label: l10n.repairPhotos,
                helperText:
                    '${l10n.repairPhotosHint} · ${l10n.repairPhotoCount('${state.photos.length}')}',
                child: Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (var i = 0; i < state.photos.length; i++)
                      _PhotoTile(
                        photo: state.photos[i],
                        onTap: () => _previewPhoto(context, i),
                        onRemove: () =>
                            context.read<WorkOrderFormCubit>().removePhoto(i),
                        onRetry: () =>
                            context.read<WorkOrderFormCubit>().retryPhoto(i),
                      ),
                    if (state.photos.length < 5)
                      Tooltip(
                        message: l10n.repairAddPhoto,
                        child: InkWell(
                          onTap: _addPhoto,
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            width: 84,
                            height: 84,
                            decoration: BoxDecoration(
                              color: AppColors.surfaceMuted,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: AppColors.divider),
                            ),
                            child: const Icon(Icons.add_a_photo_outlined),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
          bottomNavigationBar: AppBottomActions(
            primaryLabel: l10n.repairSubmit,
            primaryLoading: state.submitting || state.uploading,
            onPrimary: canSubmit ? _submit : null,
          ),
        );
      },
    );
  }
}

class _PhotoTile extends StatelessWidget {
  const _PhotoTile({
    required this.photo,
    required this.onTap,
    required this.onRemove,
    required this.onRetry,
  });

  final WorkOrderPhoto photo;
  final VoidCallback onTap;
  final VoidCallback onRemove;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 84,
      height: 84,
      child: Stack(
        children: [
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.file(
                File(photo.path),
                width: 84,
                height: 84,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  width: 84,
                  height: 84,
                  color: AppColors.surfaceMuted,
                  child: const Icon(Icons.image_outlined),
                ),
              ),
            ),
          ),
          if (photo.uploading)
            const Positioned.fill(
              child: ColoredBox(
                color: Color(0x66000000),
                child: Center(
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          if (photo.error != null)
            Positioned.fill(
              child: InkWell(
                onTap: onRetry,
                child: const ColoredBox(
                  color: Color(0x66000000),
                  child: Icon(Icons.refresh, color: Colors.white),
                ),
              ),
            ),
          Positioned(
            top: 2,
            right: 2,
            child: InkWell(
              onTap: onRemove,
              child: const CircleAvatar(
                radius: 10,
                backgroundColor: Colors.black54,
                child: Icon(Icons.close, size: 12, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
