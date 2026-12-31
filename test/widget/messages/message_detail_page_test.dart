import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/contracts/messages/message_models.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/messages/application/message_detail_cubit.dart';
import 'package:partner/features/messages/presentation/message_detail_page.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

import '../../support/fake_repositories.dart';

class _DetailMessageRepository extends FakeMessageRepository {
  _DetailMessageRepository(this.detail);

  final AppMessageDetailDto detail;

  @override
  Future<AppMessageDetailDto> messageDetail(int id) async => detail;
}

class _ErrorMessageRepository extends FakeMessageRepository {
  _ErrorMessageRepository(this.error);

  final ApiException error;

  @override
  Future<AppMessageDetailDto> messageDetail(int id) async => throw error;
}

Future<void> _pumpDetail(
  WidgetTester tester,
  AppMessageDetailDto detail,
) async {
  final cubit = MessageDetailCubit(
    repository: _DetailMessageRepository(detail),
  );
  addTearDown(cubit.close);
  await cubit.load(detail.id);
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      supportedLocales: const [
        Locale('th'),
        Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      ],
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: MessageDetailPage(messageId: detail.id, cubit: cubit),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('关联消息的操作按钮固定在页面底部', (tester) async {
    await _pumpDetail(
      tester,
      const AppMessageDetailDto(
        id: 1,
        type: 'work_order',
        title: '报修已提交',
        content: '<p>工单 WO20261221004 已提交</p>',
        publishedAt: '2026-12-21T02:00:00Z',
        publisherName: '系统',
        read: true,
        active: true,
        result: '',
        relatedType: 'work_order',
        relatedId: 1,
        relatedNo: 'WO20261221004',
        relatedWarehouseId: 0,
        regionCode: '',
      ),
    );

    final actionFinder = find.byKey(const ValueKey('message-primary-action'));
    expect(find.byType(AppBottomActions), findsOneWidget);
    expect(actionFinder, findsOneWidget);
    expect(find.text('查看工单'), findsOneWidget);
    expect(find.text('发布者'), findsOneWidget);
    expect(find.text('系统'), findsOneWidget);
    expect(
      find.textContaining('工单 WO20261221004 已提交', findRichText: true),
      findsOneWidget,
    );
    // 页面内部不再重复展示「消息详情」关联卡片，只保留顶部标题栏
    expect(find.text('消息详情'), findsOneWidget);
    expect(
      find.descendant(of: find.byType(ListView), matching: actionFinder),
      findsNothing,
    );

    final scaffoldRect = tester.getRect(find.byType(Scaffold));
    final actionRect = tester.getRect(actionFinder);
    expect(actionRect.bottom, greaterThan(scaffoldRect.bottom - 100));
  });

  testWidgets('设备已解绑归属通知没有关联设备 ID 时不展示查看设备按钮', (tester) async {
    await _pumpDetail(
      tester,
      const AppMessageDetailDto(
        id: 14,
        type: 'business',
        title: '设备已解绑归属',
        content: '<p>设备 租赁二号机（SN-G-007）已解除与您的归属绑定</p>',
        publishedAt: '2026-12-21T02:00:00Z',
        publisherName: '',
        read: true,
        active: true,
        result: '',
        relatedType: 'device',
        relatedId: 0,
        relatedNo: 'SN-G-007',
        relatedWarehouseId: 0,
        regionCode: '',
      ),
    );

    expect(find.byType(AppBottomActions), findsNothing);
    expect(find.byKey(const ValueKey('message-primary-action')), findsNothing);
    expect(find.text('查看设备'), findsNothing);
    expect(find.text('设备归属'), findsOneWidget);
  });

  testWidgets('新增绑定设备通知带关联设备 ID 时展示查看设备按钮', (tester) async {
    await _pumpDetail(
      tester,
      const AppMessageDetailDto(
        id: 15,
        type: 'business',
        title: '新增绑定设备',
        content: '<p>设备 租赁一号机（SN-G-004）已绑定至您的名下</p>',
        publishedAt: '2026-12-21T02:00:00Z',
        publisherName: '',
        read: true,
        active: true,
        result: '',
        relatedType: 'device',
        relatedId: 12,
        relatedNo: 'SN-G-004',
        relatedWarehouseId: 0,
        regionCode: '',
      ),
    );

    expect(
      find.byKey(const ValueKey('message-primary-action')),
      findsOneWidget,
    );
    expect(find.text('查看设备'), findsOneWidget);
  });

  testWidgets('系统公告不显示底部操作栏', (tester) async {
    await _pumpDetail(
      tester,
      const AppMessageDetailDto(
        id: 2,
        type: 'announcement',
        title: '系统公告',
        content: '<p>公告正文</p>',
        publishedAt: '2026-12-21T02:00:00Z',
        publisherName: '平台',
        read: true,
        active: true,
        result: '',
        relatedType: '',
        relatedId: 0,
        relatedNo: '',
        relatedWarehouseId: 0,
        regionCode: '',
      ),
    );

    expect(find.byType(AppBottomActions), findsNothing);
    expect(find.byKey(const ValueKey('message-primary-action')), findsNothing);
    expect(find.text('发布者'), findsOneWidget);
    expect(find.text('平台'), findsOneWidget);
    expect(find.textContaining('公告正文', findRichText: true), findsOneWidget);
  });

  testWidgets('业务消息未带发布者时展示平台', (tester) async {
    await _pumpDetail(
      tester,
      const AppMessageDetailDto(
        id: 3,
        type: 'business',
        title: '提现申请已提交',
        content: '<p>您的提现申请 WD20261223004 已提交</p>',
        publishedAt: '2026-12-21T02:00:00Z',
        publisherName: '',
        read: true,
        active: true,
        result: '',
        relatedType: 'withdrawal',
        relatedId: 1,
        relatedNo: 'WD20261223004',
        relatedWarehouseId: 0,
        regionCode: '',
      ),
    );

    expect(find.text('发布者'), findsOneWidget);
    expect(find.text('平台'), findsOneWidget);
    expect(find.text('消息详情'), findsOneWidget);
  });

  testWidgets('业务通知跳转到关联对象详情页而非列表', (tester) async {
    final detail = const AppMessageDetailDto(
      id: 4,
      type: 'business',
      title: '提现申请已提交',
      content: '<p>您的提现申请 WD20261223004 已提交</p>',
      publishedAt: '2026-12-21T02:00:00Z',
      publisherName: '',
      read: true,
      active: true,
      result: '',
      relatedType: 'withdrawal',
      relatedId: 123,
      relatedNo: 'WD20261223004',
      relatedWarehouseId: 0,
      regionCode: '',
    );
    final cubit = MessageDetailCubit(
      repository: _DetailMessageRepository(detail),
    );
    addTearDown(cubit.close);
    await cubit.load(detail.id);

    final router = GoRouter(
      initialLocation: '/messages/4',
      routes: [
        GoRoute(
          path: '/messages/:id',
          builder: (_, _) =>
              MessageDetailPage(messageId: detail.id, cubit: cubit),
        ),
        GoRoute(
          path: '/withdrawals/:id',
          builder: (context, state) =>
              Scaffold(body: Text('提现详情页 ${state.pathParameters['id']}')),
        ),
        GoRoute(
          path: '/withdrawals',
          builder: (context, state) => const Scaffold(body: Text('提现记录页')),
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

    expect(find.text('查看提现详情'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('message-primary-action')));
    await tester.pumpAndSettle();
    expect(find.text('提现详情页 123'), findsOneWidget);
    expect(find.text('提现记录页'), findsNothing);
  });

  testWidgets('分润账单业务通知跳转到账单明细页', (tester) async {
    final detail = const AppMessageDetailDto(
      id: 5,
      type: 'business',
      title: '分润账单已生成',
      content: '<p>每日分润账单 B-20261223-AGE002 已生成</p>',
      publishedAt: '2026-12-21T02:00:00Z',
      publisherName: '',
      read: true,
      active: true,
      result: '',
      relatedType: 'profit_bill',
      relatedId: 456,
      relatedNo: 'B-20261223-AGE002',
      relatedWarehouseId: 0,
      regionCode: '',
    );
    final cubit = MessageDetailCubit(
      repository: _DetailMessageRepository(detail),
    );
    addTearDown(cubit.close);
    await cubit.load(detail.id);

    final router = GoRouter(
      initialLocation: '/messages/5',
      routes: [
        GoRoute(
          path: '/messages/:id',
          builder: (_, _) =>
              MessageDetailPage(messageId: detail.id, cubit: cubit),
        ),
        GoRoute(
          path: '/profit/:billNo',
          builder: (context, state) =>
              Scaffold(body: Text('账单明细页 ${state.pathParameters['billNo']}')),
        ),
        GoRoute(
          path: '/profit',
          builder: (context, state) => const Scaffold(body: Text('分润订单页')),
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

    expect(find.text('查看账单明细'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('message-primary-action')));
    await tester.pumpAndSettle();
    expect(find.text('账单明细页 B-20261223-AGE002'), findsOneWidget);
    expect(find.text('分润订单页'), findsNothing);
  });

  testWidgets('消息不存在时展示返回消息中心入口，加载失败时可重试', (tester) async {
    final notFoundCubit = MessageDetailCubit(
      repository: _ErrorMessageRepository(
        const ApiException(
          type: ApiErrorType.business,
          statusCode: 404,
          code: 'ANNOUNCEMENT_NOT_FOUND',
        ),
      ),
    );
    addTearDown(notFoundCubit.close);
    await notFoundCubit.load(11);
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
        home: MessageDetailPage(messageId: 11, cubit: notFoundCubit),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('消息不存在'), findsOneWidget);
    expect(find.text('返回消息中心'), findsOneWidget);
    expect(find.byType(AppBottomActions), findsNothing);

    final failedCubit = MessageDetailCubit(
      repository: _ErrorMessageRepository(
        const ApiException(type: ApiErrorType.server, statusCode: 500),
      ),
    );
    addTearDown(failedCubit.close);
    await failedCubit.load(12);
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
        home: MessageDetailPage(messageId: 12, cubit: failedCubit),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('消息详情加载失败'), findsOneWidget);
    expect(find.text('重试'), findsOneWidget);
  });

  testWidgets('已下架公告展示历史公告标签而非错误文案', (tester) async {
    await _pumpDetail(
      tester,
      const AppMessageDetailDto(
        id: 13,
        type: 'announcement',
        title: '历史公告标题',
        content: '<p>公告正文</p>',
        publishedAt: '2026-12-21T02:00:00Z',
        publisherName: '平台',
        read: true,
        active: false,
        result: '',
        relatedType: '',
        relatedId: 0,
        relatedNo: '',
        relatedWarehouseId: 0,
        regionCode: '',
      ),
    );

    expect(find.text('历史公告'), findsOneWidget);
    expect(find.text('公告已下架或不存在'), findsNothing);
  });
}
