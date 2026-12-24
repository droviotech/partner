import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/widgets/widgets.dart';

void main() {
  testWidgets('时间线展示节点内容与完成/未完成状态', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AppTimeline(
            items: [
              AppTimelineItem(
                title: '创建报修',
                subtitle: '机主报修',
                time: '2026-12-21 09:00',
              ),
              AppTimelineItem(title: '运维接收', done: false),
            ],
          ),
        ),
      ),
    );

    expect(find.text('创建报修'), findsOneWidget);
    expect(find.text('机主报修'), findsOneWidget);
    expect(find.text('2026-12-21 09:00'), findsOneWidget);
    expect(find.text('运维接收'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Container &&
            widget.decoration is BoxDecoration &&
            (widget.decoration! as BoxDecoration).color == AppColors.success,
      ),
      findsOneWidget,
    );
    expect(find.byType(IntrinsicHeight), findsNWidgets(2));
  });
}
