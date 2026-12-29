import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/contracts/order/order_models.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/time/bangkok_time.dart';
import 'package:partner/core/utils/money_format.dart';
import 'package:partner/core/utils/volume_format.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/common/presentation/partner_labels.dart';
import 'package:partner/features/common/presentation/date_range_filter_button.dart';
import 'package:partner/features/order/application/order_list_cubit.dart';
import 'package:partner/features/order/application/order_list_state.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key, this.deviceSn, this.initialDate, this.cubit});

  final String? deviceSn;
  final String? initialDate;
  final OrderListCubit? cubit;

  @override
  Widget build(BuildContext context) {
    final provided = cubit;
    if (provided != null) {
      return BlocProvider.value(
        value: provided,
        child: _OrdersView(initialKeyword: deviceSn),
      );
    }
    return BlocProvider(
      create: (_) =>
          getIt<OrderListCubit>()
            ..init(deviceSn: deviceSn, initialDate: initialDate),
      child: _OrdersView(initialKeyword: deviceSn),
    );
  }
}

class _OrdersView extends StatefulWidget {
  const _OrdersView({this.initialKeyword});

  final String? initialKeyword;

  @override
  State<_OrdersView> createState() => _OrdersViewState();
}

class _OrdersViewState extends State<_OrdersView> {
  late final TextEditingController _deviceController;

  @override
  void initState() {
    super.initState();
    _deviceController = TextEditingController(
      text: widget.initialKeyword ?? '',
    );
  }

  @override
  void dispose() {
    _deviceController.dispose();
    super.dispose();
  }

  Future<void> _scanDeviceCode() async {
    final code = await context.push<String>('/scan');
    if (!mounted) return;
    final value = code?.trim();
    if (value == null || value.isEmpty) return;
    _deviceController
      ..text = value
      ..selection = TextSelection.collapsed(offset: value.length);
    setState(() {});
    await context.read<OrderListCubit>().setKeyword(value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.orders)),
      body: Column(
        children: [
          BlocBuilder<OrderListCubit, OrderListState>(
            buildWhen: (prev, next) =>
                prev.keyword != next.keyword ||
                prev.preset != next.preset ||
                prev.startDate != next.startDate ||
                prev.endDate != next.endDate,
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.md,
                  AppSpacing.lg,
                  AppSpacing.sm,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        key: const ValueKey('order-device-search'),
                        controller: _deviceController,
                        textInputAction: TextInputAction.search,
                        onChanged: (_) => setState(() {}),
                        onSubmitted: (value) =>
                            context.read<OrderListCubit>().setKeyword(value),
                        decoration: InputDecoration(
                          hintText: l10n.deviceSearchHint,
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (_deviceController.text.isNotEmpty)
                                IconButton(
                                  icon: const Icon(Icons.clear),
                                  onPressed: () {
                                    _deviceController.clear();
                                    setState(() {});
                                    context.read<OrderListCubit>().setKeyword(
                                      '',
                                    );
                                  },
                                ),
                              IconButton(
                                tooltip: l10n.scan,
                                icon: const Icon(Icons.qr_code_scanner),
                                onPressed: _scanDeviceCode,
                              ),
                            ],
                          ),
                          suffixIconConstraints: const BoxConstraints(
                            minHeight: 48,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 150),
                      child: DateRangeFilterButton(
                        preset: state.preset,
                        startDate: state.startDate,
                        endDate: state.endDate,
                        onChanged: (selection) =>
                            context.read<OrderListCubit>().setPreset(
                              selection.preset,
                              customStart: selection.customStart,
                              customEnd: selection.customEnd,
                            ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          Expanded(
            child: BlocBuilder<OrderListCubit, OrderListState>(
              builder: (context, state) => AppPagedListView<PartnerOrderDto>(
                items: state.items,
                total: state.total,
                loading: state.loading,
                loadingMore: state.loadingMore,
                error: state.error,
                onRefresh: () => context.read<OrderListCubit>().refresh(),
                onLoadMore: () => context.read<OrderListCubit>().loadMore(),
                itemBuilder: (context, order) => _OrderCard(order: order),
                emptyIcon: Icons.receipt_long_outlined,
                emptyTitle: l10n.noOrders,
                loadFailedLabel: l10n.loadFailed,
                tryAgainLabel: l10n.tryAgain,
                retryLabel: l10n.retry,
                allLoadedLabel: l10n.noMore,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order});

  final PartnerOrderDto order;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    order.deviceName.isEmpty
                        ? order.deviceSn
                        : order.deviceName,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  formatBaht(order.profitAmountCents),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              '${order.deviceSn} · ${waterTypeLabel(l10n, order.waterType)} · ${formatVolumeMl(order.actualVolumeMl)}',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                Expanded(
                  child: Text(
                    order.orderNo,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textTertiary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  formatBangkokDateTimeString(order.completedAt),
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
