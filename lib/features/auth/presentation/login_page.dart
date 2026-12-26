import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/design/app_text_styles.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/auth/application/auth_cubit.dart';
import 'package:partner/features/auth/application/auth_state.dart';
import 'package:partner/l10n/generated/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

String loginErrorMessage(AppLocalizations l10n, String? code) {
  switch (code) {
    case 'PARTNER_INVALID_CREDENTIALS':
      return l10n.loginInvalidCredentials;
    case 'PARTNER_DISABLED':
      return l10n.loginDisabled;
    case 'password_changed':
      return l10n.passwordChangedRelogin;
    case 'session_expired':
      return l10n.sessionExpired;
    case null:
      return '';
    default:
      return l10n.loginError;
  }
}

Future<void> _openPrivacyPolicy(BuildContext context) async {
  final l10n = AppLocalizations.of(context);
  final language = Localizations.localeOf(context).languageCode == 'th'
      ? 'th'
      : 'zh';
  final uri = Uri.https(
    'drovio.ai',
    '/legal/$language/mobile-privacy-policy.html',
  );
  bool opened;
  try {
    opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } on PlatformException {
    opened = false;
  }
  if (!opened && context.mounted) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.privacyPolicyOpenFailed)));
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _accountController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _submitting = false;

  bool get _canSubmit =>
      _accountController.text.trim().isNotEmpty &&
      _passwordController.text.isNotEmpty;

  @override
  void dispose() {
    _accountController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_submitting) return;
    setState(() => _submitting = true);
    await context.read<AuthCubit>().login(
      loginAccount: _accountController.text.trim(),
      password: _passwordController.text,
    );
    if (mounted) {
      setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.appTitle,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.textTheme(
                      Theme.of(context).brightness,
                    ).headlineMedium,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    l10n.login,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  AppFormField(
                    label: l10n.loginAccount,
                    required: true,
                    child: TextField(
                      controller: _accountController,
                      textInputAction: TextInputAction.next,
                      onChanged: (_) => setState(() {}),
                      decoration: InputDecoration(hintText: l10n.loginAccount),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  AppFormField(
                    label: l10n.password,
                    required: true,
                    child: TextField(
                      controller: _passwordController,
                      obscureText: true,
                      onChanged: (_) => setState(() {}),
                      onSubmitted: (_) => _submit(),
                      decoration: InputDecoration(hintText: l10n.password),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  AppPrimaryButton(
                    label: l10n.login,
                    loading: _submitting,
                    onPressed: _canSubmit ? _submit : null,
                  ),
                  BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) {
                      final message = loginErrorMessage(l10n, state.error);
                      if (message.isEmpty) return const SizedBox.shrink();
                      return Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.md),
                        child: Text(
                          message,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: state.error == 'password_changed'
                                ? AppColors.success
                                : AppColors.error,
                            fontSize: 13,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextButton(
                    onPressed: () => _openPrivacyPolicy(context),
                    child: Text(l10n.privacyPolicy),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
