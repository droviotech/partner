import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/common/finance_status.dart';
import 'package:partner/contracts/withdrawal/withdrawal_models.dart';
import 'package:partner/contracts/profit/profit_models.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/api/pagination.dart';
import 'package:partner/core/utils/business_date.dart';
import 'package:partner/features/profit/application/profit_cubit.dart';
import 'package:partner/features/profit/presentation/profit_page.dart';
import 'package:partner/features/withdrawal/application/withdrawal_apply_cubit.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

import '../../support/fake_repositories.dart';

MaterialApp _app(Widget home) => MaterialApp(
  locale: const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  supportedLocales: const [
    Locale('th'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  ],
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: home,
);

class _DeferredListProfitRepository extends FakeProfitRepository {
  final List<Completer<PageResult<CommissionBillDto>>> calls = [];
  final List<String?> billNos = [];

  @override
  Future<PageResult<CommissionBillDto>> listBills({
    String? billNo,
    String? startDate,
    String? endDate,
    int page = 1,
    int pageSize = 20,
  }) {
    billNos.add(billNo);
    final completer = Completer<PageResult<CommissionBillDto>>();
    calls.add(completer);
    return completer.future;
  }
}

const _sampleBill = CommissionBillDto(
  billNo: 'B-20261220-OWN001',
  partnerId: 7,
  partnerCode: 'OWN-001',
  partnerName: '测试机主',
  partnerType: 'owner',
  businessDate: '2026-12-20',
  deviceCount: 1,
  orderCount: 3,
  pureVolumeMl: 3000,
  mineralVolumeMl: 2000,
  amountCents: 2500,
  createdAt: '2026-12-21T00:00:00Z',
);

class _RejectedWithdrawalRepository extends FakeWithdrawalRepository {
  _RejectedWithdrawalRepository(this.exception);

  final ApiException exception;

  @override
  Future<WithdrawalDetailDto> createWithdrawal({
    required String idempotencyKey,
  }) async {
    createCalls += 1;
    throw exception;
  }
}

void main() {
  testWidgets('分润订单时间筛选使用紧凑入口与底部弹窗', (tester) async {
    final profitCubit = ProfitCubit(repository: FakeProfitRepository());
    await profitCubit.load();
    final applyCubit = WithdrawalApplyCubit(
      repository: FakeWithdrawalRepository(),
    );
    addTearDown(profitCubit.close);
    addTearDown(applyCubit.close);

    await tester.pumpWidget(
      _app(ProfitPage(cubit: profitCubit, applyCubit: applyCubit)),
    );
    await tester.pumpAndSettle();

    expect(find.text('全部时间'), findsOneWidget);
    expect(find.text('今天'), findsNothing);
    expect(find.text('自定义'), findsNothing);
    expect(find.textContaining('最低提现金额'), findsNothing);
    expect(find.text('订单数 3 · 纯 3L / 矿 2L'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('B-20261220-OWN001')).dy,
      lessThan(tester.getTopLeft(find.text('2026-12-20')).dy),
    );

    await tester.tap(find.text('全部时间'));
    await tester.pumpAndSettle();
    expect(find.text('今天'), findsOneWidget);
    expect(find.text('本周'), findsOneWidget);
    expect(find.text('本月'), findsOneWidget);

    await tester.tap(find.text('本周'));
    await tester.pumpAndSettle();
    expect(profitCubit.state.preset, DateRangePreset.thisWeek);
    expect(profitCubit.state.startDate, isNotEmpty);
    expect(find.text('本周'), findsOneWidget);
  });

  testWidgets('收款账户未就绪时收款账户入口水平居中', (tester) async {
    final repository = FakeProfitRepository()
      ..summary = const FinanceSummaryDto(
        unsettledCents: 50000,
        settlingCents: 0,
        appliableCents: 50000,
        settledCents: 0,
        minWithdrawCents: 10000,
        withdrawalEligibility: EligibilityDto(
          eligible: false,
          blockers: ['payout_not_ready'],
        ),
        payoutReadiness: PayoutReadinessDto(
          ready: false,
          blockers: ['payout_inactive'],
        ),
      );
    final profitCubit = ProfitCubit(repository: repository);
    await profitCubit.load();
    final applyCubit = WithdrawalApplyCubit(
      repository: FakeWithdrawalRepository(),
    );
    addTearDown(profitCubit.close);
    addTearDown(applyCubit.close);

    await tester.pumpWidget(
      _app(ProfitPage(cubit: profitCubit, applyCubit: applyCubit)),
    );
    await tester.pumpAndSettle();

    expect(find.text('收款账户未就绪，请前往收款账户查看原因'), findsOneWidget);
    final link = find.text('收款账户');
    expect(link, findsOneWidget);
    final pageCenterX = tester.getSize(find.byType(ProfitPage)).width / 2;
    expect(tester.getCenter(link).dx, closeTo(pageCenterX, 1));
  });

  testWidgets('申请提现禁用时只展示一条居中的禁用原因', (tester) async {
    final repository = FakeProfitRepository()
      ..summary = const FinanceSummaryDto(
        unsettledCents: 50000,
        settlingCents: 10000,
        appliableCents: 40000,
        settledCents: 20000,
        minWithdrawCents: 10000,
        withdrawalEligibility: EligibilityDto(
          eligible: false,
          blockers: ['active_withdrawal', 'below_min_withdraw'],
        ),
        payoutReadiness: PayoutReadinessDto(ready: true, blockers: []),
      );
    final profitCubit = ProfitCubit(repository: repository);
    await profitCubit.load();
    final applyCubit = WithdrawalApplyCubit(
      repository: FakeWithdrawalRepository(),
    );
    addTearDown(profitCubit.close);
    addTearDown(applyCubit.close);

    await tester.pumpWidget(
      _app(ProfitPage(cubit: profitCubit, applyCubit: applyCubit)),
    );
    await tester.pumpAndSettle();

    expect(find.text('已有未结清的提现申请'), findsOneWidget);
    expect(find.textContaining('低于提现门槛'), findsNothing);
    expect(find.textContaining('最低提现金额'), findsNothing);
    final blocker = tester.widget<Text>(find.text('已有未结清的提现申请'));
    expect(blocker.textAlign, TextAlign.center);
  });

  testWidgets('搜索分润单号时清空旧列表并显示加载动画', (tester) async {
    final repository = _DeferredListProfitRepository();
    final profitCubit = ProfitCubit(repository: repository);
    final applyCubit = WithdrawalApplyCubit(
      repository: FakeWithdrawalRepository(),
    );
    addTearDown(profitCubit.close);
    addTearDown(applyCubit.close);

    final initialLoad = profitCubit.load();
    await tester.pump();
    expect(repository.calls, hasLength(1));
    repository.calls.single.complete(
      const PageResult(items: [_sampleBill], total: 1),
    );
    await initialLoad;

    await tester.pumpWidget(
      _app(ProfitPage(cubit: profitCubit, applyCubit: applyCubit)),
    );
    await tester.pumpAndSettle();
    expect(find.text('B-20261220-OWN001'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'OWN001');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();

    expect(repository.billNos.last, 'OWN001');
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('B-20261220-OWN001'), findsNothing);

    repository.calls.last.complete(
      const PageResult(items: [_sampleBill], total: 1),
    );
    await tester.pumpAndSettle();
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('B-20261220-OWN001'), findsOneWidget);
  });

  testWidgets('可提现金额因历史分润重算变动被拒时按最新 blockers 提示并刷新余额', (tester) async {
    final repository = FakeProfitRepository();
    final profitCubit = ProfitCubit(repository: repository);
    await profitCubit.load();
    final withdrawalRepository = _RejectedWithdrawalRepository(
      const ApiException(
        type: ApiErrorType.business,
        statusCode: 409,
        code: 'PARTNER_WITHDRAWAL_NOT_ELIGIBLE',
        details: {
          'blockers': ['below_min_withdraw'],
        },
      ),
    );
    final applyCubit = WithdrawalApplyCubit(repository: withdrawalRepository);
    addTearDown(profitCubit.close);
    addTearDown(applyCubit.close);

    await tester.pumpWidget(
      _app(ProfitPage(cubit: profitCubit, applyCubit: applyCubit)),
    );
    await tester.pumpAndSettle();

    // 提交前模拟后台重算：可提现金额从 50000 降到 5000，低于最低提现额 10000
    repository.summary = const FinanceSummaryDto(
      unsettledCents: 5000,
      settlingCents: 0,
      appliableCents: 5000,
      settledCents: 0,
      minWithdrawCents: 10000,
      withdrawalEligibility: EligibilityDto(
        eligible: false,
        blockers: ['below_min_withdraw'],
      ),
      payoutReadiness: PayoutReadinessDto(ready: true, blockers: []),
    );

    await tester.tap(find.text('申请提现'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('确认申请'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('确认'));
    await tester.pumpAndSettle();

    expect(withdrawalRepository.createCalls, 1);
    expect(find.text('操作失败，请稍后重试'), findsNothing);
    expect(find.text('可提现 ฿50，低于提现门槛 ฿100'), findsWidgets);
  });
}
