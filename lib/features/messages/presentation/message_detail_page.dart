import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/contracts/messages/message_models.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/time/bangkok_time.dart';
import 'package:partner/core/utils/html_text.dart';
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

  String? _actionLabel(AppLocalizations l10n, AppMessageDetailDto detail) {
    if (detail.type == 'announcement' || detail.relatedType.isEmpty) {
      return null;
    }
    return switch (detail.relatedType) {
      'device' => l10n.messageRelatedDevice,
      'work_order' => l10n.messageRelatedWorkOrder,
      'profit_bill' => l10n.messageRelatedBillDetail,
      'withdrawal' => l10n.messageRelatedWithdrawal,
      _ => l10n.goHandle,
    };
  }

  void _handle(BuildContext context, AppMessageDetailDto detail) {
    switch (detail.relatedType) {
      case 'device':
        if (detail.relatedId > 0) {
          context.push('/devices/${detail.relatedId}');
        }
        break;
      case 'work_order':
        if (detail.relatedNo.isNotEmpty) {
          context.push('/repair/${detail.relatedNo}');
        }
        break;
      case 'profit_bill':
        if (detail.relatedNo.isNotEmpty) {
          context.push('/profit/${Uri.encodeComponent(detail.relatedNo)}');
        } else {
          context.push('/profit');
        }
        break;
      case 'withdrawal':
        if (detail.relatedId > 0) {
          context.push('/withdrawals/${detail.relatedId}');
        } else {
          context.push('/withdrawals');
        }
        break;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocBuilder<MessageDetailCubit, MessageDetailState>(
      builder: (context, state) {
        final detail = state.detail;
        Widget? bottomNavigationBar;
        if (detail != null) {
          final actionLabel = _actionLabel(l10n, detail);
          if (actionLabel != null) {
            bottomNavigationBar = AppBottomActions(
              primaryKey: const ValueKey('message-primary-action'),
              primaryLabel: actionLabel,
              onPrimary: () => _handle(context, detail),
            );
          }
        }
        return Scaffold(
          appBar: AppBar(title: Text(l10n.messageDetail)),
          bottomNavigationBar: bottomNavigationBar,
          body: AppAsyncView<AppMessageDetailDto>(
            value: detail,
            loading: state.loading,
            error: state.error,
            onRetry: () => context.read<MessageDetailCubit>().load(messageId),
            loadFailedTitle: l10n.messageNotFound,
            tryAgainLabel: l10n.tryAgain,
            retryLabel: l10n.retry,
            builder: (context, detail) => _MessageDetailBody(detail: detail),
          ),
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
    final content = htmlToPlainText(detail.content);
    final isAnnouncement = detail.type == 'announcement';
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Row(
          children: [
            AppStatusChip(
              label: messageTypeLabel(l10n, detail.type),
              tone: messageTypeTone(detail.type),
            ),
            if (detail.type == 'business' && detail.relatedType.isNotEmpty) ...[
              const SizedBox(width: AppSpacing.xs),
              AppStatusChip(
                label: businessMessageSubtypeLabel(l10n, detail.relatedType),
                tone: AppStatusTone.info,
              ),
            ],
            const SizedBox(width: AppSpacing.sm),
            Text(
              formatBangkokDateTimeString(detail.publishedAt),
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.textTertiary,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          detail.title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          '${l10n.messagePublisher}: '
          '${detail.publisherName.isNotEmpty ? detail.publisherName : l10n.messagePublisherPlatform}',
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
        const SizedBox(height: AppSpacing.lg),
        if (isAnnouncement && !detail.active) ...[
          Text(
            l10n.messageAnnouncementUnavailable,
            style: const TextStyle(fontSize: 12, color: AppColors.error),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        if (content.isNotEmpty)
          AppSectionCard(
            child: Text(
              content,
              style: const TextStyle(
                fontSize: 14,
                height: 1.6,
                color: AppColors.textPrimary,
              ),
            ),
          ),
      ],
    );
  }
}
