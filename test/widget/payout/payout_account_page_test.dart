import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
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

  testWidgets('保存收款账户成功后返回上级页面', (tester) async {
    final repository = FakePayoutRepository();
    repository.bankList = const [PartnerBankDto(code: 'kbank', name: '开泰银行')];
    repository.account = const PayoutAccountDto(
      partnerId: 7,
      registered: true,
      recipientType: 'individual',
      recipientName: '张三',
      bankCode: 'kbank',
      bankName: '开泰银行',
      accountLast4: '2217',
      holderName: '张三',
      email: 'owner@example.com',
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
        ],
        optionalFields: ['email', 'tax_id'],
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

    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => context.push('/payout-account'),
                child: const Text('进入收款账户'),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/payout-account',
          builder: (context, state) => PayoutAccountPage(cubit: cubit),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        locale: const Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hans',
        ),
        supportedLocales: const [
          Locale('th'),
          Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
        ],
        localizationsDelegates: AppLocalizations.localizationsDelegates,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('进入收款账户'));
    await tester.pumpAndSettle();
    expect(find.byType(PayoutAccountPage), findsOneWidget);

    await tester.scrollUntilVisible(
      find.widgetWithText(FilledButton, '保存收款账户'),
      400,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.widgetWithText(FilledButton, '保存收款账户'));
    await tester.pumpAndSettle();

    expect(repository.saveCalls, 1);
    expect(find.byType(PayoutAccountPage), findsNothing);
    expect(find.text('进入收款账户'), findsOneWidget);
    expect(find.text('收款信息已保存'), findsOneWidget);
  });

  testWidgets('收款信息变更记录展示字段的中文名与前后值', (tester) async {
    final repository = FakePayoutRepository();
    repository.bankList = const [
      PartnerBankDto(code: 'kbank', name: '开泰银行'),
      PartnerBankDto(code: 'scb', name: '汇商银行'),
    ];
    repository.account = const PayoutAccountDto(
      partnerId: 7,
      registered: true,
      recipientType: 'individual',
      recipientName: '张三',
      bankCode: 'kbank',
      bankName: '开泰银行',
      accountLast4: '2217',
      holderName: '张三',
      email: 'owner@example.com',
      hasTaxId: true,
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
        ],
        optionalFields: ['email', 'tax_id'],
        conditionalFields: [],
      ),
      changeLog: [
        PayoutChangeLogDto(
          id: 1,
          time: '2026-12-18T09:00:00+07:00',
          source: 'partner',
          operatorType: 'partner',
          operatorName: '张三',
          before: {
            'recipient_type': 'individual',
            'recipient_name': '张三',
            'bank_code': 'kbank',
            'bank_name': '开泰银行',
            'account_last4': '2217',
            'holder_name': '张三',
            'has_tax_id': false,
            'tax_id_last4': '****0001',
          },
          after: {
            'recipient_type': 'corporation',
            'recipient_name': '张三',
            'bank_code': 'scb',
            'bank_name': '汇商银行',
            'account_last4': '8899',
            'holder_name': '张三',
            'has_tax_id': true,
            'tax_id_last4': '****0009',
          },
        ),
        // 历史遗留的无字段差异记录仍原样展示
        PayoutChangeLogDto(
          id: 2,
          time: '2026-12-17T09:00:00+07:00',
          source: 'partner',
          operatorType: 'partner',
          operatorName: '',
          before: {
            'recipient_type': 'individual',
            'recipient_name': '张三',
            'bank_code': 'scb',
            'bank_name': '汇商银行',
            'account_last4': '8899',
            'holder_name': '张三',
            'has_tax_id': true,
          },
          after: {
            'recipient_type': 'individual',
            'recipient_name': '张三',
            'bank_code': 'scb',
            'bank_name': '汇商银行',
            'account_last4': '8899',
            'holder_name': '张三',
            'has_tax_id': true,
          },
        ),
      ],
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
      find.text('变更记录'),
      400,
      scrollable: find.byType(Scrollable).first,
    );

    expect(find.text('变更记录'), findsOneWidget);
    expect(find.text('2026-12-18 09:00 · 张三 · 合作端'), findsOneWidget);
    expect(find.text('收款方类型: 个人 → 企业'), findsOneWidget);
    expect(find.text('收款银行: 开泰银行 → 汇商银行'), findsOneWidget);
    expect(find.text('银行账号: ****2217 → ****8899'), findsOneWidget);
    expect(find.text('已登记税号: 否 → 是'), findsOneWidget);
    expect(find.text('税号: ****0001 → ****0009'), findsOneWidget);
    expect(find.textContaining('recipient_type'), findsNothing);
    expect(find.textContaining('tax_id_changed'), findsNothing);
    expect(find.text('无字段变化'), findsOneWidget);
    expect(find.text('2026-12-17 09:00 · 合作端'), findsOneWidget);
  });

  testWidgets('泰文界面按银行编码展示泰文银行名，包含历史变更记录', (tester) async {
    final repository = FakePayoutRepository();
    repository.bankList = const [
      PartnerBankDto(code: 'kbank', name: 'ธนาคารกสิกรไทย'),
      PartnerBankDto(code: 'scb', name: 'ธนาคารไทยพาณิชย์'),
    ];
    repository.account = const PayoutAccountDto(
      partnerId: 7,
      registered: true,
      recipientType: 'individual',
      recipientName: '张三',
      bankCode: 'kbank',
      bankName: 'ธนาคารกสิกรไทย',
      accountLast4: '2217',
      holderName: '张三',
      email: 'owner@example.com',
      hasTaxId: true,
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
        ],
        optionalFields: ['email', 'tax_id'],
        conditionalFields: [],
      ),
      changeLog: [
        PayoutChangeLogDto(
          id: 1,
          time: '2026-12-18T09:00:00+07:00',
          source: 'partner',
          operatorType: 'partner',
          operatorName: '张三',
          before: {
            'recipient_type': 'individual',
            'recipient_name': '张三',
            'bank_code': 'kbank',
            'bank_name': '开泰银行',
            'account_last4': '2217',
            'holder_name': '张三',
            'has_tax_id': false,
          },
          after: {
            'recipient_type': 'corporation',
            'recipient_name': '张三',
            'bank_code': 'scb',
            'bank_name': '汇商银行',
            'account_last4': '8899',
            'holder_name': '张三',
            'has_tax_id': true,
          },
        ),
      ],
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
        locale: const Locale('th'),
        supportedLocales: const [
          Locale('th'),
          Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
        ],
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: PayoutAccountPage(cubit: cubit),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('ธนาคารกสิกรไทย · ••••2217'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('ประวัติการเปลี่ยนแปลง'),
      400,
      scrollable: find.byType(Scrollable).first,
    );

    expect(find.text('ประวัติการเปลี่ยนแปลง'), findsOneWidget);
    expect(find.text('2026-12-18 09:00 · 张三 · แอปพาร์ทเนอร์'), findsOneWidget);
    expect(
      find.text('ธนาคาร: ธนาคารกสิกรไทย → ธนาคารไทยพาณิชย์'),
      findsOneWidget,
    );
    expect(find.textContaining('开泰银行'), findsNothing);
    expect(find.textContaining('汇商银行'), findsNothing);
  });
}
