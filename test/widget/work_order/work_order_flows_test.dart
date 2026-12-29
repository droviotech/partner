import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/core/native/media_gateway.dart';
import 'package:partner/features/work_order/application/work_order_form_cubit.dart';
import 'package:partner/features/work_order/presentation/work_order_create_page.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

import '../../support/fake_repositories.dart';

class _RecordingMediaGateway implements MediaGateway {
  final List<MediaSource> sources = [];

  @override
  Future<String?> pickPhoto({required MediaSource source}) async {
    sources.add(source);
    return null;
  }
}

Future<WorkOrderFormCubit> _createFormCubit() async {
  final cubit = WorkOrderFormCubit(repository: FakeWorkOrderRepository());
  cubit.init(deviceId: 1);
  return cubit;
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
  testWidgets('现场照片入口仅调用相机拍摄', (tester) async {
    final cubit = await _createFormCubit();
    addTearDown(cubit.close);
    final media = _RecordingMediaGateway();

    await tester.pumpWidget(
      _app(WorkOrderCreatePage(cubit: cubit, mediaGateway: media)),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.add_a_photo_outlined));
    await tester.pumpAndSettle();

    expect(media.sources, [MediaSource.camera]);
  });

  testWidgets('发起报修页只读展示带入设备，不提供设备选择', (tester) async {
    final cubit = await _createFormCubit();
    addTearDown(cubit.close);

    await tester.pumpWidget(
      _app(
        WorkOrderCreatePage(
          cubit: cubit,
          mediaGateway: _RecordingMediaGateway(),
          initialDeviceName: '演示设备',
          initialDeviceSn: 'SN-G-000001',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('设备信息'), findsOneWidget);
    expect(find.text('演示设备'), findsOneWidget);
    expect(find.text('SN-G-000001'), findsOneWidget);
    expect(find.text('选择设备'), findsNothing);
    expect(find.byIcon(Icons.devices_outlined), findsNothing);
  });

  testWidgets('提交成功后进入新工单详情', (tester) async {
    final cubit = await _createFormCubit();
    addTearDown(cubit.close);
    final media = _RecordingMediaGateway();

    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => context.push('/repair/create'),
                child: const Text('打开发起报修'),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/repair/create',
          builder: (context, state) =>
              WorkOrderCreatePage(cubit: cubit, mediaGateway: media),
        ),
        GoRoute(
          path: '/repair/:orderNo',
          builder: (context, state) =>
              Scaffold(body: Text('工单详情 ${state.pathParameters['orderNo']}')),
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

    await tester.tap(find.text('打开发起报修'));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, '提交报修'))
          .onPressed,
      isNull,
    );
    await tester.enterText(find.byType(TextField), '设备不出水');
    await tester.pump();
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, '提交报修'))
          .onPressed,
      isNotNull,
    );
    await tester.tap(find.text('提交报修'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('确认'));
    await tester.pumpAndSettle();

    expect(find.text('工单详情 WO-20261221-001'), findsOneWidget);
  });
}
