/// 毫升转升展示：最多保留两位小数并去掉末尾的 0。
String formatVolumeMl(int ml, {bool compact = false}) {
  final sign = ml < 0 ? '-' : '';
  final abs = ml.abs();
  final whole = abs ~/ 1000;
  final remainder = abs % 1000;
  final unit = compact ? 'L' : ' L';
  if (remainder == 0) return '$sign$whole$unit';
  final fraction = remainder
      .toString()
      .padLeft(3, '0')
      .replaceFirst(RegExp(r'0+$'), '');
  return '$sign$whole.$fraction$unit';
}
