import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/contracts/messages/message_models.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/time/bangkok_time.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/common/presentation/partner_labels.dart';
import 'package:partner/features/messages/application/message_detail_cubit.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class MessageDetailPage extends StatelessWidget {
  const MessageDetailPage({super.key, required this.messageId, this.cubit});

  final int messageId;
  final MessageDetailCubit? cubit;

  @override
  Widget build(BuildContext context) {
    final provided = cubit;
    if (provided != null) {
      return BlocProvider.value(
        value: provided,
        child: _MessageDetailView(messageId: messageId),
      );
    }
    return BlocProvider(
      create: (_) => getIt<MessageDetailCubit>()..load(messageId),
      child: _MessageDetailView(messageId: messageId),
    );
  }
}

class _MessageDetailView extends StatelessWidget {
  const _MessageDetailView({required this.messageId});

  final int messageId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocBuilder<MessageDetailCubit, MessageDetailState>(
      builder: (context, state) {
        final detail = state.detail;
        final target = detail == null ? null : _messageTarget(l10n, detail);
        final notFound = state.notFound;
        return Scaffold(
          appBar: AppBar(
            leading: BackButton(
              onPressed: () {
                if (!notFound && context.canPop()) {
                  context.pop();
                } else {
                  context.go('/messages');
                }
              },
            ),
            title: Text(l10n.messageDetail),
          ),
          bottomNavigationBar: target == null
              ? null
              : AppBottomActions(
                  primaryKey: const ValueKey('message-primary-action'),
                  primaryLabel: target.actionLabel,
                  onPrimary: () => context.push(target.route),
                ),
          body: state.loading
              ? const Center(child: CircularProgressIndicator())
              : notFound
              ? AppEmptyState(
                  icon: Icons.notifications_none,
                  title: l10n.messageNotFound,
                  actionLabel: l10n.backToMessageCenter,
                  onAction: () => context.go('/messages'),
                )
              : detail == null
              ? AppEmptyState(
                  icon: Icons.cloud_off_outlined,
                  title: l10n.messageDetailLoadFailed,
                  actionLabel: l10n.retry,
                  onAction: () =>
                      context.read<MessageDetailCubit>().load(messageId),
                )
              : _MessageDetailBody(detail: detail),
        );
      },
    );
  }
}

class _MessageDetailBody extends StatelessWidget {
  const _MessageDetailBody({required this.detail});

  final AppMessageDetailDto detail;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final publisherName = detail.publisherName.isNotEmpty
        ? detail.publisherName
        : l10n.messagePublisherPlatform;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        AppSectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: [
                  AppStatusChip(
                    label: messageTypeLabel(l10n, detail.type),
                    tone: messageTypeTone(detail.type),
                  ),
                  if (detail.type == 'business' &&
                      detail.relatedType.isNotEmpty)
                    AppStatusChip(
                      label: businessMessageSubtypeLabel(
                        l10n,
                        detail.relatedType,
                      ),
                      tone: AppStatusTone.info,
                    ),
                  if (detail.result.isNotEmpty)
                    AppStatusChip(
                      label: detail.result == 'approved'
                          ? l10n.messageResultApproved
                          : l10n.messageResultRejected,
                      tone: detail.result == 'approved'
                          ? AppStatusTone.success
                          : AppStatusTone.danger,
                    ),
                  if (!detail.active)
                    AppStatusChip(
                      label: l10n.historyAnnouncement,
                      tone: AppStatusTone.neutral,
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                detail.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  const Icon(
                    Icons.schedule,
                    size: 15,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    formatBangkokDateTimeString(detail.publishedAt),
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                children: [
                  Text(
                    l10n.messagePublisher,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Text(
                    publisherName,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        AppSectionCard(
          child: HtmlWidget(
            detail.content,
            textStyle: const TextStyle(
              fontSize: 14,
              height: 1.65,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}

class _MessageTarget {
  const _MessageTarget({required this.route, required this.actionLabel});

  final String route;
  final String actionLabel;
}

_MessageTarget? _messageTarget(
  AppLocalizations l10n,
  AppMessageDetailDto detail,
) {
  if (detail.type == 'announcement' || detail.relatedType.isEmpty) {
    return null;
  }
  switch (detail.relatedType) {
    case 'device':
      if (detail.relatedId <= 0) return null;
      return _MessageTarget(
        route: '/devices/${detail.relatedId}',
        actionLabel: l10n.messageRelatedDevice,
      );
    case 'work_order':
      if (detail.relatedNo.isEmpty) return null;
      return _MessageTarget(
        route: '/repair/${Uri.encodeComponent(detail.relatedNo)}',
        actionLabel: l10n.messageRelatedWorkOrder,
      );
    case 'profit_bill':
      final no = detail.relatedNo.trim();
      return _MessageTarget(
        route: no.isEmpty ? '/profit' : '/profit/${Uri.encodeComponent(no)}',
        actionLabel: l10n.messageRelatedBillDetail,
      );
    case 'withdrawal':
      return _MessageTarget(
        route: detail.relatedId > 0
            ? '/withdrawals/${detail.relatedId}'
            : '/withdrawals',
        actionLabel: l10n.messageRelatedWithdrawal,
      );
    default:
      return null;
  }
}
