import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/core/widgets/app_async_view.dart';

void main() {
  Widget app(Widget child) => MaterialApp(home: Scaffold(body: child));

  testWidgets('有数据时渲染内容', (tester) async {
    await tester.pumpWidget(
      app(
        AppAsyncView<String>(
          value: '数据',
          loading: true,
          error: 'ERROR',
          onRetry: () {},
          loadFailedTitle: '加载失败',
          tryAgainLabel: '请重试',
          retryLabel: '重试',
          builder: (context, value) => Text(value),
        ),
      ),
    );
    expect(find.text('数据'), findsOneWidget);
  });

  testWidgets('无数据且加载中展示进度条', (tester) async {
    await tester.pumpWidget(
      app(
        AppAsyncView<String>(
          value: null,
          loading: true,
          error: null,
          onRetry: () {},
          loadFailedTitle: '加载失败',
          tryAgainLabel: '请重试',
          retryLabel: '重试',
          builder: (context, value) => Text(value),
        ),
      ),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('首屏失败展示重试并可回调', (tester) async {
    var retried = 0;
    await tester.pumpWidget(
      app(
        AppAsyncView<String>(
          value: null,
          loading: false,
          error: 'ERROR',
          onRetry: () => retried += 1,
          loadFailedTitle: '加载失败',
          tryAgainLabel: '请重试',
          retryLabel: '重试',
          builder: (context, value) => Text(value),
        ),
      ),
    );
    expect(find.text('加载失败'), findsOneWidget);
    await tester.tap(find.text('重试'));
    await tester.pumpAndSettle();
    expect(retried, 1);
  });

  testWidgets('无数据且无加载无错误时渲染空占位', (tester) async {
    await tester.pumpWidget(
      app(
        AppAsyncView<String>(
          value: null,
          loading: false,
          error: null,
          onRetry: () {},
          loadFailedTitle: '加载失败',
          tryAgainLabel: '请重试',
          retryLabel: '重试',
          builder: (context, value) => Text(value),
        ),
      ),
    );
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('加载失败'), findsNothing);
  });
}
