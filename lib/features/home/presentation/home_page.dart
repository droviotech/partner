import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/contracts/home/home_models.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/utils/money_format.dart';
import 'package:partner/core/utils/volume_format.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/auth/application/auth_cubit.dart';
import 'package:partner/features/home/application/home_cubit.dart';
import 'package:partner/features/home/application/home_state.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, this.cubit});

  final HomeCubit? cubit;

  @override
  Widget build(BuildContext context) {
    final provided = cubit;
    if (provided != null) {
      return BlocProvider.value(value: provided, child: const _HomeView());
    }
    return BlocProvider(
      create: (_) => getIt<HomeCubit>()..load(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.home)),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) => AppAsyncView<PartnerHomeDto>(
          value: state.data,
          loading: state.loading,
          error: state.error,
          onRetry: () => context.read<HomeCubit>().load(force: true),
          loadFailedTitle: l10n.loadFailed,
          tryAgainLabel: l10n.tryAgain,
          retryLabel: l10n.retry,
          builder: (context, data) => RefreshIndicator(
            onRefresh: () => context.read<HomeCubit>().refresh(),
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _TodayCard(
                        label: l10n.homeTodayIncome,
                        value: formatBaht(data.todayIncomeCents),
                        color: AppColors.primary,
                        background: AppColors.primarySoft,
                        onTap: () => context.push('/orders'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: _TodayCard(
                        label: l10n.homeTodayWater,
                        value: formatVolumeMl(data.todayWaterMl),
                        color: AppColors.info,
                        background: AppColors.infoSoft,
                        onTap: () => context.push('/orders'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: _SummaryCard(
                        label: l10n.homeSettling,
                        cents: data.settlingCents,
                        color: AppColors.warning,
                        background: AppColors.warningSoft,
                        onTap: () => context.push('/profit'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: _SummaryCard(
                        label: l10n.homeWithdrawable,
                        cents: data.appliableCents,
                        color: AppColors.primary,
                        background: AppColors.primarySoft,
                        onTap: () => context.push('/profit'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: _SummaryCard(
                        label: l10n.homeSettled,
                        cents: data.settledCents,
                        color: AppColors.success,
                        background: AppColors.successSoft,
                        onTap: () => context.push('/profit'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                AppSectionCard(
                  title: l10n.homeDevices,
                  child: Row(
                    children: [
                      Expanded(
                        child: _StatTile(
                          label: l10n.homeDevices,
                          value: '${data.deviceCount}',
                        ),
                      ),
                      Expanded(
                        child: _StatTile(
                          label: l10n.homeMonthOrders,
                          value: '${data.monthOrderCount}',
                        ),
                      ),
                      Expanded(
                        child: _StatTile(
                          label: l10n.homeMaintenance,
                          value: '${data.maintenanceCount}',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppSectionCard(child: _QuickEntries(data: data)),
                const SizedBox(height: AppSpacing.xl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TodayCard extends StatelessWidget {
  const _TodayCard({
    required this.label,
    required this.value,
    required this.color,
    required this.background,
    required this.onTap,
  });

  final String label;
  final String value;
  final Color color;
  final Color background;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: AppSpacing.xs),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.label,
    required this.cents,
    required this.color,
    required this.background,
    required this.onTap,
  });

  final String label;
  final int cents;
  final Color color;
  final Color background;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(fontSize: 11, color: color),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: AppSpacing.xs),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                formatBaht(cents),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: cents < 0 ? AppColors.error : color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
        ),
      ],
    );
  }
}

class _QuickEntries extends StatelessWidget {
  const _QuickEntries({required this.data});

  final PartnerHomeDto data;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final profile = context.watch<AuthCubit>().state.profile;
    final isOwner = profile?.isOwner ?? data.partnerType != 'agent';
    final entries = <_QuickEntryData>[
      if (isOwner)
        _QuickEntryData(Icons.history, l10n.homeQuickRepairRecords, () {
          context.push('/repair');
        }),
      _QuickEntryData(Icons.receipt_long_outlined, l10n.homeQuickOrders, () {
        context.push('/orders');
      }),
      _QuickEntryData(
        Icons.account_balance_wallet_outlined,
        l10n.homeQuickProfit,
        () {
          context.push('/profit');
        },
      ),
      _QuickEntryData(Icons.credit_card_outlined, l10n.homeQuickIcCard, () {
        context.push('/ic-card');
      }),
    ];
    return GridView.count(
      crossAxisCount: 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: AppSpacing.md,
      crossAxisSpacing: AppSpacing.sm,
      childAspectRatio: 0.95,
      children: entries
          .map(
            (entry) => InkWell(
              borderRadius: BorderRadius.circular(AppRadius.md),
              onTap: entry.onTap,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.primarySoft,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Icon(entry.icon, color: AppColors.primary, size: 20),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    entry.label,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(growable: false),
    );
  }
}

class _QuickEntryData {
  const _QuickEntryData(this.icon, this.label, this.onTap);

  final IconData icon;
  final String label;
  final VoidCallback onTap;
}
