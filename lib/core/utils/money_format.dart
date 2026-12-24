/// 萨当转泰铢展示：千分位，最多两位小数并去掉末尾的 0。
String formatBaht(int cents, {String symbol = '฿', String empty = '-'}) {
  if (cents == 0) return '${symbol}0';
  final sign = cents < 0 ? '-' : '';
  final abs = cents.abs();
  final whole = abs ~/ 100;
  final fraction = abs % 100;
  final grouped = _groupThousands(whole.toString());
  if (fraction == 0) return '$sign$symbol$grouped';
  final frac = fraction
      .toString()
      .padLeft(2, '0')
      .replaceFirst(RegExp(r'0+$'), '');
  return '$sign$symbol$grouped.$frac';
}

/// 解析用户输入的泰铢金额为萨当；最多两位小数，非法输入返回 null。
int? parseBahtToCents(String input) {
  final text = input.trim().replaceAll(',', '');
  if (text.isEmpty) return null;
  if (!RegExp(r'^\d+(\.\d{1,2})?$').hasMatch(text)) return null;
  final parts = text.split('.');
  final whole = int.tryParse(parts.first);
  if (whole == null) return null;
  final fraction = parts.length > 1 ? int.parse(parts[1].padRight(2, '0')) : 0;
  return whole * 100 + fraction;
}

String _groupThousands(String digits) {
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) {
      buffer.write(',');
    }
    buffer.write(digits[i]);
  }
  return buffer.toString();
}
