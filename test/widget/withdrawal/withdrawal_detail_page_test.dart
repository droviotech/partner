import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/common/finance_status.dart';
import 'package:partner/contracts/withdrawal/withdrawal_models.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/withdrawal/application/withdrawal_detail_cubit.dart';
import 'package:partner/features/withdrawal/presentation/withdrawal_detail_page.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

import '../../support/fake_repositories.dart';

class _DetailWithdrawalRepository extends FakeWithdrawalRepository {
  _DetailWithdrawalRepository({this.status = 'paid', this.events});

  final String status;
  final List<WithdrawalEventDto>? events;

  @override
  Future<WithdrawalDetailDto> withdrawalDetail(int id) async =>
      WithdrawalDetailDto(
        id: id,
        no: 'WD-20261221-001',
        partnerId: 7,
        partnerCode: 'OWN-001',
        partnerName: '测试机主',
        partnerType: 'owner',
        appliedAmountCents: 40000,
        approvedAmountCents: 35000,
        payAmountCents: 35000,
        status: status,
        appliedAt: '2026-12-21T02:00:00Z',
        approvedAt: '2026-12-21T02:05:00Z',
        paidAt: status == 'paid' ? '2026-12-21T02:10:00Z' : '',
        failedAt: status == 'pay_failed' ? '2026-12-21T02:10:00Z' : '',
        adjustReason: '',
        rejectReason: '',
        minWithdrawCents: 10000,
        providerTransferNo: 'tr_123',
        payoutSnapshot: const {
          'bank_code': 'kbank',
          'account_last4': '1234',
          'holder_name': '测试机主',
        },
        payoutReadiness: const PayoutReadinessDto(ready: true, blockers: []),
        approvalCapCents: 40000,
        bills: const [],
        attempts: const [],
        events:
            events ??
            const [
              WithdrawalEventDto(
                eventType: 'created',
                operatorType: 'partner',
                operatorName: '测试机主',
                note: '',
                createdAt: '2026-12-21T02:00:00Z',
              ),
              WithdrawalEventDto(
                eventType: 'approved',
                operatorType: 'staff',
                operatorName: '管理员',
                note: '',
                createdAt: '2026-12-21T02:05:00Z',
              ),
              WithdrawalEventDto(
                eventType: 'paid',
                operatorType: 'system',
                operatorName: '',
                note: '打款完成',
                createdAt: '2026-12-21T02:10:00Z',
              ),
            ],
      );
}

MaterialApp _app(
  Widget home, {
  Locale locale = const Locale.fromSubtags(
    languageCode: 'zh',
    scriptCode: 'Hans',
  ),
}) => MaterialApp(
  locale: locale,
  supportedLocales: const [
    Locale('th'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  ],
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: home,
);

void main() {
  testWidgets('提现详情按卡片展示并使用 AppTimeline 展示进度', (tester) async {
    final cubit = WithdrawalDetailCubit(
      repository: _DetailWithdrawalRepository(),
    );
    await cubit.load(1);
    addTearDown(cubit.close);

    await tester.pumpWidget(
      _app(WithdrawalDetailPage(withdrawalId: 1, cubit: cubit)),
    );
    await tester.pumpAndSettle();

    expect(find.byType(AppSectionCard), findsNWidgets(3));
    expect(find.byType(AppTimeline), findsOneWidget);
    expect(find.text('提现信息'), findsOneWidget);
    expect(find.text('WD-20261221-001'), findsOneWidget);
    expect(find.text('已打款'), findsNWidgets(2));
    expect(find.text('tr_123'), findsOneWidget);
    expect(find.textContaining('打款完成'), findsOneWidget);
    expect(find.textContaining('管理员'), findsOneWidget);
  });

  testWidgets('提现详情仅打款中/打款成功/打款失败展示打款金额', (tester) async {
    for (final status in ['paying', 'paid', 'pay_failed']) {
      final cubit = WithdrawalDetailCubit(
        repository: _DetailWithdrawalRepository(status: status),
      );
      await cubit.load(1);
      addTearDown(cubit.close);

      await tester.pumpWidget(
        _app(WithdrawalDetailPage(withdrawalId: 1, cubit: cubit)),
      );
      await tester.pumpAndSettle();

      expect(find.text('打款金额'), findsOneWidget, reason: status);
    }

    for (final status in ['pending_approval', 'rejected']) {
      final cubit = WithdrawalDetailCubit(
        repository: _DetailWithdrawalRepository(status: status),
      );
      await cubit.load(1);
      addTearDown(cubit.close);

      await tester.pumpWidget(
        _app(WithdrawalDetailPage(withdrawalId: 1, cubit: cubit)),
      );
      await tester.pumpAndSettle();

      expect(find.text('打款金额'), findsNothing, reason: status);
    }
  });

  testWidgets('打款失败码按当前语言展示，不直接显示错误码', (tester) async {
    final cubit = WithdrawalDetailCubit(
      repository: _DetailWithdrawalRepository(
        status: 'pay_failed',
        events: const [
          WithdrawalEventDto(
            eventType: 'pay_failed',
            operatorType: 'system',
            operatorName: '',
            note: 'insufficient_balance',
            createdAt: '2026-12-21T02:10:00Z',
          ),
        ],
      ),
    );
    await cubit.load(1);
    addTearDown(cubit.close);

    await tester.pumpWidget(
      _app(WithdrawalDetailPage(withdrawalId: 1, cubit: cubit)),
    );
    await tester.pumpAndSettle();

    expect(find.text('余额不足'), findsOneWidget);
    expect(find.textContaining('insufficient_balance'), findsNothing);
  });

  testWidgets('打款失败码按泰文展示', (tester) async {
    final cubit = WithdrawalDetailCubit(
      repository: _DetailWithdrawalRepository(
        status: 'pay_failed',
        events: const [
          WithdrawalEventDto(
            eventType: 'pay_failed',
            operatorType: 'system',
            operatorName: '',
            note: 'insufficient_balance',
            createdAt: '2026-12-21T02:10:00Z',
          ),
        ],
      ),
    );
    await cubit.load(1);
    addTearDown(cubit.close);

    await tester.pumpWidget(
      _app(
        WithdrawalDetailPage(withdrawalId: 1, cubit: cubit),
        locale: const Locale('th'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('ยอดเงินไม่เพียงพอ'), findsOneWidget);
    expect(find.textContaining('insufficient_balance'), findsNothing);
  });
}
