import 'package:flutter/material.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/time/bangkok_time.dart';
import 'package:partner/core/utils/business_date.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class DateRangeFilterSelection {
  const DateRangeFilterSelection(
    this.preset, {
    this.customStart,
    this.customEnd,
  });

  final DateRangePreset preset;
  final DateTime? customStart;
  final DateTime? customEnd;
}

/// 紧凑时间筛选入口：按钮展示当前周期，底部弹窗选择预设周期，自定义时打开日期范围选择。
class DateRangeFilterButton extends StatelessWidget {
  const DateRangeFilterButton({
    super.key,
    required this.preset,
    required this.startDate,
    required this.endDate,
    required this.onChanged,
  });

  final DateRangePreset preset;
  final String? startDate;
  final String? endDate;
  final Future<void> Function(DateRangeFilterSelection selection) onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final active = preset != DateRangePreset.all;
    final foreground = active ? AppColors.primary : AppColors.textSecondary;
    return InkWell(
      onTap: () => _open(context),
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        decoration: BoxDecoration(
          color: active ? AppColors.primarySoft : AppColors.surface,
          border: Border.all(
            color: active ? AppColors.primary : AppColors.divider,
          ),
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.calendar_today_outlined, size: 16, color: foreground),
            const SizedBox(width: AppSpacing.xs),
            Flexible(
              child: Text(
                _label(l10n),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                  color: foreground,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.xxs),
            Icon(Icons.keyboard_arrow_down, size: 18, color: foreground),
          ],
        ),
      ),
    );
  }

  Future<void> _open(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final result = await showAppFilterSheet<DateRangePreset>(
      context: context,
      title: l10n.orderDateFilter,
      selected: preset,
      emptyLabel: l10n.noMatchingOptions,
      options: [
        AppFilterOption(
          value: DateRangePreset.all,
          label: l10n.orderDateAll,
          icon: Icons.event_busy_outlined,
        ),
        AppFilterOption(
          value: DateRangePreset.today,
          label: l10n.orderDateToday,
          icon: Icons.today_outlined,
        ),
        AppFilterOption(
          value: DateRangePreset.thisWeek,
          label: l10n.orderDateWeek,
          icon: Icons.view_week_outlined,
        ),
        AppFilterOption(
          value: DateRangePreset.thisMonth,
          label: l10n.orderDateMonth,
          icon: Icons.calendar_month_outlined,
        ),
        AppFilterOption(
          value: DateRangePreset.custom,
          label: l10n.orderDateCustom,
          icon: Icons.date_range_outlined,
        ),
      ],
    );
    if (result == null || !context.mounted) return;
    if (result.value != DateRangePreset.custom) {
      await onChanged(DateRangeFilterSelection(result.value));
      return;
    }

    final now = toBangkokTime(DateTime.now().toUtc());
    final initialStart =
        _parseDate(startDate) ?? DateTime(now.year, now.month, 1);
    final initialEnd =
        _parseDate(endDate) ?? DateTime(now.year, now.month, now.day);
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 2),
      lastDate: DateTime(now.year + 1),
      initialDateRange: DateTimeRange(
        start: initialStart.isAfter(initialEnd) ? initialEnd : initialStart,
        end: initialEnd.isBefore(initialStart) ? initialStart : initialEnd,
      ),
    );
    if (picked == null || !context.mounted) return;
    await onChanged(
      DateRangeFilterSelection(
        DateRangePreset.custom,
        customStart: picked.start,
        customEnd: picked.end,
      ),
    );
  }

  String _label(AppLocalizations l10n) {
    switch (preset) {
      case DateRangePreset.today:
        return l10n.orderDateToday;
      case DateRangePreset.thisWeek:
        return l10n.orderDateWeek;
      case DateRangePreset.thisMonth:
        return l10n.orderDateMonth;
      case DateRangePreset.custom:
        if (startDate != null &&
            startDate!.isNotEmpty &&
            endDate != null &&
            endDate!.isNotEmpty) {
          return '${_shortDate(startDate!)} - ${_shortDate(endDate!)}';
        }
        return l10n.orderDateCustom;
      case DateRangePreset.all:
        return l10n.orderDateAll;
    }
  }

  DateTime? _parseDate(String? value) {
    if (value == null || value.isEmpty) return null;
    return DateTime.tryParse(value);
  }

  String _shortDate(String date) {
    final parts = date.split('-');
    if (parts.length == 3) return '${parts[1]}/${parts[2]}';
    return date;
  }
}
