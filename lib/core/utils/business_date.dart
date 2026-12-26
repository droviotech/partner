import 'package:partner/core/time/bangkok_time.dart';

enum DateRangePreset { all, today, thisWeek, thisMonth, custom }

class BusinessDateRange {
  const BusinessDateRange({this.start, this.end});

  final String? start;
  final String? end;
}

String formatBusinessDate(DateTime bangkokTime) {
  final month = bangkokTime.month.toString().padLeft(2, '0');
  final day = bangkokTime.day.toString().padLeft(2, '0');
  return '${bangkokTime.year}-$month-$day';
}

BusinessDateRange resolveBusinessDateRange(
  DateRangePreset preset, {
  DateTime? now,
  String? customStart,
  String? customEnd,
}) {
  final bangkokNow = toBangkokTime((now ?? DateTime.now()).toUtc());
  final today = DateTime(bangkokNow.year, bangkokNow.month, bangkokNow.day);
  switch (preset) {
    case DateRangePreset.all:
      return const BusinessDateRange();
    case DateRangePreset.today:
      final value = formatBusinessDate(today);
      return BusinessDateRange(start: value, end: value);
    case DateRangePreset.thisWeek:
      final monday = today.subtract(Duration(days: today.weekday - 1));
      return BusinessDateRange(
        start: formatBusinessDate(monday),
        end: formatBusinessDate(today),
      );
    case DateRangePreset.thisMonth:
      return BusinessDateRange(
        start: formatBusinessDate(DateTime(today.year, today.month, 1)),
        end: formatBusinessDate(today),
      );
    case DateRangePreset.custom:
      return BusinessDateRange(start: customStart, end: customEnd);
  }
}
