import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/contracts/messages/message_models.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/time/bangkok_time.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/auth/application/auth_cubit.dart';
import 'package:partner/features/common/presentation/partner_labels.dart';
import 'package:partner/features/messages/application/messages_cubit.dart';
import 'package:partner/features/messages/application/messages_state.dart';
import 'package:partner/features/messages/application/unread_count_cubit.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class MessagesPage extends StatefulWidget {
  const MessagesPage({
    super.key,
    this.initialType,
    this.typeRequestId = 0,
    this.cubit,
  });

  final String? initialType;
  final int typeRequestId;
  final MessagesCubit? cubit;

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  MessagesCubit? _ownedCubit;

  MessagesCubit get _cubit =>
      widget.cubit ??
      (_ownedCubit ??= getIt<MessagesCubit>()
        ..init(initialType: widget.initialType));

  @override
  void didUpdateWidget(covariant MessagesPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialType != widget.initialType ||
        oldWidget.typeRequestId != widget.typeRequestId) {
      final next = (widget.initialType ?? '').isEmpty
          ? null
          : widget.initialType;
      _cubit.setType(next);
    }
  }

  @override
  void dispose() {
    _ownedCubit?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(value: _cubit, child: const _MessagesView());
  }
}

class _MessagesView extends StatelessWidget {
  const _MessagesView();

  void _syncUnreadBadge() {
    if (getIt.isRegistered<UnreadCountCubit>()) {
      getIt<UnreadCountCubit>().refresh();
    }
  }

  Future<void> _markAllRead(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.markAllReadConfirmTitle),
        content: Text(l10n.markAllReadConfirmMessage),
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
    final count = await context.read<MessagesCubit>().markAllRead();
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.markAllReadDone('$count'))));
  }

  Future<void> _openDetail(BuildContext context, int id) async {
    await context.push('/messages/$id');
    if (context.mounted) {
      await context.read<MessagesCubit>().load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // 工单通知只发给发起报修的机主，代理商不展示「工单通知」Tab
    final isOwner = context.watch<AuthCubit>().state.profile?.isOwner ?? false;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.messages),
        actions: [
          BlocBuilder<MessagesCubit, MessagesState>(
            buildWhen: (prev, next) => prev.unreadTotal != next.unreadTotal,
            builder: (context, state) => TextButton(
              onPressed: state.unreadTotal > 0
                  ? () => _markAllRead(context)
                  : null,
              child: Text(l10n.markAllRead),
            ),
          ),
        ],
      ),
      body: BlocBuilder<MessagesCubit, MessagesState>(
        builder: (context, state) {
          // 未读数仅大于 0 时展示，0 不显示
          int? unreadCount(int count) {
            return count > 0 ? count : null;
          }

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.sm,
                  AppSpacing.lg,
                  AppSpacing.sm,
                ),
                child: AppScrollableTabs<String>(
                  selected: state.type ?? '',
                  items: [
                    AppSegmentItem(
                      value: '',
                      label: l10n.msgTypeAll,
                      count: unreadCount(state.unreadTotal),
                    ),
                    AppSegmentItem(
                      value: 'device_alert',
                      label: l10n.msgTypeDeviceAlert,
                      count: unreadCount(
                        state.unreadCounts['device_alert'] ?? 0,
                      ),
                    ),
                    if (isOwner)
                      AppSegmentItem(
                        value: 'work_order',
                        label: l10n.msgTypeWorkOrder,
                        count: unreadCount(
                          state.unreadCounts['work_order'] ?? 0,
                        ),
                      ),
                    AppSegmentItem(
                      value: 'announcement',
                      label: l10n.msgTypeAnnouncement,
                      count: unreadCount(
                        state.unreadCounts['announcement'] ?? 0,
                      ),
                    ),
                    AppSegmentItem(
                      value: 'business',
                      label: l10n.msgTypeBusiness,
                      count: unreadCount(state.unreadCounts['business'] ?? 0),
                    ),
                  ],
                  onChanged: (value) => context.read<MessagesCubit>().setType(
                    value.isEmpty ? null : value,
                  ),
                ),
              ),
              Expanded(
                child: BlocListener<MessagesCubit, MessagesState>(
                  listenWhen: (prev, next) =>
                      prev.unreadTotal != next.unreadTotal || !next.loading,
                  listener: (_, _) => _syncUnreadBadge(),
                  child: AppPagedListView<AppMessageDto>(
                    items: state.items,
                    total: state.total,
                    loading: state.loading,
                    loadingMore: state.loadingMore,
                    error: state.error,
                    onRefresh: () => context.read<MessagesCubit>().refresh(),
                    onLoadMore: () => context.read<MessagesCubit>().loadMore(),
                    itemBuilder: (context, item) => _MessageCard(
                      item: item,
                      onTap: () => _openDetail(context, item.id),
                    ),
                    emptyIcon: Icons.notifications_none_outlined,
                    emptyTitle: l10n.noMessages,
                    loadFailedLabel: l10n.loadFailed,
                    tryAgainLabel: l10n.tryAgain,
                    retryLabel: l10n.retry,
                    allLoadedLabel: l10n.noMore,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _MessageCard extends StatelessWidget {
  const _MessageCard({required this.item, required this.onTap});

  final AppMessageDto item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (!item.read) ...[
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.error,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                  ],
                  Expanded(
                    child: Text(
                      item.title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: item.read
                            ? FontWeight.w500
                            : FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  AppStatusChip(
                    label: messageTypeLabel(l10n, item.type),
                    tone: messageTypeTone(item.type),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                item.summary,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                formatBangkokDateTimeString(item.publishedAt),
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
