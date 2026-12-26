import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/ic_card/ic_card_models.dart';
import 'package:partner/features/ic_card/application/recharge_history_cubit.dart';
import 'package:partner/features/ic_card/presentation/ic_card_recharges_page.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

import '../../support/fake_repositories.dart';

class _RechargesRepository extends FakeICCardRepository {
  @override
  Future<RechargeOrderPageDto> listRechargeOrders({
    String? status,
    int page = 1,
    int pageSize = 20,
  }) async => const RechargeOrderPageDto(
    items: [
      RechargeOrderDto(
        orderNo: 'RC202612210001',
        cardNo: '123456789',
        amountCents: 10000,
        paidCents: 10000,
        refundCents: 0,
        paymentMethod: 'line_pay',
        status: 'paid',
        abnormal: false,
        abnormalReason: '',
        refundStatus: 'none',
        initiatorType: 'partner',
        payUrl: '',
        qrCode: '',
        expiresAt: '',
        createdAt: '2026-12-21T02:00:00Z',
        paidAt: '2026-12-21T02:01:00Z',
      ),
    ],
    total: 1,
    paidTotalCents: 30000,
  );
}

Widget _app(Widget home) => MaterialApp(
  locale: const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  supportedLocales: const [
    Locale('th'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  ],
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: home,
);

void main() {
  testWidgets('充值记录页统一间距并移除复制操作', (tester) async {
    final cubit = RechargeHistoryCubit(repository: _RechargesRepository());
    await cubit.load();
    addTearDown(cubit.close);

    await tester.pumpWidget(_app(ICCardRechargesPage(cubit: cubit)));
    await tester.pumpAndSettle();

    expect(find.text('累计充值金额'), findsOneWidget);
    expect(find.text('฿300'), findsOneWidget);
    expect(find.text('123456789'), findsOneWidget);
    expect(find.text('฿100'), findsOneWidget);
    expect(find.text('LINE Pay · 2026-12-21 09:00'), findsNothing);
    expect(find.text('LINE Pay'), findsOneWidget);
    expect(find.text('RC202612210001'), findsOneWidget);
    expect(find.text('2026-12-21 09:00'), findsOneWidget);
    expect(find.text('已支付'), findsOneWidget);
    expect(find.byIcon(Icons.copy), findsNothing);

    final orderTopLeft = tester.getTopLeft(find.text('RC202612210001'));
    final channelTopLeft = tester.getTopLeft(find.text('LINE Pay'));
    final timeTopLeft = tester.getTopLeft(find.text('2026-12-21 09:00'));
    expect(orderTopLeft.dx, lessThan(channelTopLeft.dx));
    expect(orderTopLeft.dy, lessThan(timeTopLeft.dy));

    final listView = tester.widget<ListView>(find.byType(ListView));
    expect(listView.padding, const EdgeInsets.fromLTRB(16, 16, 16, 20));
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Padding &&
            widget.padding == const EdgeInsets.only(bottom: 12),
      ),
      findsOneWidget,
    );
  });
}
