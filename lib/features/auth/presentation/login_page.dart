import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:partner/core/design/widgets/primary_button.dart';
import 'package:partner/features/auth/application/auth_cubit.dart';
import 'package:partner/features/auth/application/auth_state.dart';
import 'package:partner/l10n/generated/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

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

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthCubit>();
    final l10n = AppLocalizations.of(context);
    final controllerUser = TextEditingController();
    final controllerPassword = TextEditingController();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: controllerUser,
              decoration: InputDecoration(labelText: l10n.username),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controllerPassword,
              obscureText: true,
              decoration: InputDecoration(labelText: l10n.password),
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: l10n.login,
              onPressed: () => cubit.login(
                username: controllerUser.text,
                password: controllerPassword.text,
              ),
            ),
            BlocBuilder<AuthCubit, AuthState>(
              builder: (context, state) => state.error == null
                  ? const SizedBox.shrink()
                  : Text(
                      state.error == 'session_expired'
                          ? l10n.sessionExpired
                          : l10n.loginError,
                    ),
            ),
            TextButton(
              onPressed: () => _openPrivacyPolicy(context),
              child: Text(l10n.privacyPolicy),
            ),
          ],
        ),
      ),
    );
  }
}
