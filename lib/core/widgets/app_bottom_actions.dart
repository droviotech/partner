import 'package:flutter/material.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';

class AppBottomActions extends StatelessWidget {
  const AppBottomActions({
    super.key,
    required this.primaryLabel,
    required this.onPrimary,
    this.primaryKey,
    this.primaryIcon,
    this.primaryLoading = false,
    this.secondaryLabel,
    this.onSecondary,
    this.secondaryKey,
    this.secondaryIcon,
    this.secondaryLoading = false,
    this.summary,
    this.contentPadding,
    this.primaryBackgroundColor,
    this.primaryForegroundColor,
    this.secondaryForegroundColor,
  });

  final String primaryLabel;
  final VoidCallback? onPrimary;
  final Key? primaryKey;
  final IconData? primaryIcon;
  final bool primaryLoading;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;
  final Key? secondaryKey;
  final IconData? secondaryIcon;
  final bool secondaryLoading;
  final Widget? summary;
  final EdgeInsetsGeometry? contentPadding;
  final Color? primaryBackgroundColor;
  final Color? primaryForegroundColor;
  final Color? secondaryForegroundColor;

  @override
  Widget build(BuildContext context) {
    final hasSecondary = secondaryLabel != null && onSecondary != null;
    final primary = FilledButton(
      key: primaryKey,
      onPressed: primaryLoading ? null : onPrimary,
      style: primaryBackgroundColor == null && primaryForegroundColor == null
          ? null
          : FilledButton.styleFrom(
              backgroundColor: primaryBackgroundColor,
              foregroundColor: primaryForegroundColor,
            ),
      child: _ButtonContent(
        label: primaryLabel,
        icon: primaryIcon,
        loading: primaryLoading,
      ),
    );
    final secondary = OutlinedButton(
      key: secondaryKey,
      onPressed: secondaryLoading ? null : onSecondary,
      style: secondaryForegroundColor == null
          ? null
          : OutlinedButton.styleFrom(foregroundColor: secondaryForegroundColor),
      child: _ButtonContent(
        label: secondaryLabel ?? '',
        icon: secondaryIcon,
        loading: secondaryLoading,
      ),
    );
    return Material(
      color: AppColors.surface,
      child: SafeArea(
        top: false,
        child: Container(
          padding:
              contentPadding ??
              const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.md,
                AppSpacing.md,
              ),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: AppColors.divider)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (summary != null) ...[
                summary!,
                const SizedBox(height: AppSpacing.sm),
              ],
              Row(
                children: [
                  if (hasSecondary) ...[
                    Expanded(child: secondary),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(child: primary),
                  ] else
                    Expanded(child: primary),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ButtonContent extends StatelessWidget {
  const _ButtonContent({
    required this.label,
    required this.icon,
    required this.loading,
  });

  final String label;
  final IconData? icon;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const SizedBox.square(
        dimension: 18,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }
    if (icon == null) {
      return Text(label, maxLines: 1, overflow: TextOverflow.ellipsis);
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 19),
        const SizedBox(width: AppSpacing.sm),
        Flexible(
          child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}
