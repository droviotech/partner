import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/contracts/common/finance_status.dart';
import 'package:partner/contracts/payout/payout_models.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/time/bangkok_time.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/common/presentation/partner_labels.dart';
import 'package:partner/features/payout/application/payout_account_cubit.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

class PayoutAccountPage extends StatelessWidget {
  const PayoutAccountPage({super.key, this.cubit});

  final PayoutAccountCubit? cubit;

  @override
  Widget build(BuildContext context) {
    final provided = cubit;
    if (provided != null) {
      return BlocProvider.value(
        value: provided,
        child: const _PayoutAccountView(),
      );
    }
    return BlocProvider(
      create: (_) => getIt<PayoutAccountCubit>()..load(),
      child: const _PayoutAccountView(),
    );
  }
}

class _PayoutAccountView extends StatelessWidget {
  const _PayoutAccountView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.payoutAccountTitle)),
      body: BlocBuilder<PayoutAccountCubit, PayoutAccountState>(
        builder: (context, state) => AppAsyncView<PayoutAccountDto>(
          value: state.account,
          loading: state.loading,
          error: state.error,
          onRetry: () => context.read<PayoutAccountCubit>().load(),
          loadFailedTitle: l10n.payoutAccountLoadFailed,
          tryAgainLabel: l10n.tryAgain,
          retryLabel: l10n.retry,
          builder: (context, account) => _PayoutForm(
            account: account,
            banks: state.banks,
            readiness: state.readiness,
            saving: state.saving,
          ),
        ),
      ),
    );
  }
}

enum _TaxMode { keep, replace, clear }

class _PayoutForm extends StatefulWidget {
  const _PayoutForm({
    required this.account,
    required this.banks,
    required this.readiness,
    required this.saving,
  });

  final PayoutAccountDto account;
  final List<PartnerBankDto> banks;
  final PayoutReadinessDto? readiness;
  final bool saving;

  @override
  State<_PayoutForm> createState() => _PayoutFormState();
}

class _PayoutFormState extends State<_PayoutForm> {
  late final TextEditingController _recipientName;
  late final TextEditingController _accountNo;
  late final TextEditingController _holderName;
  late final TextEditingController _email;
  late final TextEditingController _taxId;
  final Map<String, TextEditingController> _extraControllers = {};
  late String _recipientType;
  late String? _bankCode;
  late _TaxMode _taxMode;
  String? _validationMessage;

  @override
  void initState() {
    super.initState();
    final account = widget.account;
    _recipientType = account.recipientType.isEmpty
        ? 'individual'
        : account.recipientType;
    _bankCode = account.bankCode.isEmpty ? null : account.bankCode;
    _recipientName = TextEditingController(text: account.recipientName);
    _accountNo = TextEditingController();
    _holderName = TextEditingController(text: account.holderName);
    _email = TextEditingController(text: account.email);
    _taxId = TextEditingController();
    _taxMode = _TaxMode.keep;
    for (final field in account.providerRequirements.conditionalFields) {
      final existing = account.providerExtra?[field.key];
      _extraControllers[field.key] = TextEditingController(
        text: existing is String ? existing : '',
      );
    }
  }

