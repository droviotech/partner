import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/contracts/ic_card/ic_card_models.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/design/app_text_styles.dart';
import 'package:partner/core/routing/app_route_observer.dart';
import 'package:partner/core/time/bangkok_time.dart';
import 'package:partner/core/utils/money_format.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/ic_card/application/ic_card_cubit.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

/// 合作端 IC 卡查询只返回最近 10 条台账（后端 PartnerCard 固定取 10 条）
const _recentLedgerLimit = 10;

class ICCardPage extends StatelessWidget {
  const ICCardPage({super.key, this.cubit});

  final ICCardCubit? cubit;

  @override
  Widget build(BuildContext context) {
    final provided = cubit;
    if (provided != null) {
      return BlocProvider.value(value: provided, child: const _ICCardView());
    }
    return BlocProvider(
      create: (_) => getIt<ICCardCubit>(),
      child: const _ICCardView(),
    );
  }
}

class _ICCardView extends StatefulWidget {
  const _ICCardView();

  @override
  State<_ICCardView> createState() => _ICCardViewState();
}

class _ICCardViewState extends State<_ICCardView> with RouteAware {
  final _cardController = TextEditingController();
  final _customAmountController = TextEditingController();
  int? _selectedAmountCents;
  String? _inputError;
  ModalRoute<dynamic>? _route;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route == _route) return;
    if (_route != null) appRouteObserver.unsubscribe(this);
    _route = route;
    if (route != null) appRouteObserver.subscribe(this, route);
  }

  @override
  void dispose() {
    appRouteObserver.unsubscribe(this);
    _cardController.dispose();
    _customAmountController.dispose();
    super.dispose();
  }

  @override
  void didPopNext() {
    // 收银台会 pushReplacement 到结果页，原收银台路由的返回值会丢失；
    // 结果页关闭、查询页重新露出时，按当前卡号重新拉取余额与流水。
    final cardNo = context.read<ICCardCubit>().state.card?.cardNo;
    if (cardNo == null || cardNo.isEmpty) return;
    unawaited(context.read<ICCardCubit>().query(cardNo));
  }

  void _query() {
    final l10n = AppLocalizations.of(context);
    final cardNo = _cardController.text.trim();
    final cubit = context.read<ICCardCubit>();
    if (cardNo.isEmpty) {
      setState(() => _inputError = l10n.icCardNoRequired);
      cubit.clear();
      return;
    }
    if (!RegExp(r'^\d{9}$').hasMatch(cardNo)) {
      setState(() => _inputError = l10n.icCardInvalid);
      cubit.clear();
      return;
    }
    setState(() => _inputError = null);
    cubit.query(cardNo);
  }

  int? get _amountCents {
    if (_selectedAmountCents != null) return _selectedAmountCents;
    return parseBahtToCents(_customAmountController.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.icCardQuery)),
      body: BlocBuilder<ICCardCubit, ICCardState>(
        builder: (context, state) {
          final card = state.card;
          final amount = _amountCents;
          final maxCents = card?.maxRechargeCents ?? 1000000;
          final overLimit = amount != null && amount > maxCents;
          final canRecharge = amount != null && amount > 0 && !overLimit;
          return ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _cardController,
                      style: AppTextStyles.searchText,
                      keyboardType: TextInputType.number,
                      maxLength: 9,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      onChanged: (_) {
                        if (_inputError != null) {
                          setState(() => _inputError = null);
                        }
                      },
                      onSubmitted: (_) => _query(),
                      decoration: InputDecoration(
                        hintText: l10n.icCardHint,
                        hintStyle: AppTextStyles.searchHint,
                        counterText: '',
                        errorText: _inputError,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    height: 48,
                    child: FilledButton(
                      onPressed: _query,
                      child: Text(l10n.icCardQueryAction),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              if (state.loading)
                const Padding(
                  padding: EdgeInsets.all(AppSpacing.xl),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (state.error != null)
                AppEmptyState(
                  icon: Icons.search_off_outlined,
                  title: state.error == 'ICCARD_NOT_FOUND'
                      ? l10n.icCardNotFound
                      : l10n.loadFailed,
                )
              else if (card != null) ...[
                _CardSummary(card: card),
                if (!card.canRecharge) ...[
                  const SizedBox(height: AppSpacing.lg),
                  AppSectionCard(
                    child: Text(
                      l10n.icCardCannotRecharge,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
                if (card.canRecharge) ...[
                  const SizedBox(height: AppSpacing.lg),
                  AppSectionCard(
                    title: l10n.icCardRecharge,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AppFilterChips<int>(
                          selected: _selectedAmountCents ?? -1,
                          items: const [
                            AppFilterItem(value: 10000, label: '฿100'),
                            AppFilterItem(value: 20000, label: '฿200'),
                            AppFilterItem(value: 50000, label: '฿500'),
                            AppFilterItem(value: 100000, label: '฿1,000'),
                          ],
                          onChanged: (value) {
                            final amountText = (value ~/ 100).toString();
                            setState(() {
                              _selectedAmountCents = value;
                              _customAmountController.value = TextEditingValue(
                                text: amountText,
                                selection: TextSelection.collapsed(
                                  offset: amountText.length,
                                ),
                              );
                            });
                          },
                        ),
                        const SizedBox(height: AppSpacing.md),
                        AppFormField(
                          label: l10n.icCardCustomAmount,
                          child: TextField(
                            controller: _customAmountController,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            onChanged: (_) =>
                                setState(() => _selectedAmountCents = null),
                            decoration: const InputDecoration(hintText: '฿'),
                          ),
                        ),
                        if (overLimit) ...[
                          Padding(
                            padding: const EdgeInsets.only(top: AppSpacing.xs),
                            child: Text(
                              l10n.icCardOverLimit(formatBaht(maxCents)),
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.error,
                              ),
                            ),
                          ),
                        ],
                        if (amount != null && amount > 0) ...[
                          const SizedBox(height: AppSpacing.md),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  l10n.icCardEstimatedBalance,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ),
                              Text(
                                formatBaht(card.balanceCents + amount),
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ],
                        const SizedBox(height: AppSpacing.md),
                        AppPrimaryButton(
                          label: l10n.icCardRechargeNow,
                          onPressed: canRecharge
                              ? () {
                                  context.push<void>(
                                    '/ic-card/checkout?card=${card.cardNo}&amount=$amount',
                                  );
                                }
                              : null,
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                AppSectionCard(
                  title: l10n.icCardRecentLedgers('$_recentLedgerLimit'),
                  child: card.recentLedgers.isEmpty
                      ? Text(
                          l10n.noData,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        )
                      : Column(
                          children: card.recentLedgers
                              .map((ledger) => _LedgerRow(ledger: ledger))
                              .toList(growable: false),
                        ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _CardSummary extends StatelessWidget {
  const _CardSummary({required this.card});

  final ICCardDto card;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  card.cardNo,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              AppStatusChip(
                label: card.status == 'pending_match'
                    ? l10n.icCardPendingMatch
                    : card.canRecharge
                    ? l10n.icCardNormal
                    : l10n.icCardDisabled,
                tone: card.status == 'pending_match'
                    ? AppStatusTone.warning
                    : card.canRecharge
                    ? AppStatusTone.success
                    : AppStatusTone.neutral,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            l10n.icCardBalance,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            formatBaht(card.balanceCents),
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: card.balanceCents < 0
                  ? AppColors.error
                  : AppColors.textPrimary,
            ),
          ),
          if (card.balanceCents < 0) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              l10n.icCardNegativeHint,
              style: const TextStyle(fontSize: 12, color: AppColors.error),
            ),
          ],
        ],
      ),
    );
  }
}

class _LedgerRow extends StatelessWidget {
  const _LedgerRow({required this.ledger});

  final ICCardLedgerDto ledger;

  (String, AppStatusTone) _typePresentation(AppLocalizations l10n) {
    return switch (ledger.type) {
      'consume' => (l10n.icCardLedgerTypeConsume, AppStatusTone.purple),
      'recharge' => (l10n.icCardLedgerTypeRecharge, AppStatusTone.info),
      'issue' => (l10n.icCardLedgerTypeIssue, AppStatusTone.success),
      'match' => (l10n.icCardLedgerTypeMatch, AppStatusTone.info),
      'deduct' => (l10n.icCardLedgerTypeDeduct, AppStatusTone.warning),
      'refund' => (l10n.icCardLedgerTypeRefund, AppStatusTone.success),
      'reverse' => (l10n.icCardLedgerTypeReverse, AppStatusTone.danger),
      'disable' => (l10n.icCardLedgerTypeDisable, AppStatusTone.neutral),
      'enable' => (l10n.icCardLedgerTypeEnable, AppStatusTone.success),
      _ => (l10n.icCardLedgerTypeSystem, AppStatusTone.neutral),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (typeLabel, typeTone) = _typePresentation(l10n);
    final time = formatBangkokDateTimeString(ledger.occurredAt);
    final remark = ledger.remark.trim();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    AppStatusChip(label: typeLabel, tone: typeTone),
                    if (remark.isNotEmpty) ...[
                      const SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: Text(
                          remark,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${ledger.amountCents > 0 ? '+' : ''}${formatBaht(ledger.amountCents)}',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: ledger.amountCents < 0
                      ? AppColors.error
                      : AppColors.success,
                ),
              ),
              Text(
                '${l10n.icCardLedgerBalance} ${formatBaht(ledger.balanceCents)}',
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
