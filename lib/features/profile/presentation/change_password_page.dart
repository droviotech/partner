import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:partner/app/di/get_it.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/auth/application/auth_cubit.dart';
import 'package:partner/features/profile/application/change_password_cubit.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

String changePasswordErrorMessage(AppLocalizations l10n, String? code) {
  switch (code) {
    case 'PARTNER_PASSWORD_INCORRECT':
      return l10n.changePasswordIncorrect;
    case 'PARTNER_PASSWORD_UNCHANGED':
      return l10n.changePasswordSame;
    case 'TOO_MANY_REQUESTS':
      return l10n.changePasswordTooManyAttempts;
    default:
      return l10n.changePasswordFailed;
  }
}

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key, this.cubit});

  final ChangePasswordCubit? cubit;

  @override
  Widget build(BuildContext context) {
    final provided = cubit;
    if (provided != null) {
      return BlocProvider.value(
        value: provided,
        child: const _ChangePasswordView(),
      );
    }
    return BlocProvider(
      create: (_) => getIt<ChangePasswordCubit>(),
      child: const _ChangePasswordView(),
    );
  }
}

class _ChangePasswordView extends StatefulWidget {
  const _ChangePasswordView();

  @override
  State<_ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<_ChangePasswordView> {
  final _oldController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _obscureOld = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  String? _validationError;

  @override
  void dispose() {
    _oldController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  bool get _filled =>
      _oldController.text.isNotEmpty &&
      _newController.text.isNotEmpty &&
      _confirmController.text.isNotEmpty;

  String? _validate(AppLocalizations l10n) {
    if (!_filled) return l10n.changePasswordIncomplete;
    final next = _newController.text;
    if (next.length < 8 || next.length > 64) {
      return l10n.changePasswordLength;
    }
    if (next != _confirmController.text) {
      return l10n.changePasswordMismatch;
    }
    if (next == _oldController.text) {
      return l10n.changePasswordSame;
    }
    return null;
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    final error = _validate(l10n);
    if (error != null) {
      setState(() => _validationError = error);
      return;
    }
    setState(() => _validationError = null);
    final cubit = context.read<ChangePasswordCubit>();
    final ok = await cubit.submit(
      oldPassword: _oldController.text,
      newPassword: _newController.text,
    );
    if (!mounted) return;
    if (!ok) {
      setState(
        () => _validationError = changePasswordErrorMessage(
          l10n,
          cubit.state.error,
        ),
      );
      return;
    }
    // 服务端已令该合作方全部旧会话失效，这里清本地登录态并回登录页提示
    await context.read<AuthCubit>().completePasswordChange();
  }

  Widget _passwordField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required bool obscure,
    required VoidCallback onToggleObscure,
    String? helperText,
  }) {
    return AppFormField(
      label: label,
      required: true,
      helperText: helperText,
      child: TextField(
        controller: controller,
        obscureText: obscure,
        autofillHints: const [AutofillHints.password],
        onChanged: (_) => setState(() => _validationError = null),
        decoration: InputDecoration(
          hintText: hint,
          suffixIcon: IconButton(
            onPressed: onToggleObscure,
            icon: Icon(
              obscure
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocBuilder<ChangePasswordCubit, ChangePasswordState>(
      builder: (context, state) => Scaffold(
        appBar: AppBar(title: Text(l10n.changePassword)),
        body: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            _passwordField(
              label: l10n.currentPassword,
              hint: l10n.currentPassword,
              controller: _oldController,
              obscure: _obscureOld,
              onToggleObscure: () => setState(() => _obscureOld = !_obscureOld),
            ),
            const SizedBox(height: AppSpacing.lg),
            _passwordField(
              label: l10n.newPassword,
              hint: l10n.newPassword,
              controller: _newController,
              obscure: _obscureNew,
              onToggleObscure: () => setState(() => _obscureNew = !_obscureNew),
            ),
            const SizedBox(height: AppSpacing.lg),
            _passwordField(
              label: l10n.confirmNewPassword,
              hint: l10n.confirmNewPassword,
              controller: _confirmController,
              obscure: _obscureConfirm,
              onToggleObscure: () =>
                  setState(() => _obscureConfirm = !_obscureConfirm),
            ),
            if (_validationError != null) ...[
              const SizedBox(height: AppSpacing.md),
              Text(
                _validationError!,
                style: const TextStyle(fontSize: 12, color: AppColors.error),
              ),
            ],
            const SizedBox(height: AppSpacing.xl),
            AppPrimaryButton(
              label: l10n.changePasswordAction,
              loading: state.submitting,
              onPressed: state.submitting || !_filled ? null : _submit,
            ),
          ],
        ),
      ),
    );
  }
}
