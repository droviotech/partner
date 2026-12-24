import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:partner/contracts/messages/message_repository.dart';
import 'package:partner/core/i18n/locale_provider.dart';
import 'package:partner/core/native/app_version.dart';
import 'package:partner/core/native/push_gateway.dart';
import 'package:partner/core/native/push_token_sync.dart';

@Singleton(as: PushTokenSync)
class PushTokenReporter implements PushTokenSync {
  PushTokenReporter({
    required PushGateway gateway,
    required MessageRepository repository,
    required LocaleProvider localeProvider,
  }) : _gateway = gateway,
       _repository = repository,
       _localeProvider = localeProvider;

  final PushGateway _gateway;
  final MessageRepository _repository;
  final LocaleProvider _localeProvider;

  @override
  Future<void> register() async {
    final token = await _gateway.token;
    if (token == null || token.isEmpty) return;
    await _repository.registerPushToken(
      token: token,
      platform: Platform.isAndroid ? 'android' : 'ios',
      locale: _localeProvider.currentLocale.languageCode == 'th'
          ? 'th'
          : 'zh-Hans',
      appVersion: await currentAppVersion(),
    );
  }

  @override
  Future<void> unregister() async {
    final token = await _gateway.token;
    if (token == null || token.isEmpty) return;
    await _repository.unregisterPushToken(token);
  }
}