  @override
  void dispose() {
    _recipientName.dispose();
    _accountNo.dispose();
    _holderName.dispose();
    _email.dispose();
    _taxId.dispose();
    for (final controller in _extraControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  List<String> get _requiredFields {
    final values = widget.account.providerRequirements.requiredFields;
    if (values.isEmpty) {
      return const [
        'recipient_type',
        'recipient_name',
        'bank_code',
        'account_no',
        'holder_name',
      ];
    }
    return values;
  }

  List<String> get _optionalFields {
    final values = widget.account.providerRequirements.optionalFields;
    if (values.isEmpty) return const ['email', 'tax_id'];
    return values;
  }

  bool get _isRegistered => widget.account.registered;

  bool get _bankChanged =>
      _isRegistered &&
      widget.account.bankCode.isNotEmpty &&
      _bankCode != widget.account.bankCode;

  bool get _accountNoRequired => !_isRegistered || _bankChanged;

  bool _fieldRequired(String key) => _requiredFields.contains(key);

  bool get _hasRequiredTaxValue {
    if (!widget.account.hasTaxId) {
      return _taxId.text.trim().isNotEmpty;
    }

    return switch (_taxMode) {
      _TaxMode.keep => true,
      _TaxMode.replace => _taxId.text.trim().isNotEmpty,
      _TaxMode.clear => false,
    };
  }

  bool get _canSubmit {
    if (_recipientType.isEmpty ||
        _recipientName.text.trim().isEmpty ||
        (_bankCode ?? '').isEmpty ||
        _holderName.text.trim().isEmpty) {
      return false;
    }
    if (_accountNoRequired && _accountNo.text.trim().isEmpty) {
      return false;
    }
    if (_fieldRequired('email') && _email.text.trim().isEmpty) {
      return false;
    }
    if (_fieldRequired('tax_id') && !_hasRequiredTaxValue) {
      return false;
    }
    for (final field in widget.account.providerRequirements.conditionalFields) {
      if (field.required &&
          (_extraControllers[field.key]?.text.trim() ?? '').isEmpty) {
        return false;
      }
    }
    return true;
  }

  Future<bool> _confirmHolderMismatch() async {
    final l10n = AppLocalizations.of(context);
    final recipientName = _recipientName.text.trim();
    final holderName = _holderName.text.trim();
    if (recipientName.isEmpty ||
        holderName.isEmpty ||
        recipientName == holderName) {
      return true;
    }
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.payoutHolderMismatchTitle),
        content: Text(l10n.payoutHolderMismatchMessage),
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
    return result ?? false;
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    // 必填校验
    final missing = <String>[];
    if (_recipientType.isEmpty) {
      missing.add(l10n.payoutRecipientType);
    }
    if (_recipientName.text.trim().isEmpty) {
      missing.add(l10n.payoutRecipientName);
    }
    if ((_bankCode ?? '').isEmpty) {
      missing.add(l10n.payoutBank);
    }
    if (_accountNoRequired && _accountNo.text.trim().isEmpty) {
      missing.add(l10n.payoutAccountNo);
    }
    if (_holderName.text.trim().isEmpty) {
      missing.add(l10n.payoutHolderName);
    }
    if (_fieldRequired('email') && _email.text.trim().isEmpty) {
      missing.add(l10n.payoutEmail);
    }
    if (_fieldRequired('tax_id') && !_hasRequiredTaxValue) {
      missing.add(l10n.payoutTaxId);
    }
    for (final field in widget.account.providerRequirements.conditionalFields) {
      if (field.required &&
          (_extraControllers[field.key]?.text.trim() ?? '').isEmpty) {
        missing.add(field.label);
      }
    }
    if (missing.isNotEmpty) {
      setState(() {
        _validationMessage =
            '${l10n.payoutRequiredField}: ${missing.join('、')}';
      });
      return;
    }
    setState(() => _validationMessage = null);
    if (!await _confirmHolderMismatch() || !mounted) return;

    String taxId = '';
    var clearTaxId = false;
    if (widget.account.hasTaxId) {
      switch (_taxMode) {
        case _TaxMode.keep:
          break;
        case _TaxMode.replace:
          taxId = _taxId.text.trim();
          break;
        case _TaxMode.clear:
          clearTaxId = true;
          break;
      }
    } else {
      taxId = _taxId.text.trim();
    }
    final providerExtra = <String, dynamic>{};
    for (final field in widget.account.providerRequirements.conditionalFields) {
      final value = _extraControllers[field.key]?.text.trim() ?? '';
      if (value.isNotEmpty) providerExtra[field.key] = value;
    }
    final params = PayoutAccountSaveParams(
      recipientType: _recipientType,
      recipientName: _recipientName.text.trim(),
      bankCode: _bankCode!,
      accountNo: _accountNo.text.trim(),
      holderName: _holderName.text.trim(),
      email: _email.text.trim(),
      taxId: taxId,
      clearTaxId: clearTaxId,
      providerExtra: providerExtra.isEmpty ? null : providerExtra,
    );
    final ok = await context.read<PayoutAccountCubit>().save(params);
    if (!mounted) return;
    if (ok) {
      _accountNo.clear();
      _taxId.clear();
      setState(() => _taxMode = _TaxMode.keep);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.payoutSaved)));
      // 保存成功后回到上级页面（「我的」/「分润订单」），由上级页面刷新收款账户摘要
      if (context.canPop()) {
        context.pop(true);
      } else {
        context.go('/');
      }
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.unknownError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final account = widget.account;
    final readiness = widget.readiness;
    final blockers = readiness?.blockers ?? const <String>[];
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        AppSectionCard(
          title: l10n.payoutAccountTitle,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (account.registered) ...[
                Text(
                  '${payoutBankName(widget.banks, account.bankCode, account.bankName)} · ••••${account.accountLast4}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  account.holderName,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: [
                    AppStatusChip(
                      label: _verifyStatusLabel(l10n, account.verifyStatus),
                      tone: _verifyStatusTone(account.verifyStatus),
                    ),
                    AppStatusChip(
                      label: account.providerActive
                          ? l10n.payoutProviderActive
                          : l10n.payoutProviderInactive,
                      tone: account.providerActive
                          ? AppStatusTone.success
                          : AppStatusTone.warning,
                    ),
                    if (account.hasTaxId)
                      AppStatusChip(label: l10n.payoutHasTaxId),
                  ],
                ),
              ] else
                Text(
                  l10n.payoutNotRegistered,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              if (blockers.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  payoutBlockersText(l10n, blockers),
                  style: const TextStyle(fontSize: 12, color: AppColors.error),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        for (final key in _requiredFields) ...[
          _buildField(context, key, required: true),
          const SizedBox(height: AppSpacing.lg),
        ],
        for (final key in _optionalFields) ...[
          _buildField(context, key, required: false),
          const SizedBox(height: AppSpacing.lg),
        ],
        if (account.providerRequirements.conditionalFields.isNotEmpty) ...[
          Text(
            l10n.payoutConditionalFields,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final field
              in account.providerRequirements.conditionalFields) ...[
            AppFormField(
              label: field.label,
              required: field.required,
              child: TextField(
                controller: _extraControllers[field.key],
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(hintText: field.label),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
        ],
        if (_validationMessage != null) ...[
          Text(
            _validationMessage!,
            style: const TextStyle(fontSize: 12, color: AppColors.error),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        AppPrimaryButton(
          label: l10n.payoutSave,
          loading: widget.saving,
          onPressed: widget.saving || !_canSubmit ? null : _submit,
        ),
        if (account.changeLog.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xl),
          AppSectionCard(
            title: l10n.payoutChangeLog,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: account.changeLog
                  .take(5)
                  .map(
                    (log) =>
                        _PayoutChangeLogItem(log: log, banks: widget.banks),
                  )
                  .toList(growable: false),
            ),
          ),
        ],
      ],
    );
  }

  String _verifyStatusLabel(AppLocalizations l10n, String status) {
    switch (status) {
      case 'verified':
        return l10n.payoutVerifyVerified;
      case 'failed':
        return l10n.payoutVerifyFailed;
      default:
        return l10n.payoutVerifyPending;
    }
  }

  AppStatusTone _verifyStatusTone(String status) {
    switch (status) {
      case 'verified':
        return AppStatusTone.success;
      case 'failed':
        return AppStatusTone.danger;
      default:
        return AppStatusTone.warning;
    }
  }

  String? _bankLabel() {
    final code = _bankCode;
    if (code == null || code.isEmpty) return null;
    for (final bank in widget.banks) {
      if (bank.code == code) return '${bank.name}（${bank.code}）';
    }
    return code;
  }

  Future<void> _pickRecipientType() async {
    final l10n = AppLocalizations.of(context);
    final result = await showAppFilterSheet<String>(
      context: context,
      title: l10n.selectRecipientType,
      selected: _recipientType,
      emptyLabel: l10n.noMatchingOptions,
      options: [
        AppFilterOption(
          value: 'individual',
          label: l10n.payoutIndividual,
          icon: Icons.person_outline,
        ),
        AppFilterOption(
          value: 'corporation',
          label: l10n.payoutCorporation,
          icon: Icons.business_outlined,
        ),
      ],
    );
    if (result == null || !mounted) return;
    setState(() => _recipientType = result.value);
  }

  Future<void> _pickBank() async {
    final l10n = AppLocalizations.of(context);
    final result = await showAppFilterSheet<String>(
      context: context,
      title: l10n.selectBank,
      selected: _bankCode ?? '',
      searchable: widget.banks.length > 6,
      searchHint: l10n.payoutBank,
      emptyLabel: l10n.noMatchingOptions,
      options: [
        for (final bank in widget.banks)
          AppFilterOption(
            value: bank.code,
            label: bank.name,
            description: bank.code,
            icon: Icons.account_balance_outlined,
          ),
      ],
    );
    if (result == null || !mounted) return;
    setState(() => _bankCode = result.value);
  }

  Widget _buildField(
    BuildContext context,
    String key, {
    required bool required,
  }) {
    final l10n = AppLocalizations.of(context);
    switch (key) {
      case 'recipient_type':
        return AppPickerField(
          label: l10n.payoutRecipientType,
          required: required,
          value: _recipientType == 'corporation'
              ? l10n.payoutCorporation
              : l10n.payoutIndividual,
          hint: l10n.selectRecipientType,
          icon: Icons.person_outline,
          onTap: _pickRecipientType,
        );
      case 'recipient_name':
        return AppFormField(
          label: l10n.payoutRecipientName,
          required: required,
          child: TextField(
            controller: _recipientName,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(hintText: l10n.payoutRecipientName),
          ),
        );
      case 'bank_code':
        return AppPickerField(
          label: l10n.payoutBank,
          required: required,
          value: _bankLabel(),
          hint: l10n.selectBank,
          icon: Icons.account_balance_outlined,
          onTap: _pickBank,
        );
      case 'account_no':
        final helper = _isRegistered && !_bankChanged
            ? l10n.payoutAccountNoKeepHint
            : null;
        return AppFormField(
          label: l10n.payoutAccountNo,
          required: _accountNoRequired,
          helperText: helper,
          child: TextField(
            controller: _accountNo,
            keyboardType: TextInputType.number,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: _accountNoRequired
                  ? l10n.payoutAccountNoHint
                  : l10n.payoutAccountNoKeepHint,
            ),
          ),
        );
      case 'holder_name':
        return AppFormField(
          label: l10n.payoutHolderName,
          required: required,
          child: TextField(
            controller: _holderName,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(hintText: l10n.payoutHolderName),
          ),
        );
      case 'email':
        return AppFormField(
          label: l10n.payoutEmail,
          required: false,
          child: TextField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(hintText: l10n.payoutEmailHint),
          ),
        );
      case 'tax_id':
        if (widget.account.hasTaxId) {
          return AppFormField(
            label: l10n.payoutTaxId,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppFilterChips<_TaxMode>(
                  selected: _taxMode,
                  items: [
                    AppFilterItem(
                      value: _TaxMode.keep,
                      label: l10n.payoutTaxIdKeep,
                    ),
                    AppFilterItem(
                      value: _TaxMode.replace,
                      label: l10n.payoutTaxIdReplace,
                    ),
                    AppFilterItem(
                      value: _TaxMode.clear,
                      label: l10n.payoutTaxIdClear,
                    ),
                  ],
                  onChanged: (value) => setState(() => _taxMode = value),
                ),
                if (_taxMode == _TaxMode.replace) ...[
                  const SizedBox(height: AppSpacing.sm),
                  TextField(
                    controller: _taxId,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(hintText: l10n.payoutTaxIdHint),
                  ),
                ],
              ],
            ),
          );
        }
        return AppFormField(
          label: l10n.payoutTaxId,
          required: false,
          child: TextField(
            controller: _taxId,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(hintText: l10n.payoutTaxIdHint),
          ),
        );
      default:
        return const SizedBox.shrink();
    }
  }
}

class _PayoutChangeLogItem extends StatelessWidget {
  const _PayoutChangeLogItem({required this.log, required this.banks});

  final PayoutChangeLogDto log;
  final List<PartnerBankDto> banks;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final header = <String>[
      formatBangkokDateTimeString(log.time),
      if (log.operatorName.isNotEmpty) log.operatorName,
      payoutChangeSourceLabel(l10n, log.source),
    ].where((part) => part.isNotEmpty).join(' · ');
    final lines = payoutChangeLogLines(l10n, log, banks: banks);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            header,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 2),
          for (final line in lines)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(line, style: const TextStyle(fontSize: 12)),
            ),
        ],
      ),
    );
  }
}
