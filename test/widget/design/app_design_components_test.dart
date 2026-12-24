import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/design/app_theme.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

void main() {
  Widget app(Widget child) => MaterialApp(
    theme: AppTheme().light,
    locale: const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    supportedLocales: const [
      Locale('th'),
      Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    ],
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    home: Scaffold(body: child),
  );

  testWidgets('统一分段筛选展示计数并触发切换', (tester) async {
    String? selected;
    await tester.pumpWidget(
      app(
        AppSegmentedTabs<String>(
          selected: 'pending',
          items: const [
            AppSegmentItem(value: 'pending', label: '待处理', count: 21),
            AppSegmentItem(value: 'processing', label: '处理中', count: 0),
            AppSegmentItem(value: 'done', label: '已完成'),
          ],
          onChanged: (value) => selected = value,
        ),
      ),
    );

    expect(find.text('待处理 21'), findsOneWidget);
    expect(find.text('处理中 0'), findsOneWidget);
    await tester.tap(find.text('处理中 0'));
    expect(selected, 'processing');
  });

  testWidgets('筛选 Chip 使用换行布局，窄屏不截断末项', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      app(
        AppFilterChips<String>(
          selected: 'all',
          items: const [
            AppFilterItem(value: 'all', label: '全部', count: 9),
            AppFilterItem(value: 'available', label: '可投放', count: 8),
            AppFilterItem(value: 'fault', label: '故障', count: 1),
            AppFilterItem(value: 'scrapped', label: '已报废', count: 0),
          ],
          onChanged: (_) {},
        ),
      ),
    );

    expect(find.text('已报废 0').hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('统一空态展示说明和下一步操作', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      app(
        AppEmptyState(
          icon: Icons.outbox_outlined,
          title: '暂无设备',
          message: '当前筛选下没有设备',
          actionLabel: '查看全部',
          onAction: () => tapped = true,
        ),
      ),
    );

    expect(find.text('暂无设备'), findsOneWidget);
    await tester.tap(find.text('查看全部'));
    expect(tapped, isTrue);
  });

  testWidgets('统一底部操作栏支持左右双按钮', (tester) async {
    await tester.pumpWidget(
      app(
        Column(
          children: [
            const Spacer(),
            AppBottomActions(
              secondaryLabel: '取消',
              onSecondary: _noop,
              primaryLabel: '保存',
              onPrimary: _noop,
            ),
          ],
        ),
      ),
    );

    final secondary = tester.getCenter(find.text('取消'));
    final primary = tester.getCenter(find.text('保存'));
    expect(secondary.dy, closeTo(primary.dy, 1));
    expect(secondary.dx, lessThan(primary.dx));
  });

  testWidgets('可折叠分组默认收起并可自动展开', (tester) async {
    await tester.pumpWidget(
      app(
        AppExpandableSection(
          title: '历史记录',
          leadingIcon: Icons.handyman_outlined,
          accentColor: Colors.orange,
          child: const Text('分组内容'),
        ),
      ),
    );

    expect(find.text('分组内容'), findsNothing);
    await tester.tap(find.text('历史记录'));
    await tester.pumpAndSettle();
    expect(find.text('分组内容'), findsOneWidget);

    await tester.pumpWidget(
      app(
        AppExpandableSection(
          title: '明细',
          leadingIcon: Icons.filter_alt_outlined,
          accentColor: Colors.green,
          autoExpand: true,
          child: const Text('自动展开内容'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('自动展开内容'), findsOneWidget);
  });

  testWidgets('筛选头部展示筛选角标并可清除生效条件', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    var filterTapped = false;
    var cleared = false;
    await tester.pumpWidget(
      app(
        AppFilterHeader(
          filterLabel: '筛选',
          primary: const AppSegmentedTabs<String>(
            selected: 'pending',
            items: [
              AppSegmentItem(value: 'pending', label: '待处理', count: 2),
              AppSegmentItem(value: 'active', label: '处理中', count: 1),
              AppSegmentItem(value: 'done', label: '已完成'),
            ],
            onChanged: _noopString,
          ),
          filterCount: 1,
          onFilterTap: () => filterTapped = true,
          activeFilterLabel: '工单通知',
          onClearFilter: () => cleared = true,
        ),
      ),
    );

    expect(find.text('筛选 1'), findsOneWidget);
    expect(find.text('工单通知'), findsOneWidget);
    final tabsHeight = tester
        .getSize(find.byType(AppSegmentedTabs<String>))
        .height;
    final filterHeight = tester
        .getSize(find.byKey(const ValueKey('app-filter-button')))
        .height;
    expect(tabsHeight, closeTo(filterHeight, 1));
    final filterButton = tester.widget<OutlinedButton>(
      find.byKey(const ValueKey('app-filter-button')),
    );
    expect(
      filterButton.style?.minimumSize?.resolve({}),
      const Size(0, AppSize.control),
    );
    expect(
      filterButton.style?.backgroundColor?.resolve({}),
      AppColors.surfaceMuted,
    );
    await tester.tap(find.text('筛选 1'));
    await tester.tap(find.byIcon(Icons.close));
    expect(filterTapped, isTrue);
    expect(cleared, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('横向筛选 Tabs 保持单行并可切换', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    String? selected;
    await tester.pumpWidget(
      app(
        AppScrollableTabs<String>(
          selected: 'all',
          items: const [
            AppSegmentItem(value: 'all', label: '全部', count: 9),
            AppSegmentItem(value: 'pending', label: '待领取', count: 2),
            AppSegmentItem(value: 'active', label: '进行中', count: 25),
            AppSegmentItem(value: 'done', label: '已提交', count: 4),
          ],
          onChanged: (value) => selected = value,
        ),
      ),
    );

    expect(find.text('进行中 25').hitTestable(), findsOneWidget);
    await tester.tap(find.text('进行中 25'));
    expect(selected, 'active');
  });

  testWidgets('横向筛选 Tabs 可容纳时自动铺满整行', (tester) async {
    await tester.binding.setSurfaceSize(const Size(500, 400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      app(
        AppScrollableTabs<String>(
          selected: 'active',
          items: const [
            AppSegmentItem(value: 'all', label: '全部'),
            AppSegmentItem(value: 'pending', label: '待领取', count: 2),
            AppSegmentItem(value: 'active', label: '进行中', count: 25),
            AppSegmentItem(value: 'done', label: '已提交', count: 4),
          ],
          onChanged: _noopString,
        ),
      ),
    );

    final tabsRect = tester.getRect(find.byType(AppScrollableTabs<String>));
    final lastTabRect = tester.getRect(
      find.byKey(const ValueKey('app-scrollable-tab-done')),
    );
    expect(lastTabRect.right, closeTo(tabsRect.right - 4, 0.1));
    expect(tester.takeException(), isNull);
  });

  testWidgets('底部筛选弹层点击选项后返回当前选择', (tester) async {
    AppFilterSelection<String>? result;
    await tester.pumpWidget(
      app(
        Builder(
          builder: (context) => FilledButton(
            onPressed: () async {
              result = await showAppFilterSheet<String>(
                context: context,
                title: '消息分类',
                selected: 'all',
                emptyLabel: '暂无匹配选项',
                options: const [
                  AppFilterOption(value: 'all', label: '全部类型'),
                  AppFilterOption(value: 'return', label: '工单通知'),
                ],
              );
            },
            child: const Text('打开'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('打开'));
    await tester.pumpAndSettle();
    expect(find.text('工单通知'), findsOneWidget);
    await tester.tap(find.text('工单通知'));
    await tester.pumpAndSettle();
    expect(result?.value, 'return');
  });

  testWidgets('底部筛选弹层选中背景限制在列表项自己的裁切层内', (tester) async {
    await tester.pumpWidget(
      app(
        Builder(
          builder: (context) => FilledButton(
            onPressed: () => showAppFilterSheet<String>(
              context: context,
              title: '选择收款银行',
              selected: 'bank-b',
              searchable: true,
              searchHint: '搜索银行',
              emptyLabel: '暂无匹配选项',
              options: const [
                AppFilterOption(
                  value: 'bank-a',
                  label: '银行 A',
                  description: 'bank-a',
                ),
                AppFilterOption(
                  value: 'bank-b',
                  label: '银行 B',
                  description: 'bank-b',
                ),
                AppFilterOption(
                  value: 'bank-c',
                  label: '银行 C',
                  description: 'bank-c',
                ),
              ],
            ),
            child: const Text('打开'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('打开'));
    await tester.pumpAndSettle();

    final tile = find.byKey(const ValueKey('app-filter-option-1'));
    final listTile = tester.widget<ListTile>(tile);
    expect(listTile.selected, isTrue);

    final materials = tester.widgetList<Material>(
      find.ancestor(of: tile, matching: find.byType(Material)),
    );
    expect(
      materials.any(
        (material) =>
            material.color == AppColors.primarySoft &&
            material.clipBehavior == Clip.antiAlias,
      ),
      isTrue,
    );
  });

  testWidgets('可搜索筛选弹层键盘弹起时保持在键盘上方', (tester) async {
    tester.view.physicalSize = const Size(360, 796);
    tester.view.devicePixelRatio = 1;
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      tester.view.resetViewInsets();
    });

    await tester.pumpWidget(
      app(
        Builder(
          builder: (context) => FilledButton(
            onPressed: () => showAppFilterSheet<String>(
              context: context,
              title: '消息分类',
              selected: 'all',
              searchable: true,
              searchHint: '搜索分类',
              emptyLabel: '暂无匹配选项',
              options: const [
                AppFilterOption(value: 'all', label: '全部类型'),
                AppFilterOption(value: 'return', label: '工单通知'),
                AppFilterOption(value: 'first', label: '系统公告'),
                AppFilterOption(value: 'borrow', label: '业务通知'),
              ],
            ),
            child: const Text('打开'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('打开'));
    await tester.pumpAndSettle();

    final sheetRect = tester.getRect(find.byType(FractionallySizedBox));
    expect(sheetRect.bottom, lessThanOrEqualTo(496));
    expect(find.byKey(const ValueKey('app-filter-search')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('统一选择字段支持当前值、清除和点击选择', (tester) async {
    var tapped = false;
    var cleared = false;
    await tester.pumpWidget(
      app(
        AppPickerField(
          label: '设备',
          value: 'Drovio S6 · 曼谷',
          hint: '请选择设备',
          icon: Icons.devices_outlined,
          onTap: () => tapped = true,
          onClear: () => cleared = true,
        ),
      ),
    );

    await tester.tap(find.text('Drovio S6 · 曼谷'));
    await tester.tap(find.byIcon(Icons.close));
    expect(tapped, isTrue);
    expect(cleared, isTrue);
  });

  testWidgets('表单字段统一使用外置标签和辅助说明', (tester) async {
    await tester.pumpWidget(
      app(
        AppFormField(
          label: '设备',
          required: true,
          helperText: '设备已锁定',
          child: const SizedBox(
            key: ValueKey('app-form-field-control'),
            height: 48,
          ),
        ),
      ),
    );

    final label = find.text('设备 *', findRichText: true);
    final control = find.byKey(const ValueKey('app-form-field-control'));
    expect(label, findsOneWidget);
    expect(find.text('设备已锁定'), findsOneWidget);
    expect(
      tester.getBottomLeft(label).dy,
      lessThan(tester.getTopLeft(control).dy),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('详情分组卡片和信息行使用统一样式', (tester) async {
    await tester.pumpWidget(
      app(
        AppSectionCard(
          title: '基础信息',
          required: true,
          child: AppInfoRow(label: '设备', value: 'Drovio S6 · 曼谷'),
        ),
      ),
    );

    expect(find.text('基础信息 *', findRichText: true), findsOneWidget);
    expect(find.text('设备'), findsOneWidget);
    expect(find.text('Drovio S6 · 曼谷'), findsOneWidget);
    expect(find.byType(Card), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('扫码遮罩使用取景角标和动态扫描线', (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      app(
        const AppScannerOverlay(scanWindow: Rect.fromLTWH(60, 170, 240, 240)),
      ),
    );

    expect(find.byType(AppScannerOverlay), findsOneWidget);
    expect(find.byType(CustomPaint), findsWidgets);
    await tester.pump(const Duration(milliseconds: 900));
    expect(tester.takeException(), isNull);
  });

  testWidgets('底部弹层标题统一标题层级并支持关闭', (tester) async {
    var closed = false;
    await tester.pumpWidget(
      app(
        AppBottomSheetHeader(
          title: '筛选',
          subtitle: '按状态和资产类型缩小范围',
          onClose: () => closed = true,
        ),
      ),
    );

    expect(find.text('筛选'), findsOneWidget);
    expect(find.text('按状态和资产类型缩小范围'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close));
    expect(closed, isTrue);
  });

  testWidgets('底部弹层标题与内容使用同一水平栅格', (tester) async {
    await tester.pumpWidget(
      app(
        SizedBox(
          height: 560,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppBottomSheetHeader(title: '筛选'),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.xl,
                    AppSpacing.xs,
                    AppSpacing.xl,
                    AppSpacing.xxl,
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text('状态')],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    expect(
      tester.getTopLeft(find.text('状态')).dx,
      closeTo(tester.getTopLeft(find.text('筛选')).dx, 0.1),
    );
  });

  testWidgets('数量输入框使用统一的高对比填充和边框', (tester) async {
    late BuildContext lightContext;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme().light,
        home: Builder(
          builder: (context) {
            lightContext = context;
            return const SizedBox();
          },
        ),
      ),
    );
    final light = appNumberFieldDecoration(lightContext);
    expect(light.filled, isTrue);
    expect(light.fillColor, AppColors.surfaceMuted);
    expect(
      (light.enabledBorder! as OutlineInputBorder).borderSide.color,
      AppColors.divider,
    );
    expect(
      (light.focusedBorder! as OutlineInputBorder).borderSide.color,
      AppColors.primary,
    );

    late BuildContext darkContext;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme().dark,
        home: Builder(
          builder: (context) {
            darkContext = context;
            return const SizedBox();
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    final dark = appNumberFieldDecoration(darkContext);
    expect(dark.filled, isTrue);
    expect(dark.fillColor, isNot(light.fillColor));
    expect(
      (dark.enabledBorder! as OutlineInputBorder).borderSide.color,
      isNot(AppColors.divider),
    );
  });
}

void _noop() {}

void _noopString(String _) {}
