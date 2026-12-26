import 'package:flutter/material.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';

class AppTimelineItem {
  const AppTimelineItem({
    required this.title,
    this.subtitle,
    this.time,
    this.done = true,
  });

  final String title;
  final String? subtitle;
  final String? time;
  final bool done;
}

/// 纵向时间线：圆点、连线、标题、说明与时间，已完成节点为绿色，未完成节点为灰色。
class AppTimeline extends StatelessWidget {
  const AppTimeline({super.key, required this.items});

  final List<AppTimelineItem> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var index = 0; index < items.length; index++)
          _AppTimelineRow(
            item: items[index],
            isLast: index == items.length - 1,
          ),
      ],
    );
  }
}

class _AppTimelineRow extends StatelessWidget {
  const _AppTimelineRow({required this.item, required this.isLast});

  final AppTimelineItem item;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final dotColor = item.done ? AppColors.success : AppColors.divider;
    final lineColor = item.done
        ? AppColors.success.withValues(alpha: 0.35)
        : AppColors.divider;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 10,
            child: Column(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  margin: const EdgeInsets.only(top: 4),
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
                if (!isLast)
                  Expanded(child: Container(width: 2, color: lineColor)),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: item.done ? FontWeight.w600 : FontWeight.w500,
                      color: item.done
                          ? AppColors.textPrimary
                          : AppColors.textTertiary,
                    ),
                  ),
                  if (item.subtitle != null && item.subtitle!.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      item.subtitle!,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                        height: 1.35,
                      ),
                    ),
                  ],
                  if (item.time != null && item.time!.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      item.time!,
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
