import 'package:flutter/material.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';

class AppFilterHeader extends StatelessWidget {
  const AppFilterHeader({
    super.key,
    required this.primary,
    required this.filterLabel,
    this.secondary,
    this.filterCount = 0,
    this.onFilterTap,
    this.activeFilterLabel,
    this.onClearFilter,
  });

  final Widget primary;
  final String filterLabel;
  final Widget? secondary;
  final int filterCount;
  final VoidCallback? onFilterTap;
  final String? activeFilterLabel;
  final VoidCallback? onClearFilter;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: primary),
              if (onFilterTap != null) ...[
                const SizedBox(width: AppSpacing.sm),
                OutlinedButton.icon(
                  key: const ValueKey('app-filter-button'),
                  onPressed: onFilterTap,
                  icon: const Icon(Icons.tune, size: 17),
                  label: Text(
                    filterCount > 0 ? '$filterLabel $filterCount' : filterLabel,
                  ),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, AppSize.control),
                    backgroundColor: AppColors.surfaceMuted,
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.divider),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
          if (activeFilterLabel != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Align(
              alignment: Alignment.centerLeft,
              child: InputChip(
                key: const ValueKey('app-active-filter'),
                label: Text(activeFilterLabel!),
                onDeleted: onClearFilter,
                deleteIcon: const Icon(Icons.close, size: 16),
                visualDensity: VisualDensity.compact,
                backgroundColor: AppColors.primarySoft,
                side: BorderSide.none,
                labelStyle: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
          if (secondary != null) ...[
            const SizedBox(height: AppSpacing.sm),
            secondary!,
          ],
        ],
      ),
    );
  }
}
