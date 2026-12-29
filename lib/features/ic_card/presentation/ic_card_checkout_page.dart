import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/native/payment_gateway.dart';
import 'package:partner/core/utils/money_format.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/contracts/ic_card/ic_card_models.dart';
import 'package:partner/features/common/presentation/partner_labels.dart';
import 'package:partner/features/ic_card/application/ic_card_checkout_cubit.dart';
import 'package:partner/features/ic_card/presentation/ic_card_payment_result_page.dart';
import 'package:partner/l10n/generated/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

class ICCardCheckoutPage extends StatelessWidget {
  const ICCardCheckoutPage({
    super.key,
    required this.cardNo,
    required this.amountCents,
    this.cubit,
    this.paymentGateway,
  });

  final String cardNo;
  final int amountCents;
  final ICCardCheckoutCubit? cubit;
  final PaymentGateway? paymentGateway;

  @override
  Widget build(BuildContext context) {
    final provided = cubit;
    if (provided != null) {
      return BlocProvider.value(
        value: provided,
        child: _CheckoutView(paymentGateway: paymentGateway),
      );
    }
    return BlocProvider(
      create: (_) =>
          getIt<ICCardCheckoutCubit>()
            ..init(cardNo: cardNo, amountCents: amountCents),
      child: _CheckoutView(paymentGateway: paymentGateway),
    );
  }
}

class _CheckoutView extends StatefulWidget {
  const _CheckoutView({this.paymentGateway});

  final PaymentGateway? paymentGateway;

