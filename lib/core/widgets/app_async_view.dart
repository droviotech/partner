import 'package:flutter/material.dart';
import 'package:partner/core/widgets/app_empty_state.dart';

typedef AsyncValueBuilder<T> = Widget Function(BuildContext context, T value);

/// 通用异步详情/内容容器：统一处理有数据、首屏加载中、首屏失败重试与空数据。
class AppAsyncView<T> extends StatelessWidget {
  const AppAsyncView({
    super.key,
    required this.value,
    required this.loading,
    required this.error,
    required this.onRetry,
    required this.builder,
    required this.loadFailedTitle,
    required this.tryAgainLabel,
    required this.retryLabel,
    this.empty = const SizedBox.shrink(),
    this.loadingWidget,
  });

  final T? value;
  final bool loading;
  final Object? error;
  final VoidCallback onRetry;
  final AsyncValueBuilder<T> builder;
  final String loadFailedTitle;
  final String tryAgainLabel;
  final String retryLabel;
  final Widget empty;
  final Widget? loadingWidget;

  @override
  Widget build(BuildContext context) {
    final data = value;
    if (data != null) return builder(context, data);
    if (loading) {
      return loadingWidget ?? const Center(child: CircularProgressIndicator());
    }
    if (error != null) {
      return AppEmptyState(
        icon: Icons.cloud_off_outlined,
        title: loadFailedTitle,
        message: tryAgainLabel,
        actionLabel: retryLabel,
        onAction: onRetry,
      );
    }
    return empty;
  }
}
