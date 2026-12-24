import 'package:flutter/material.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';

enum AppStatusTone { neutral, info, success, warning, danger, purple }

class AppStatusChip extends StatelessWidget {
  const AppStatusChip({
    super.key,
    required this.label,
    this.tone = AppStatusTone.neutral,
    this.showDot = false,
    this.maxWidth,
  });

  final String label;
  final AppStatusTone tone;
  final bool showDot;
  final double? maxWidth;

  @override
  Widget build(BuildContext context) {
    final (foreground, background) = switch (tone) {
      AppStatusTone.info => (AppColors.info, AppColors.infoSoft),
      AppStatusTone.success => (AppColors.success, AppColors.successSoft),
      AppStatusTone.warning => (AppColors.warning, AppColors.warningSoft),
      AppStatusTone.danger => (AppColors.error, AppColors.errorSoft),
      AppStatusTone.purple => (AppColors.purple, AppColors.purpleSoft),
      AppStatusTone.neutral => (
        AppColors.textSecondary,
        AppColors.surfaceMuted,
      ),
    };
    final labelText = Text(
      label,
      maxLines: maxWidth == null ? null : 1,
      overflow: maxWidth == null ? null : TextOverflow.ellipsis,
      style: TextStyle(
        color: foreground,
        fontSize: 11,
        fontWeight: FontWeight.w600,
      ),
    );
    final chip = Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showDot) ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: foreground,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
          ],
          if (maxWidth == null) labelText else Flexible(child: labelText),
        ],
      ),
    );
    final width = maxWidth;
    return width == null
        ? chip
        : ConstrainedBox(
            constraints: BoxConstraints(maxWidth: width),
            child: chip,
          );
  }
}