  @override
  State<_CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<_CheckoutView>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!mounted) return;
    final cubit = context.read<ICCardCheckoutCubit>();
    if (state == AppLifecycleState.paused) {
      cubit.pausePolling();
      return;
    }
    if (state != AppLifecycleState.resumed) return;
    unawaited(cubit.checkCard());
    if (cubit.state.order != null &&
        cubit.state.status == CheckoutStatus.pending) {
      cubit.syncPayment();
      cubit.beginPolling();
    }
    cubit.refreshCountdown();
  }

  Future<void> _pay(BuildContext context) async {
    final cubit = context.read<ICCardCheckoutCubit>();
    final order = await cubit.createOrder();
    if (!context.mounted) return;
    if (order == null) {
      final l10n = AppLocalizations.of(context);
      final maxCents = cubit.state.errorMaxCents;
      final message = switch (cubit.state.error) {
        'checkoutSelectChannel' => l10n.checkoutSelectChannel,
        'PAYMENT_CHANNEL_UNAVAILABLE' => l10n.checkoutChannelUnavailable,
        'PAYMENT_CHANNEL_ERROR' => l10n.checkoutChannelError,
        'ICCARD_DISABLED' => l10n.icCardCannotRecharge,
        'ICCARD_AMOUNT_INVALID' when maxCents != null => l10n.icCardOverLimit(
          formatBaht(maxCents),
        ),
        _ => l10n.unknownError,
      };
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
      return;
    }
    await _continuePayment(context, order);
  }

  Future<void> _continuePayment(
    BuildContext context,
    RechargeOrderDto order,
  ) async {
    final cubit = context.read<ICCardCheckoutCubit>();
    final session = order.paymentSession;
    if (session != null && session.isUsable) {
      final gateway = widget.paymentGateway ?? getIt<PaymentGateway>();
      final locale = Localizations.localeOf(context);
      final language = locale.scriptCode == 'Hans'
          ? 'zh-Hans'
          : locale.languageCode;
      try {
        final outcome = await gateway.pay(
          PaymentSessionRequest(
            paymentIntentId: session.paymentIntentId,
            clientSecret: session.clientSecret,
            amount: session.amount,
            currency: session.currency,
            countryCode: session.countryCode,
            paymentMethods: session.paymentMethods,
            language: language,
          ),
        );
        if (!context.mounted) return;
        if (outcome == PaymentOutcome.cancelled) {
          cubit.restartPayment();
          return;
        }
        await cubit.syncPayment();
        if (context.mounted && cubit.state.status == CheckoutStatus.pending) {
          cubit.beginPolling();
        }
      } on Object {
        if (!context.mounted) return;
        cubit.restartPayment();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).checkoutChannelError),
          ),
        );
      }
      return;
    }

    if (order.payUrl.isNotEmpty) {
      final launched = await _openPayUrl(order.payUrl);
      if (!context.mounted) return;
      if (!launched) {
        cubit.restartPayment();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).checkoutChannelError),
          ),
        );
        return;
      }
      await cubit.syncPayment();
      if (context.mounted && cubit.state.status == CheckoutStatus.pending) {
        cubit.beginPolling();
      }
      return;
    }

    await cubit.syncPayment();
  }

  Future<bool> _openPayUrl(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return false;
    // 本地 mock 渠道不打开外部应用，仍进入自动轮询，联调时由 mock 接口推进支付状态。
    if (uri.scheme == 'mock') return true;
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } on Object {
      // 拉起支付页失败时保留当前订单，用户可稍后重新发起或刷新状态
      return false;
    }
  }

  Future<void> _redirectToResult(
    BuildContext context,
    ICCardCheckoutState state,
  ) async {
    final paid = state.status == CheckoutStatus.paid;
    final orderNo = state.order?.orderNo ?? '';
    final paymentMethod = state.order?.paymentMethod ?? state.channel ?? '';
    final paidAt = state.order?.paidAt ?? '';
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      final query = Uri(
        queryParameters: {
          'card': state.cardNo,
          'amount': '${state.amountCents}',
          'order': orderNo,
          'channel': paymentMethod,
          'paid_at': paidAt,
          'paid': paid ? '1' : '0',
        },
      ).query;
      context.pushReplacement('/ic-card/result?$query');
      return;
    }
    if (!context.mounted) return;
    await Navigator.of(context).pushReplacement(
      MaterialPageRoute<bool>(
        builder: (_) => ICCardPaymentResultPage(
          cardNo: state.cardNo,
          amountCents: state.amountCents,
          orderNo: orderNo,
          paymentMethod: paymentMethod,
          paidAt: paidAt,
          paid: paid,
        ),
      ),
    );
  }

  String _formatCountdown(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final remain = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$remain';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocListener<ICCardCheckoutCubit, ICCardCheckoutState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          (current.status == CheckoutStatus.timeout ||
              current.status == CheckoutStatus.paid ||
              current.status == CheckoutStatus.failed),
      listener: (context, state) {
        if (state.status == CheckoutStatus.paid ||
            state.status == CheckoutStatus.failed) {
          unawaited(_redirectToResult(context, state));
        } else if (context.canPop()) {
          context.pop(false);
        } else {
          context.go('/ic-card');
        }
      },
      child: BlocBuilder<ICCardCheckoutCubit, ICCardCheckoutState>(
        builder: (context, state) {
          final hasChannel =
              state.channel != null && state.channels.contains(state.channel);
          return Scaffold(
            appBar: AppBar(title: Text(l10n.checkoutTitle)),
            body: ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                AppSectionCard(
                  child: Column(
                    children: [
                      AppInfoRow(label: l10n.icCardNo, value: state.cardNo),
                      AppInfoRow(
                        label: l10n.icCardRechargeAmount,
                        value: formatBaht(state.amountCents),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                if (state.cardDisabled) ...[
                  AppSectionCard(
                    child: Column(
                      children: [
                        const Icon(
                          Icons.block,
                          size: 40,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          l10n.icCardCannotRecharge,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  AppPrimaryButton(
                    label: l10n.checkoutReturnToQuery,
                    onPressed: () => context.canPop()
                        ? context.pop(false)
                        : context.go('/ic-card'),
                  ),
                ] else ...[
                  const SizedBox(height: AppSpacing.lg),
                  if (state.status == CheckoutStatus.pending ||
                      state.status == CheckoutStatus.idle) ...[
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            l10n.checkoutCountdown,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                        Text(
                          _formatCountdown(state.remainingSeconds),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg),
                  ],
                  if (state.status == CheckoutStatus.idle) ...[
                    Text(
                      l10n.checkoutChannel,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    if (state.loadingChannels)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(AppSpacing.md),
                          child: CircularProgressIndicator(),
                        ),
                      )
                    else if (state.channels.isEmpty)
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              state.channelsError == null
                                  ? l10n.checkoutChannelUnavailable
                                  : l10n.checkoutChannelError,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () => context
                                .read<ICCardCheckoutCubit>()
                                .loadChannels(),
                            child: Text(l10n.retry),
                          ),
                        ],
                      )
                    else
                      AppFilterChips<String>(
                        selected: state.channel ?? '',
                        items: state.channels
                            .map(
                              (method) => AppFilterItem(
                                value: method,
                                label: rechargeChannelLabel(l10n, method),
                              ),
                            )
                            .toList(growable: false),
                        onChanged: (value) => context
                            .read<ICCardCheckoutCubit>()
                            .setChannel(value),
                      ),
                    const SizedBox(height: AppSpacing.xl),
                    AppPrimaryButton(
                      label: l10n.checkoutConfirmPay,
                      loading: state.submitting,
                      onPressed:
                          state.submitting ||
                              state.channels.isEmpty ||
                              !hasChannel
                          ? null
                          : () => _pay(context),
                    ),
                  ] else if (state.status == CheckoutStatus.pending) ...[
                    AppSectionCard(
                      child: Row(
                        children: [
                          const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Text(
                              l10n.checkoutWaitingResult,
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ] else ...[
                    _ResultCard(status: state.status),
                    const SizedBox(height: AppSpacing.xl),
                    AppPrimaryButton(
                      label: l10n.back,
                      onPressed: () => Navigator.of(
                        context,
                      ).pop(state.status == CheckoutStatus.paid),
                    ),
                  ],
                  if (state.error == 'checkoutSelectChannel')
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.md),
                      child: Text(
                        l10n.checkoutSelectChannel,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.error,
                        ),
                      ),
                    ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.status});

  final CheckoutStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (label, color, icon) = switch (status) {
      CheckoutStatus.paid => (
        l10n.checkoutSuccess,
        AppColors.success,
        Icons.check_circle_outline,
      ),
      CheckoutStatus.timeout => (
        l10n.checkoutTimeout,
        AppColors.textSecondary,
        Icons.timer_off_outlined,
      ),
      _ => (l10n.checkoutFailed, AppColors.error, Icons.error_outline),
    };
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        children: [
          Icon(icon, size: 40, color: color),
          const SizedBox(height: AppSpacing.sm),
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
