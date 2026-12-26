import 'package:flutter_test/flutter_test.dart';
import 'package:partner/core/time/bangkok_time.dart';

void main() {
  test('统一格式化为泰国时间', () {
    expect(
      formatBangkokDateTime(DateTime.utc(2026, 11, 23, 8, 16)),
      '2026-11-23 15:16',
    );
  });

  test('RFC3339 时间统一转换为泰国时间', () {
    expect(
      formatBangkokDateTimeString('2026-11-23T08:16:00Z'),
      '2026-11-23 15:16',
    );
    expect(
      formatBangkokDateTimeString('2026-11-23T10:30:00+07:00'),
      '2026-11-23 10:30',
    );
    expect(
      formatBangkokDateTimeString('2026-11-23T10:30:00+08:00'),
      '2026-11-23 09:30',
    );
    expect(
      formatBangkokDateTimeString('2026-11-23 10:30:00'),
      '2026-11-23 10:30',
    );
  });

  test('无效或空时间使用统一占位符', () {
    expect(formatBangkokDateTimeString(null), '-');
    expect(formatBangkokDateTimeString(''), '-');
    expect(formatBangkokDateTimeString('not-a-time'), 'not-a-time');
    expect(formatBangkokDateTime(null), '-');
  });
}
