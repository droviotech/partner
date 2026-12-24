import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/core/widgets/app_paged_list_view.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

void main() {
  Widget app(Widget child) => MaterialApp(
    locale: const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    supportedLocales: const [
      Locale('th'),
      Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    ],
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    home: Scaffold(body: child),
  );

  testWidgets('有数据时渲染列表并自动触底加载', (tester) async {
    var loadMoreCalls = 0;
    await tester.pumpWidget(
      app(
        AppPagedListView<String>(
          items: const ['A', 'B'],
          total: 5,
          loading: false,
          loadingMore: false,
          error: null,
          onRefresh: () async {},
          onLoadMore: () => loadMoreCalls += 1,
          itemBuilder: (_, item) => SizedBox(height: 40, child: Text(item)),
          emptyIcon: Icons.inbox_outlined,
          emptyTitle: '暂无数据',
          loadFailedLabel: '加载失败',
          tryAgainLabel: '请重试',
          retryLabel: '重试',
          allLoadedLabel: '没有更多了',
        ),
      ),
    );
    await tester.pump();
    expect(find.text('A'), findsOneWidget);
    expect(find.text('B'), findsOneWidget);
    expect(loadMoreCalls, 1);
  });

  testWidgets('空态可下拉刷新并展示空提示', (tester) async {
    var refreshed = 0;
    await tester.pumpWidget(
      app(
        AppPagedListView<String>(
          items: const [],
          total: 0,
          loading: false,
          loadingMore: false,
          error: null,
          onRefresh: () async => refreshed += 1,
          onLoadMore: () {},
          itemBuilder: (_, item) => Text(item),
          emptyIcon: Icons.inbox_outlined,
          emptyTitle: '暂无数据',
          loadFailedLabel: '加载失败',
          tryAgainLabel: '请重试',
          retryLabel: '重试',
          allLoadedLabel: '没有更多了',
        ),
      ),
    );
    expect(find.text('暂无数据'), findsOneWidget);
    await tester.fling(find.text('暂无数据'), const Offset(0, 300), 1000);
    await tester.pumpAndSettle();
    expect(refreshed, greaterThan(0));
  });

  testWidgets('首屏失败展示重试按钮', (tester) async {
    var retried = 0;
    await tester.pumpWidget(
      app(
        AppPagedListView<String>(
          items: const [],
          total: 0,
          loading: false,
          loadingMore: false,
          error: 'ERROR',
          onRefresh: () async => retried += 1,
          onLoadMore: () {},
          itemBuilder: (_, item) => Text(item),
          emptyIcon: Icons.inbox_outlined,
          emptyTitle: '暂无数据',
          loadFailedLabel: '加载失败',
          tryAgainLabel: '请重试',
          retryLabel: '重试',
          allLoadedLabel: '没有更多了',
        ),
      ),
    );
    expect(find.text('加载失败'), findsOneWidget);
    await tester.tap(find.text('重试'));
    await tester.pumpAndSettle();
    expect(retried, 1);
  });
}
