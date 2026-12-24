import 'package:flutter_test/flutter_test.dart';
import 'package:partner/core/api/idempotency_key.dart';

void main() {
  test('幂等键为 32 位小写十六进制且每次不同', () {
    final first = generateIdempotencyKey();
    final second = generateIdempotencyKey();
    expect(first, matches(RegExp(r'^[0-9a-f]{32}$')));
    expect(second, matches(RegExp(r'^[0-9a-f]{32}$')));
    expect(first, isNot(second));
  });
}
