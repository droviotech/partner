import 'package:flutter_test/flutter_test.dart';
import 'package:partner/core/utils/business_date.dart';
import 'package:partner/core/utils/money_format.dart';
import 'package:partner/core/utils/volume_format.dart';

void main() {
  test('萨当格式化与解析', () {
    expect(formatBaht(0), '฿0');
    expect(formatBaht(123456), '฿1,234.56');
    expect(formatBaht(120000), '฿1,200');
    expect(formatBaht(-500), '-฿5');
    expect(parseBahtToCents('100'), 10000);
    expect(parseBahtToCents('12.5'), 1250);
    expect(parseBahtToCents('0.01'), 1);
    expect(parseBahtToCents('abc'), isNull);
    expect(parseBahtToCents('1.234'), isNull);
  });

  test('毫升转升展示', () {
    expect(formatVolumeMl(0), '0 L');
    expect(formatVolumeMl(1250), '1.25 L');
    expect(formatVolumeMl(12000), '12 L');
    expect(formatVolumeMl(12000, compact: true), '12L');
    expect(formatVolumeMl(1250, compact: true), '1.25L');
  });

  test('泰国业务日范围', () {
    final now = DateTime.utc(2026, 12, 21, 3); // 曼谷 10:00
    final today = resolveBusinessDateRange(DateRangePreset.today, now: now);
    expect(today.start, '2026-12-21');
    expect(today.end, '2026-12-21');
    final month = resolveBusinessDateRange(DateRangePreset.thisMonth, now: now);
    expect(month.start, '2026-12-01');
    expect(month.end, '2026-12-21');
  });
}
