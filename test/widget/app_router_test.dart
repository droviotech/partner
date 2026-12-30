import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/app/router/app_router.dart';
import 'package:partner/contracts/auth/auth_models.dart';
import 'package:partner/contracts/auth/auth_repository.dart';
import 'package:partner/contracts/device/device_models.dart';
import 'package:partner/contracts/common/finance_status.dart';
import 'package:partner/contracts/payout/payout_models.dart';
import 'package:partner/contracts/profit/profit_models.dart';
import 'package:partner/core/auth/auth_token_provider.dart';
import 'package:partner/core/auth/session_events.dart';
import 'package:partner/core/auth/session_store.dart';
import 'package:partner/core/database/app_database.dart';
import 'package:partner/core/database/identity_cache_store.dart';
import 'package:partner/core/native/media_gateway.dart';
import 'package:partner/core/native/push_token_sync.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/auth/application/auth_cubit.dart';
import 'package:partner/features/auth/presentation/login_page.dart';
import 'package:partner/features/device/application/device_detail_cubit.dart';
import 'package:partner/features/device/application/device_list_cubit.dart';
import 'package:partner/features/device/presentation/device_detail_page.dart';
import 'package:partner/features/device/presentation/device_list_page.dart';
import 'package:partner/features/home/application/home_cubit.dart';
import 'package:partner/features/home/presentation/home_page.dart';
import 'package:partner/features/ic_card/application/ic_card_checkout_cubit.dart';
import 'package:partner/features/ic_card/application/ic_card_cubit.dart';
import 'package:partner/features/ic_card/application/recharge_history_cubit.dart';
import 'package:partner/features/messages/application/message_detail_cubit.dart';
import 'package:partner/features/messages/application/messages_cubit.dart';
import 'package:partner/features/messages/application/unread_count_cubit.dart';
import 'package:partner/features/messages/presentation/message_detail_page.dart';
import 'package:partner/features/order/application/order_list_cubit.dart';
import 'package:partner/features/payout/application/payout_account_cubit.dart';
import 'package:partner/features/profile/presentation/profile_page.dart';
import 'package:partner/features/profit/application/bill_detail_cubit.dart';
import 'package:partner/features/profit/application/profit_cubit.dart';
import 'package:partner/features/withdrawal/application/withdrawal_apply_cubit.dart';
import 'package:partner/features/withdrawal/application/withdrawal_cubit.dart';
import 'package:partner/features/withdrawal/application/withdrawal_detail_cubit.dart';
import 'package:partner/features/work_order/application/work_order_detail_cubit.dart';
import 'package:partner/features/work_order/application/work_order_form_cubit.dart';
import 'package:partner/features/work_order/application/work_order_list_cubit.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

import '../support/fake_repositories.dart';

class FakeTokenProvider implements AuthTokenProvider {
  FakeTokenProvider(this._store);
  final SessionStore _store;

  @override
  Future<String?> accessToken() => _store.readToken();

  @override
  Future<void> clear() => _store.clear();
}

class FakeSessionStore implements SessionStore {
  String? token;
  int? subjectId;

  @override
  Future<void> clear() async {
    token = null;
    subjectId = null;
  }

  @override
  Future<String?> readToken() async => token;

  @override
  Future<int?> readSubjectId() async => subjectId;

  @override
  Future<void> writeSubjectId(int value) async => subjectId = value;

  @override
  Future<void> writeToken(String value) async => token = value;
}

class FakePushTokenSync implements PushTokenSync {
  @override
  Future<void> register() async {}

  @override
  Future<void> unregister() async {}
}

class FakeMediaGateway implements MediaGateway {
  @override
  Future<String?> pickPhoto({required MediaSource source}) async => null;
}

class FakeAuthRepository implements AuthRepository {
  @override
  Future<String?> accessToken() async => 't1';

  @override
  Future<PartnerProfileDto> login({
    required String loginAccount,
    required String password,
  }) async => _profile;

  @override
  Future<PartnerProfileDto> loadProfile() async => _profile;

  @override
  Future<void> logout() async {}

  @override
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {}

  static const _profile = PartnerProfileDto(
    id: 7,
    code: 'OWN-001',
    type: PartnerType.owner,
    name: '测试机主',
    phone: '0800000000',
    status: 'enabled',
  );
}

