import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/i18n/app_locale_provider.dart';
import 'package:partner/core/i18n/locale_provider.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/auth/application/auth_cubit.dart';
import 'package:partner/features/common/presentation/partner_labels.dart';
import 'package:partner/features/payout/application/payout_account_cubit.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, this.payoutCubit});

  final PayoutAccountCubit? payoutCubit;

  @override
  Widget build(BuildContext context) {
    final provided = payoutCubit;
    if (provided != null) {
      return BlocProvider.value(value: provided, child: const _ProfileView());
    }
    return BlocProvider(
      create: (_) => getIt<PayoutAccountCubit>()..load(),
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  Future<void> _logout(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.logoutConfirmTitle),
        content: Text(l10n.logoutConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.confirm),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      await context.read<AuthCubit>().logout();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final profile = context.watch<AuthCubit>().state.profile;
    final type = profile?.type.name;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.myProfile)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          AppSectionCard(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: AppColors.primarySoft,
                  child: Text(
                    (profile?.name.isNotEmpty ?? false)
                        ? profile!.name.characters.first
                        : '?',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile?.name ?? '',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Row(
                        children: [
                          AppStatusChip(
                            label: partnerTypeLabel(l10n, type),
                            tone: partnerTypeTone(type),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Text(
                            profile?.code ?? '',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      if ((profile?.phone ?? '').isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          profile!.phone,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          _PayoutSummaryCard(
            onTap: () async {
              await context.push('/payout-account');
              if (!context.mounted) return;
              // 收款账户保存后返回「我的」需要同步摘要卡片
              await context.read<PayoutAccountCubit>().load();
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          Card(
            margin: EdgeInsets.zero,
            elevation: 0,
            child: const _LanguageTile(),
          ),
          const SizedBox(height: AppSpacing.lg),
          Card(
            margin: EdgeInsets.zero,
            elevation: 0,
            child: Column(
              children: [
                _MenuItem(
                  icon: Icons.receipt_long_outlined,
                  label: l10n.orders,
                  onTap: () => context.push('/orders'),
                ),
                _MenuItem(
                  icon: Icons.account_balance_wallet_outlined,
                  label: l10n.profitOrders,
                  onTap: () => context.push('/profit'),
                ),
                if (profile?.isOwner ?? false)
                  _MenuItem(
                    icon: Icons.history,
                    label: l10n.menuRepair,
                    onTap: () => context.push('/repair'),
                  ),
                _MenuItem(
                  icon: Icons.payments_outlined,
                  label: l10n.withdrawalRecords,
                  onTap: () => context.push('/withdrawals'),
                ),
                _MenuItem(
                  icon: Icons.credit_card_outlined,
                  label: l10n.menuIcCard,
                  onTap: () => context.push('/ic-card'),
                ),
                _MenuItem(
                  icon: Icons.receipt_long_outlined,
                  label: l10n.menuRechargeRecords,
                  onTap: () => context.push('/ic-card/recharges'),
                ),
                _MenuItem(
                  icon: Icons.lock_outline,
                  label: l10n.changePassword,
                  onTap: () => context.push('/change-password'),
                ),
                _MenuItem(
                  icon: Icons.logout,
                  label: l10n.logout,
                  danger: true,
                  onTap: () => _logout(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 收款账户卡片上已由验证 / 激活状态标签表达的就绪阻塞项，不在卡片下方重复展示
const _chipCoveredPayoutBlockers = <String>{
  'payout_pending_verification',
  'payout_verification_failed',
  'payout_inactive',
};

class _PayoutSummaryCard extends StatefulWidget {
  const _PayoutSummaryCard({required this.onTap});

  final VoidCallback onTap;

  @override
  State<_PayoutSummaryCard> createState() => _PayoutSummaryCardState();
}

class _PayoutSummaryCardState extends State<_PayoutSummaryCard> {
  Locale? _locale;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final locale = Localizations.localeOf(context);
    if (_locale != null && _locale != locale) {
      // 切换语言后按新语言重新获取收款账户与银行字典
      context.read<PayoutAccountCubit>().load();
    }
    _locale = locale;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocBuilder<PayoutAccountCubit, PayoutAccountState>(
      builder: (context, state) {
        final account = state.account;
        final blockers = (state.readiness?.blockers ?? const <String>[])
            .where((code) => !_chipCoveredPayoutBlockers.contains(code))
            .toList(growable: false);
        return InkWell(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          onTap: widget.onTap,
          child: AppSectionCard(
            title: l10n.payoutAccountTitle,
            trailing: const Icon(Icons.chevron_right, size: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (state.loading && account == null)
                  const LinearProgressIndicator()
                else if (account == null)
                  Text(
                    l10n.payoutNotRegistered,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  )
                else if (!account.registered)
                  Text(
                    l10n.payoutNotRegistered,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  )
                else ...[
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${payoutBankName(state.banks, account.bankCode, account.bankName)} · ••••${account.accountLast4}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      AppStatusChip(
                        label: account.verifyStatus == 'verified'
                            ? l10n.payoutVerifyVerified
                            : account.verifyStatus == 'failed'
                            ? l10n.payoutVerifyFailed
                            : l10n.payoutVerifyPending,
                        tone: account.verifyStatus == 'verified'
                            ? AppStatusTone.success
                            : account.verifyStatus == 'failed'
                            ? AppStatusTone.danger
                            : AppStatusTone.warning,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      AppStatusChip(
                        label: account.providerActive
                            ? l10n.payoutProviderActive
                            : l10n.payoutProviderInactive,
                        tone: account.providerActive
                            ? AppStatusTone.success
                            : AppStatusTone.warning,
                      ),
                    ],
                  ),
                  if (blockers.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      payoutBlockersText(l10n, blockers),
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.warning,
                      ),
                    ),
                  ],
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.danger = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final color = danger ? AppColors.error : AppColors.textPrimary;
    return ListTile(
      leading: Icon(icon, color: color, size: 20),
      title: Text(label, style: TextStyle(color: color, fontSize: 14)),
      trailing: const Icon(
        Icons.chevron_right,
        size: 18,
        color: AppColors.textTertiary,
      ),
      onTap: onTap,
    );
  }
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile();

  @override
  Widget build(BuildContext context) {
    if (!getIt.isRegistered<LocaleProvider>()) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final provider = getIt<LocaleProvider>();
    final current = provider.currentLocale.languageCode == 'zh'
        ? '中文'
        : 'ภาษาไทย';
    return ListTile(
      leading: const Icon(Icons.translate, size: 20),
      title: Text(l10n.language, style: const TextStyle(fontSize: 14)),
      subtitle: Text(current),
      trailing: const Icon(
        Icons.chevron_right,
        size: 18,
        color: AppColors.textTertiary,
      ),
      onTap: () => _showLanguageSheet(context, provider),
    );
  }

  Future<void> _showLanguageSheet(
    BuildContext context,
    LocaleProvider provider,
  ) async {
    final l10n = AppLocalizations.of(context);
    final isZh = provider.currentLocale.languageCode == 'zh';
    final selected = await showModalBottomSheet<Locale>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                l10n.selectLanguage,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            ListTile(
              leading: isZh
                  ? const Icon(Icons.check, color: AppColors.primary)
                  : const SizedBox(width: 24),
              title: const Text('中文'),
              onTap: () => Navigator.pop(
                context,
                const Locale.fromSubtags(
                  languageCode: 'zh',
                  scriptCode: 'Hans',
                ),
              ),
            ),
            ListTile(
              leading: !isZh
                  ? const Icon(Icons.check, color: AppColors.primary)
                  : const SizedBox(width: 24),
              title: const Text('ภาษาไทย'),
              onTap: () => Navigator.pop(context, const Locale('th')),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (selected == null) return;
    if (provider is AppLocaleProvider) {
      await provider.setLanguage(selected);
    }
  }
}
