import 'dart:math';

/// 生成一次业务动作使用的幂等键：128 位随机数的 32 位小写十六进制表示。
String generateIdempotencyKey() {
  final random = Random.secure();
  final buffer = StringBuffer();
  for (var i = 0; i < 16; i++) {
    buffer.write(random.nextInt(256).toRadixString(16).padLeft(2, '0'));
  }
  return buffer.toString();
}
