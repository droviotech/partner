import 'package:flutter_test/flutter_test.dart';
import 'package:partner/app/router/push_route.dart';

void main() {
  test('推送 payload 映射到合作端深链', () {
    expect(
      routeForPushPayload({
        'type': 'work_order',
        'related_type': 'work_order',
        'related_no': 'WO-20261221-001',
      }),
      '/repair/WO-20261221-001',
    );
    expect(
      routeForPushPayload({
        'type': 'device_alert',
        'related_type': 'device',
        'related_id': '12',
      }),
      '/devices/12',
    );
    expect(
      routeForPushPayload({'type': 'business', 'related_type': 'profit_bill'}),
      '/profit',
    );
    expect(
      routeForPushPayload({'type': 'business', 'related_type': 'withdrawal'}),
      '/withdrawals',
    );
    expect(routeForPushPayload({'type': 'announcement'}), isNull);
  });
}