void main() {
  late AppDatabase database;
  late FakeSessionStore sessionStore;
  late FakeDeviceRepository deviceRepository;
  late FakePayoutRepository payoutRepository;
  late FakeProfitRepository profitRepository;

  setUp(() async {
    await getIt.reset();
    database = AppDatabase(NativeDatabase.memory());
    sessionStore = FakeSessionStore();
    final cache = IdentityCacheStore(
      database: database,
      sessionStore: sessionStore,
    );
    deviceRepository = FakeDeviceRepository();
    final messages = FakeMessageRepository();
    profitRepository = FakeProfitRepository();
    payoutRepository = FakePayoutRepository();
    final workOrders = FakeWorkOrderRepository();
    final icCards = FakeICCardRepository();
    final withdrawals = FakeWithdrawalRepository();

    getIt
      ..registerFactory<HomeCubit>(
        () => HomeCubit(
          repository: FakeHomeRepository(),
          cacheStore: cache,
          sessionStore: sessionStore,
        ),
      )
      ..registerFactory<DeviceListCubit>(
        () => DeviceListCubit(
          repository: deviceRepository,
          cacheStore: cache,
          sessionStore: sessionStore,
        ),
      )
      ..registerFactory<DeviceDetailCubit>(
        () => DeviceDetailCubit(repository: deviceRepository),
      )
      ..registerFactory<OrderListCubit>(
        () => OrderListCubit(
          orderRepository: FakeOrderRepository(),
          deviceRepository: deviceRepository,
        ),
      )
      ..registerFactory<ProfitCubit>(
        () => ProfitCubit(repository: profitRepository),
      )
      ..registerFactory<BillDetailCubit>(
        () => BillDetailCubit(repository: profitRepository),
      )
      ..registerFactory<WithdrawalCubit>(
        () => WithdrawalCubit(repository: withdrawals),
      )
      ..registerFactory<WithdrawalDetailCubit>(
        () => WithdrawalDetailCubit(repository: withdrawals),
      )
      ..registerFactory<WithdrawalApplyCubit>(
        () => WithdrawalApplyCubit(repository: withdrawals),
      )
      ..registerFactory<PayoutAccountCubit>(
        () => PayoutAccountCubit(
          payoutRepository: payoutRepository,
          profitRepository: profitRepository,
        ),
      )
      ..registerFactory<WorkOrderListCubit>(
        () => WorkOrderListCubit(repository: workOrders),
      )
      ..registerFactory<WorkOrderDetailCubit>(
        () => WorkOrderDetailCubit(repository: workOrders),
      )
      ..registerFactory<WorkOrderFormCubit>(
        () => WorkOrderFormCubit(repository: workOrders),
      )
      ..registerSingleton<MediaGateway>(FakeMediaGateway())
      ..registerFactory<ICCardCubit>(() => ICCardCubit(repository: icCards))
      ..registerFactory<ICCardCheckoutCubit>(
        () => ICCardCheckoutCubit(repository: icCards),
      )
      ..registerFactory<RechargeHistoryCubit>(
        () => RechargeHistoryCubit(repository: icCards),
      )
      ..registerFactory<MessagesCubit>(
        () => MessagesCubit(repository: messages),
      )
      ..registerFactory<MessageDetailCubit>(
        () => MessageDetailCubit(repository: messages),
      )
      ..registerSingleton<UnreadCountCubit>(
        UnreadCountCubit(repository: messages),
      );
  });

  tearDown(() async {
    await getIt.reset();
    await database.close();
  });

  Future<AppRouter> pumpApp(
    WidgetTester tester, {
    required bool authenticated,
    Locale? locale,
  }) async {
    sessionStore.token = authenticated ? 't1' : null;
    final authCubit = AuthCubit(
      tokenProvider: FakeTokenProvider(sessionStore),
      repository: FakeAuthRepository(),
      sessionEvents: SessionEvents(),
      sessionStore: sessionStore,
      identityCacheStore: IdentityCacheStore(
        database: database,
        sessionStore: sessionStore,
      ),
      pushTokenSync: FakePushTokenSync(),
    );
    await authCubit.bootstrap();
    final appRouter = AppRouter(
      authCubit: authCubit,
      unreadCubit: getIt<UnreadCountCubit>(),
    );
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: appRouter.router,
        locale: locale,
        supportedLocales: const [
          Locale('th'),
          Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
        ],
        localizationsDelegates: AppLocalizations.localizationsDelegates,
      ),
    );
    await tester.pumpAndSettle();
    return appRouter;
  }

  testWidgets('未登录访问 / 重定向到 /login', (tester) async {
    final appRouter = await pumpApp(tester, authenticated: false);
    expect(find.byType(LoginPage), findsOneWidget);
    appRouter.dispose();
  });

  testWidgets('已登录进入首页并展示四个底栏 Tab', (tester) async {
    final appRouter = await pumpApp(tester, authenticated: true);
    expect(find.byType(HomePage), findsOneWidget);
    final bar = tester.widget<NavigationBar>(find.byType(NavigationBar));
    expect(bar.destinations.length, 4);
    expect(bar.selectedIndex, 0);
    appRouter.dispose();
  });

  testWidgets('泰文首页快捷入口在窄屏与放大字号下不溢出', (tester) async {
    tester.view.physicalSize = const Size(360, 796);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      tester.platformDispatcher.clearTextScaleFactorTestValue();
    });

    final appRouter = await pumpApp(
      tester,
      authenticated: true,
      locale: const Locale('th'),
    );

    expect(find.text('คำสั่งซื้อน้ำ'), findsOneWidget);
    expect(find.text('รายการงานซ่อม'), findsOneWidget);
    expect(tester.takeException(), isNull);
    appRouter.dispose();
  });

  testWidgets('底栏只在四个一级 Tab 显示', (tester) async {
    final appRouter = await pumpApp(tester, authenticated: true);
    expect(find.byType(NavigationBar), findsOneWidget);

    appRouter.router.go('/devices/1');
    await tester.pumpAndSettle();
    expect(find.byType(DeviceDetailPage), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    await tester.scrollUntilVisible(
      find.text('历史工单（最近 5 条）'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('取水订单（最近 3 条）'), findsOneWidget);
    expect(find.text('历史工单（最近 5 条）'), findsOneWidget);

    appRouter.router.go('/profit');
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsNothing);

    appRouter.router.go('/');
    await tester.pumpAndSettle();
    expect(find.byType(HomePage), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);

    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    expect(find.byType(ProfilePage), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(
      tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
      3,
    );
    appRouter.dispose();
  });

  testWidgets('首页与我的不重复提供底栏入口对应的菜单', (tester) async {
    final current = payoutRepository.account;
    payoutRepository.account = PayoutAccountDto(
      partnerId: current.partnerId,
      registered: true,
      recipientType: 'individual',
      recipientName: '测试机主',
      bankCode: 'kbank',
      bankName: '开泰银行',
      accountLast4: '1234',
      holderName: '测试机主',
      email: '',
      hasTaxId: false,
      verifyStatus: 'verified',
      providerActive: true,
      providerFailureCode: '',
      providerSyncedAt: '',
      providerRequirements: current.providerRequirements,
      changeLog: current.changeLog,
      updatedAt: current.updatedAt,
      updatedByName: current.updatedByName,
      providerExtra: current.providerExtra,
    );
    final appRouter = await pumpApp(
      tester,
      authenticated: true,
      locale: const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    );

    expect(find.text('我的设备'), findsNothing);
    expect(
      find.descendant(of: find.byType(AppBar), matching: find.text('首页')),
      findsOneWidget,
    );
    expect(find.text('欢迎回来'), findsNothing);
    expect(find.text('测试机主'), findsNothing);
    expect(find.text('今日收入'), findsOneWidget);
    expect(find.text('今日打水'), findsOneWidget);
    expect(find.text('฿156.75'), findsOneWidget);
    expect(find.text('125 L'), findsOneWidget);
    expect(find.text('在线设备'), findsOneWidget);
    expect(find.text('离线设备'), findsOneWidget);
    expect(find.text('异常设备'), findsOneWidget);
    expect(find.text('本月订单'), findsNothing);
    expect(find.text('维护中'), findsNothing);
    expect(find.textContaining('结算中，点击查看'), findsNothing);
    expect(find.text('发起报修'), findsNothing);
    expect(find.text('工单列表'), findsOneWidget);
    expect(find.text('取水订单'), findsOneWidget);
    expect(
      tester.getCenter(find.text('工单列表')).dx,
      lessThan(tester.getCenter(find.text('取水订单')).dx),
    );

    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    expect(find.text('公告'), findsNothing);
    expect(find.text('取水订单'), findsOneWidget);
    expect(find.text('分润订单'), findsOneWidget);
    expect(find.text('发起报修'), findsNothing);
    expect(find.text('工单列表'), findsOneWidget);
    expect(find.text('提现记录'), findsOneWidget);
    expect(find.text('收款账户'), findsOneWidget);
    expect(find.text('充值记录'), findsOneWidget);

    final bankAccount = find.text('开泰银行 · ••••1234');
    final verified = find.text('已验证');
    final active = find.text('已激活');
    expect(bankAccount, findsOneWidget);
    expect(verified, findsOneWidget);
    expect(active, findsOneWidget);
    final bankY = tester.getCenter(bankAccount).dy;
    expect(tester.getCenter(verified).dy, closeTo(bankY, 4));
    expect(tester.getCenter(active).dy, closeTo(bankY, 4));

    await tester.tap(find.text('工单列表'));
    await tester.pumpAndSettle();
    expect(find.text('发起报修'), findsNothing);

    appRouter.dispose();
  });

  testWidgets('我的页面收款账户只展示状态标签，不重复展示未就绪提示', (tester) async {
    final current = payoutRepository.account;
    payoutRepository.account = PayoutAccountDto(
      partnerId: current.partnerId,
      registered: true,
      recipientType: 'individual',
      recipientName: '测试机主',
      bankCode: 'kbank',
      bankName: '开泰银行',
      accountLast4: '1234',
      holderName: '测试机主',
      email: '',
      hasTaxId: false,
      verifyStatus: 'verified',
      providerActive: false,
      providerFailureCode: '',
      providerSyncedAt: '',
      providerRequirements: current.providerRequirements,
      changeLog: current.changeLog,
      updatedAt: current.updatedAt,
      updatedByName: current.updatedByName,
      providerExtra: current.providerExtra,
    );
    profitRepository.summary = const FinanceSummaryDto(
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

    final appRouter = await pumpApp(
      tester,
      authenticated: true,
      locale: const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    );

    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();

    expect(find.text('未激活'), findsOneWidget);
    expect(find.text('收款账户未激活'), findsNothing);

    appRouter.dispose();
  });

  testWidgets('首页设备统计点击后跳到设备列表并应用对应筛选', (tester) async {
    final appRouter = await pumpApp(
      tester,
      authenticated: true,
      locale: const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    );

    await tester.tap(find.text('在线设备'));
    await tester.pumpAndSettle();
    expect(find.byType(DeviceListPage), findsOneWidget);
    expect(deviceRepository.lastNetworkStatus, 'online');
    expect(deviceRepository.lastAbnormal, isNull);

    await tester.tap(find.byIcon(Icons.home_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('离线设备'));
    await tester.pumpAndSettle();
    expect(deviceRepository.lastNetworkStatus, 'offline');
    expect(deviceRepository.lastAbnormal, isNull);

    await tester.tap(find.byIcon(Icons.home_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('异常设备'));
    await tester.pumpAndSettle();
    expect(deviceRepository.lastNetworkStatus, isNull);
    expect(deviceRepository.lastAbnormal, isTrue);

    // 设备列表内的筛选 Tab 也可以切换筛选
    await tester.tap(
      find.descendant(
        of: find.byType(AppSegmentedTabs<String>),
        matching: find.text('在线'),
      ),
    );
    await tester.pumpAndSettle();
    expect(deviceRepository.lastNetworkStatus, 'online');
    expect(deviceRepository.lastAbnormal, isNull);

    appRouter.dispose();
  });

  testWidgets('设备列表移除归属筛选与租赁标签，状态在右上角且售水量行内展示', (tester) async {
    final appRouter = await pumpApp(
      tester,
      authenticated: true,
      locale: const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    );
    await tester.tap(find.byIcon(Icons.devices_outlined));
    await tester.pumpAndSettle();

    expect(find.text('全部归属'), findsNothing);
    expect(find.text('租赁'), findsNothing);
    expect(find.byIcon(Icons.qr_code), findsOneWidget);
    final onlineChip = find.descendant(
      of: find.byType(AppStatusChip),
      matching: find.text('在线'),
    );
    expect(onlineChip, findsOneWidget);
    expect(find.text('待机'), findsOneWidget);

    final nameTop = tester.getTopLeft(find.text('演示设备')).dy;
    expect(tester.getTopLeft(onlineChip).dy, closeTo(nameTop, 8));
    expect(tester.getTopLeft(find.text('待机')).dy, closeTo(nameTop, 8));

    expect(find.text('水位'), findsOneWidget);
    expect(find.text('高'), findsOneWidget);
    final waterLabelTop = tester.getTopLeft(find.text('水位')).dy;
    final todayLabelTop = tester.getTopLeft(find.text('今日售水')).dy;
    final tenureLabelTop = tester.getTopLeft(find.text('累计售水')).dy;
    expect(waterLabelTop, closeTo(todayLabelTop, 4));
    expect(tester.getTopLeft(find.text('高')).dy, closeTo(waterLabelTop, 4));
    expect(tester.getTopLeft(find.text('3 L')).dy, closeTo(todayLabelTop, 4));
    expect(
      tester.getTopLeft(find.text('120 L')).dy,
      closeTo(tenureLabelTop, 4),
    );

    appRouter.dispose();
  });

  testWidgets('设备列表不提供发起报修，设备详情展示水位与 TDS', (tester) async {
    deviceRepository.detail = PartnerDeviceDetailDto(
      device: deviceRepository.devices.first,
      recentOrders: const [
        PartnerWaterOrderBriefDto(
          orderNo: 'DR-1',
          waterType: 'pure',
          actualVolumeMl: 1000,
          totalCents: 1500,
          profitAmountCents: 225,
          completedAt: '2026-12-20T03:00:00Z',
        ),
      ],
      workOrders: const [],
      waterLevel: 'high',
      waterLevelMl: 85000,
      tdsRaw: 120,
      tdsPure: 12,
      tdsMineral: 45,
    );
    final appRouter = await pumpApp(
      tester,
      authenticated: true,
      locale: const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    );

    await tester.tap(find.byIcon(Icons.devices_outlined));
    await tester.pumpAndSettle();
    expect(find.text('发起报修'), findsNothing);

    await tester.tap(find.text('演示设备'));
    await tester.pumpAndSettle();
    expect(find.text('设备详情'), findsOneWidget);
    expect(find.text('发起报修'), findsOneWidget);
    expect(find.text('水位'), findsOneWidget);
    expect(find.text('高'), findsOneWidget);
    expect(find.text('原水 TDS'), findsOneWidget);
    expect(find.text('纯水 TDS'), findsOneWidget);
    expect(find.text('矿化水 TDS'), findsOneWidget);
    expect(find.text('120 ppm'), findsOneWidget);
    expect(find.text('12 ppm'), findsOneWidget);
    expect(find.text('45 ppm'), findsOneWidget);

    deviceRepository.detail = PartnerDeviceDetailDto(
      device: deviceRepository.devices.first,
      recentOrders: const [
        PartnerWaterOrderBriefDto(
          orderNo: 'DR-1',
          waterType: 'pure',
          actualVolumeMl: 1000,
          totalCents: 1500,
          profitAmountCents: 225,
          completedAt: '2026-12-20T03:00:00Z',
        ),
      ],
      workOrders: const [],
      waterLevel: 'high',
      waterLevelMl: 85000,
      tdsPure: 25,
    );
    await tester.fling(find.byType(ListView).first, const Offset(0, 400), 1000);
    await tester.pumpAndSettle();
    expect(find.text('25 ppm'), findsOneWidget);

    await tester.drag(find.byType(ListView).first, const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(find.text('฿2.25'), findsOneWidget);
    expect(find.text('฿15.00'), findsNothing);

    await tester.tap(find.text('发起报修'));
    await tester.pumpAndSettle();
    expect(find.text('设备信息'), findsOneWidget);
    expect(find.text('演示设备'), findsOneWidget);
    expect(find.text('SN-G-000001'), findsOneWidget);
    expect(find.text('选择设备'), findsNothing);

    appRouter.dispose();
  });

  testWidgets('消息详情深链接不显示底栏', (tester) async {
    final appRouter = await pumpApp(tester, authenticated: true);
    appRouter.router.go('/messages/42');
    await tester.pumpAndSettle();
    expect(find.byType(MessageDetailPage), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    appRouter.dispose();
  });
}
