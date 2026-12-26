import 'package:flutter/material.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/widgets/app_empty_state.dart';
import 'package:partner/core/widgets/app_paged_list_footer.dart';

typedef PagedItemBuilder<T> = Widget Function(BuildContext context, T item);

/// 通用分页列表：统一加载中 / 失败重试 / 空态 / 下拉刷新 / 触底加载。
///
/// [header] 会跟随列表一起滚动（如统计卡与筛选栏）；不传时只渲染列表区域。
class AppPagedListView<T> extends StatelessWidget {
  const AppPagedListView({
    super.key,
    required this.items,
    required this.total,
    required this.loading,
    required this.loadingMore,
    required this.error,
    required this.onRefresh,
    required this.onLoadMore,
    required this.itemBuilder,
    required this.emptyIcon,
    required this.emptyTitle,
    this.emptyMessage,
    this.emptyActionLabel,
    this.onEmptyAction,
    required this.loadFailedLabel,
    required this.tryAgainLabel,
    required this.retryLabel,
    required this.allLoadedLabel,
    this.header,
    this.padding = const EdgeInsets.fromLTRB(
      AppSpacing.lg,
      AppSpacing.xs,
      AppSpacing.lg,
      AppSpacing.xl,
    ),
    this.separator,
  });

  final List<T> items;
  final int total;
  final bool loading;
  final bool loadingMore;
  final String? error;
  final Future<void> Function() onRefresh;
  final VoidCallback onLoadMore;
  final PagedItemBuilder<T> itemBuilder;
  final IconData emptyIcon;
  final String emptyTitle;
  final String? emptyMessage;
  final String? emptyActionLabel;
  final VoidCallback? onEmptyAction;
  final String loadFailedLabel;
  final String tryAgainLabel;
  final String retryLabel;
  final String allLoadedLabel;
  final Widget? header;
  final EdgeInsetsGeometry padding;
  final Widget? separator;

  bool get hasMore => items.length < total;

  @override
  Widget build(BuildContext context) {
    final emptyState = AppEmptyState(
      icon: emptyIcon,
      title: emptyTitle,
      message: emptyMessage,
      actionLabel: emptyActionLabel,
      onAction: onEmptyAction,
    );
    final errorState = AppEmptyState(
      icon: Icons.cloud_off_outlined,
      title: loadFailedLabel,
      message: tryAgainLabel,
      actionLabel: retryLabel,
      onAction: () => onRefresh(),
    );

    if (header == null && loading && items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    Widget buildList() {
      final children = <Widget>[];
      if (header != null) children.add(header!);
      if (loading && items.isEmpty) {
        children.add(
          const Padding(
            padding: EdgeInsets.all(AppSpacing.xl),
            child: Center(child: CircularProgressIndicator()),
          ),
        );
      } else if (error != null && items.isEmpty) {
        children.add(errorState);
      } else if (items.isEmpty) {
        children.add(
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
            child: emptyState,
          ),
        );
      } else {
        for (var index = 0; index < items.length; index++) {
          if (index > 0) {
            children.add(separator ?? const SizedBox(height: AppSpacing.sm));
          }
          children.add(itemBuilder(context, items[index]));
        }
        children.add(
          AppPagedListFooter(
            hasMore: hasMore,
            loading: loadingMore,
            onLoadMore: onLoadMore,
            allLoadedLabel: allLoadedLabel,
            retryLabel: retryLabel,
            error: error,
          ),
        );
      }
      return ListView(
        padding: padding,
        physics: const AlwaysScrollableScrollPhysics(),
        children: children,
      );
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: header == null && items.isEmpty && !loading && error == null
          ? LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: emptyState,
                ),
              ),
            )
          : buildList(),
    );
  }
}
