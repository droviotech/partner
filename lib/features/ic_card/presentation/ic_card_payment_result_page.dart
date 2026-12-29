import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/time/bangkok_time.dart';
import 'package:partner/core/utils/money_format.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/common/presentation/partner_labels.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class ICCardPaymentResultPage extends StatelessWidget {
  const ICCardPaymentResultPage({
    super.key,
    required this.cardNo,
    required this.amountCents,
    required this.orderNo,
    required this.paymentMethod,
    required this.paidAt,
    required this.paid,
  });

  final String cardNo;
  final int amountCents;
  final String orderNo;
  final String paymentMethod;
  final String paidAt;
  final bool paid;

  void _back(BuildContext context) {
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      context.pop(paid);
    } else {
      Navigator.of(context).pop(paid);
    }
  }

  void _retry(BuildContext context) {
    final router = GoRouter.maybeOf(context);
    if (router == null) {
      _back(context);
      return;
    }
    final target = Uri(
      path: '/ic-card/checkout',
      queryParameters: {'card': cardNo, 'amount': '$amountCents'},
    ).toString();
    context.pushReplacement(target);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final color = paid ? AppColors.success : AppColors.error;
    final channelLabel = rechargeChannelLabel(l10n, paymentMethod);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.checkoutResultTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          AppSectionCard(
            contentPadding: const EdgeInsets.fromLTRB(14, 24, 14, 14),
            child: Column(
              children: [
                Icon(
                  paid ? Icons.check_circle_outline : Icons.error_outline,
                  size: 48,
                  color: color,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  paid ? l10n.checkoutSuccess : l10n.checkoutFailed,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
                if (!paid) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    l10n.checkoutPayFailedHint,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.xl),
                AppInfoRow(label: l10n.icCardNo, value: cardNo),
                AppInfoRow(
                  label: l10n.icCardRechargeAmount,
                  value: formatBaht(amountCents),
                ),
                AppInfoRow(
                  label: l10n.checkoutChannel,
                  value: channelLabel.isEmpty ? '-' : channelLabel,
                ),
                AppInfoRow(
                  label: l10n.checkoutPaidAt,
                  value: formatBangkokDateTimeString(paidAt),
                ),
                if (orderNo.isNotEmpty)
                  AppInfoRow(label: l10n.orderNo, value: orderNo),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          if (!paid) ...[
            AppPrimaryButton(
              key: const ValueKey('checkout-result-retry'),
              label: l10n.checkoutRetry,
              onPressed: () => _retry(context),
            ),
            const SizedBox(height: AppSpacing.sm),
            TextButton(
              onPressed: () => _back(context),
              child: Text(l10n.checkoutReturnToQuery),
            ),
          ] else
            AppPrimaryButton(label: l10n.back, onPressed: () => _back(context)),
        ],
      ),
    );
  }
}
