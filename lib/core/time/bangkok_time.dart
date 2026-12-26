import 'package:intl/intl.dart';

/// 泰国使用固定 UTC+7，不实行夏令时。
const bangkokUtcOffset = Duration(hours: 7);

final _dateTimeFormat = DateFormat('yyyy-MM-dd HH:mm');
final _timeZoneSuffix = RegExp(r'(?:Z|[+-]\d{2}:\d{2})$', caseSensitive: false);

/// 将时间点转换为泰国当地时间，返回值的年月日时分表示泰国墙上时钟。
DateTime toBangkokTime(DateTime value) {
  return value.toUtc().add(bangkokUtcOffset);
}

/// 解析后端 RFC3339 时间；无时区后缀的值按泰国当地时间解释。
DateTime? parseBangkokInstant(String? value) {
  final trimmed = value?.trim() ?? '';
  if (trimmed.isEmpty) return null;
  final parsed = DateTime.tryParse(trimmed);
  if (parsed == null) return null;
  if (_timeZoneSuffix.hasMatch(trimmed)) {
    return parsed.toUtc();
  }
  return DateTime.utc(
    parsed.year,
    parsed.month,
    parsed.day,
    parsed.hour,
    parsed.minute,
    parsed.second,
    parsed.millisecond,
    parsed.microsecond,
  ).subtract(bangkokUtcOffset);
}

DateTime? parseBangkokDateTime(String? value) {
  return parseBangkokInstant(value);
}

/// 统一格式化为泰国时间。空值默认显示 '-'，非法原始值保留以便排查。
String formatBangkokDateTime(DateTime? value, {String empty = '-'}) {
  if (value == null) return empty;
  return _dateTimeFormat.format(toBangkokTime(value));
}

String formatBangkokDateTimeString(String? value, {String empty = '-'}) {
  final trimmed = value?.trim() ?? '';
  final parsed = parseBangkokInstant(trimmed);
  if (parsed == null) return trimmed.isEmpty ? empty : trimmed;
  return formatBangkokDateTime(parsed);
}
