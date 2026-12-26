import 'package:flutter/material.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/widgets/app_segmented_tabs.dart';

class AppScrollableTabs<T> extends StatelessWidget {
  const AppScrollableTabs({
    super.key,
    required this.selected,
    required this.items,
    required this.onChanged,
  });

  final T selected;
  final List<AppSegmentItem<T>> items;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSize.control,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.divider),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final textScaler = MediaQuery.textScalerOf(context);
          final textDirection = Directionality.of(context);
          final locale = Localizations.maybeLocaleOf(context);
          final naturalWidths = [
            for (final item in items)
              _naturalWidth(
                context,
                item,
                textScaler: textScaler,
                textDirection: textDirection,
                locale: locale,
              ),
          ];
          final separatorWidth =
              AppSpacing.xs * (items.length - 1).clamp(0, items.length);
          final totalWidth =
              naturalWidths.fold<double>(0, (sum, width) => sum + width) +
              separatorWidth;
          final fillsWidth = totalWidth <= constraints.maxWidth;

          if (fillsWidth) {
            return Row(
              children: [
                for (var index = 0; index < items.length; index++) ...[
                  if (index > 0) const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    flex: naturalWidths[index].round().clamp(1, 10000),
                    child: _ScrollableTabItem<T>(
                      item: items[index],
                      selected: items[index].value == selected,
                      expanded: true,
                      onTap: () => onChanged(items[index].value),
                    ),
                  ),
                ],
              ],
            );
          }

          return ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.xs),
            itemBuilder: (context, index) {
              final item = items[index];
              return _ScrollableTabItem<T>(
                item: item,
                selected: item.value == selected,
                onTap: () => onChanged(item.value),
              );
            },
          );
        },
      ),
    );
  }

  double _naturalWidth(
    BuildContext context,
    AppSegmentItem<T> item, {
    required TextScaler textScaler,
    required TextDirection textDirection,
    required Locale? locale,
  }) {
    final label = formatSegmentLabel(item.label, item.count);
    final labelWidth = _measureText(
      label,
      const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
      textScaler: textScaler,
      textDirection: textDirection,
      locale: locale,
    );
    return AppSpacing.md * 2 + labelWidth;
  }

  double _measureText(
    String text,
    TextStyle style, {
    required TextScaler textScaler,
    required TextDirection textDirection,
    required Locale? locale,
  }) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textScaler: textScaler,
      textDirection: textDirection,
      locale: locale,
      maxLines: 1,
    )..layout();
    return painter.width;
  }
}

class _ScrollableTabItem<T> extends StatelessWidget {
  const _ScrollableTabItem({
    required this.item,
    required this.selected,
    required this.onTap,
    this.expanded = false,
  });

  final AppSegmentItem<T> item;
  final bool selected;
  final VoidCallback onTap;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final text = formatSegmentLabel(item.label, item.count);
    final label = Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      style: TextStyle(
        color: selected ? AppColors.primary : AppColors.textSecondary,
        fontSize: 13,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
      ),
    );
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [if (expanded) Flexible(child: label) else label],
    );
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        key: ValueKey('app-scrollable-tab-${item.value}'),
        color: selected ? AppColors.surface : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: expanded ? AppSpacing.xs : AppSpacing.md,
              vertical: 6,
            ),
            child: expanded ? Center(child: content) : content,
          ),
        ),
      ),
    );
  }
}
