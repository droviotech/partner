import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:partner/contracts/messages/http_message_repository.dart';
import 'package:partner/core/api/api_client.dart';
import 'package:partner/core/api/api_config.dart';
import 'package:partner/core/i18n/locale_provider.dart';
import 'package:partner/core/native/push_gateway.dart';
import 'package:partner/core/native/push_token_reporter.dart';

class FakePushGateway implements PushGateway {
  FakePushGateway(this._token);
  final String? _token;

  @override
  Future<void> init() async {}

  @override
  Future<String?> get token async => _token;

  @override
  Stream<dynamic> get onMessage => Stream.empty();

  @override
  Stream<Map<String, String>> get onNotificationTap => const Stream.empty();

  @override
  Future<void> requestPermission() async {}
}

void main() {
  late Dio dio;
  late DioAdapter adapter;
  late PushTokenReporter reporter;

  setUp(() {
    PackageInfo.setMockInitialValues(
      appName: 'App',
      packageName: 'com.drovio.partner',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
    dio = Dio(BaseOptions());
    adapter = DioAdapter(dio: dio);
    final client = ApiClient(
      config: const ApiConfig(
        baseUrl: 'https://dev.drovio.ai/api',
        projectPrefix: '/partner/',
      ),
      dio: dio,
    );
    reporter = PushTokenReporter(
      gateway: FakePushGateway('fcm-token-1'),
      repository: HttpMessageRepository(client: client),
      localeProvider: FixedLocaleProvider(const Locale('th')),
    );
  });

  test('上报设备 token 时携带平台与语言', () async {
    adapter.onPost(
      'https://dev.drovio.ai/api/partner/devices/push-token',
      data: Matchers.any,
      (server) {
        server.replyCallback(200, (options) {
          final body = options.data as Map<String, dynamic>;
          expect(body['token'], 'fcm-token-1');
          expect(body['platform'], Platform.isAndroid ? 'android' : 'ios');
          expect(body['locale'], 'th');
          expect(body['app_version'], '1.0.0+1');
          return {'ok': true};
        });
      },
    );
    await reporter.register();
  });

  test('无 token 不上报', () async {
    final noTokenReporter = PushTokenReporter(
      gateway: FakePushGateway(null),
      repository: HttpMessageRepository(
        client: ApiClient(
          config: const ApiConfig(
            baseUrl: 'https://dev.drovio.ai/api',
            projectPrefix: '/partner/',
          ),
          dio: Dio(BaseOptions()),
        ),
      ),
      localeProvider: FixedLocaleProvider(const Locale('th')),
    );
    await noTokenReporter.register();
  });

  test('注销时提交当前 token', () async {
    adapter.onDelete(
      'https://dev.drovio.ai/api/partner/devices/push-token',
      data: Matchers.any,
      (server) {
        server.replyCallback(200, (options) {
          expect(options.data, {'token': 'fcm-token-1'});
          return {'ok': true};
        });
      },
    );
    await reporter.unregister();
  });
}
