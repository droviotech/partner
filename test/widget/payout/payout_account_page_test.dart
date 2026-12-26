import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/payout/payout_models.dart';
import 'package:partner/features/payout/application/payout_account_cubit.dart';
import 'package:partner/features/payout/presentation/payout_account_page.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

import '../../support/fake_repositories.dart';

void main() {
  testWidgets('收款账户必填信息未完成时保存按钮禁用', (tester) async {
    final cubit = PayoutAccountCubit(
      payoutRepository: FakePayoutRepository(),
      profitRepository: FakeProfitRepository(),
    );
    await cubit.load();
    addTearDown(cubit.close);

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hans',
        ),
        supportedLocales: const [
          Locale('th'),
          Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
        ],
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: PayoutAccountPage(cubit: cubit),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.widgetWithText(FilledButton, '保存收款账户'),
      400,
      scrollable: find.byType(Scrollable).first,
    );

    final button = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, '保存收款账户'),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('后端把邮箱设为必填时保存按钮禁用', (tester) async {
    final repository = FakePayoutRepository();
    repository.account = const PayoutAccountDto(
      partnerId: 7,
      registered: true,
      recipientType: 'individual',
      recipientName: '张三',
      bankCode: 'kbank',
      bankName: '开泰银行',
      accountLast4: '2217',
      holderName: '张三',
      email: '',
      hasTaxId: false,
      verifyStatus: 'verified',
      providerActive: true,
      providerFailureCode: '',
      providerSyncedAt: '',
      providerRequirements: RecipientRequirementsDto(
        provider: 'omise',
        requiredFields: [
          'recipient_type',
          'recipient_name',
          'bank_code',
          'account_no',
          'holder_name',
          'email',
        ],
        optionalFields: ['tax_id'],
        conditionalFields: [],
      ),
      changeLog: [],
      updatedAt: '',
      updatedByName: '',
      providerExtra: null,
    );
    final cubit = PayoutAccountCubit(
      payoutRepository: repository,
      profitRepository: FakeProfitRepository(),
    );
    await cubit.load();
    addTearDown(cubit.close);

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hans',
        ),
        supportedLocales: const [
          Locale('th'),
          Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
        ],
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: PayoutAccountPage(cubit: cubit),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.widgetWithText(FilledButton, '保存收款账户'),
      400,
      scrollable: find.byType(Scrollable).first,
    );

    final button = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, '保存收款账户'),
    );
    expect(button.onPressed, isNull);
  });
}
