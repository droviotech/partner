import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/ic_card/presentation/ic_card_payment_result_page.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

MaterialApp _app(Widget home) => MaterialApp(
  locale: const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  supportedLocales: const [
    Locale('th'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  ],
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: home,
);

void main() {
  testWidgets('支付结果与充值信息在同一张卡片中展示', (tester) async {
    await tester.pumpWidget(
      _app(
        const ICCardPaymentResultPage(
          cardNo: '123456789',
          amountCents: 10000,
          orderNo: 'RC20261222004',
          paymentMethod: 'line_pay',
          paidAt: '2026-12-22T00:01:00Z',
          paid: true,
        ),
      ),
    );

    expect(find.byType(AppSectionCard), findsOneWidget);
    expect(find.text('充值'), findsNothing);
    expect(find.text('支付成功'), findsOneWidget);

    expect(find.text('支付渠道'), findsOneWidget);
    expect(find.text('LINE Pay'), findsOneWidget);
    expect(find.text('支付时间'), findsOneWidget);
    expect(find.text('2026-12-22 07:01'), findsOneWidget);

    final cardTop = tester.getTopLeft(find.byType(AppSectionCard)).dy;
    final iconTop = tester
        .getTopLeft(find.byIcon(Icons.check_circle_outline))
        .dy;
    expect(iconTop - cardTop, greaterThanOrEqualTo(24));
  });
}
