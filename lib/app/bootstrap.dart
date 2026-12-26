import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:partner/app/config/app_config.dart';
import 'package:partner/app/config/app_env.dart';
import 'package:partner/app/router/app_router.dart';
import 'package:partner/app/router/push_route.dart';
import 'package:partner/core/api/api_config.dart';
import 'package:partner/core/i18n/app_locale_provider.dart';
import 'package:partner/core/i18n/locale_provider.dart';
import 'package:partner/core/native/airwallex_payment_gateway.dart';
import 'package:partner/core/native/payment_gateway.dart';
import 'package:partner/core/native/push_gateway.dart';
import 'package:partner/features/auth/application/auth_cubit.dart';
import 'package:partner/features/auth/application/auth_state.dart';
import 'package:partner/features/messages/application/unread_count_cubit.dart';
import 'di/get_it.dart';
import 'di/injection.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  final appConfig = AppConfig.fromDartDefines();
  getIt.registerSingleton<AppConfig>(appConfig);
  getIt.registerSingleton<ApiConfig>(appConfig.apiConfig);
  getIt.registerSingleton<PlatformDispatcher>(PlatformDispatcher.instance);
  getIt.registerSingleton<PaymentGateway>(AirwallexPaymentGateway());
  configureDependencies();
  getIt<PaymentGateway>().initialize(production: appConfig.env == AppEnv.prod);
  await (getIt<LocaleProvider>() as AppLocaleProvider).load();
  final pushGateway = getIt<PushGateway>();
  await pushGateway.init();
  await getIt<AuthCubit>().bootstrap();
  getIt.registerSingleton<AppRouter>(
    AppRouter(
      authCubit: getIt<AuthCubit>(),
      unreadCubit: getIt<UnreadCountCubit>(),
    ),
  );
  pushGateway.onMessage.listen((_) => getIt<UnreadCountCubit>().refresh());
  pushGateway.onNotificationTap.listen((payload) {
    if (getIt<AuthCubit>().state.status != AuthStatus.authenticated) return;
    final path = routeForPushPayload(payload);
    if (path != null) {
      getIt<AppRouter>().router.push(path);
    }
  });
}
