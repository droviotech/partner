// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:ui' as _i264;

import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../contracts/auth/auth_api.dart' as _i1044;
import '../../contracts/auth/auth_repository.dart' as _i112;
import '../../contracts/auth/http_auth_repository.dart' as _i931;
import '../../contracts/device/device_repository.dart' as _i447;
import '../../contracts/device/http_device_repository.dart' as _i140;
import '../../contracts/home/home_repository.dart' as _i540;
import '../../contracts/home/http_home_repository.dart' as _i292;
import '../../contracts/ic_card/http_ic_card_repository.dart' as _i1008;
import '../../contracts/ic_card/ic_card_repository.dart' as _i657;
import '../../contracts/messages/http_message_repository.dart' as _i983;
import '../../contracts/messages/message_repository.dart' as _i136;
import '../../contracts/order/http_order_repository.dart' as _i462;
import '../../contracts/order/order_repository.dart' as _i990;
import '../../contracts/payout/http_payout_repository.dart' as _i202;
import '../../contracts/payout/payout_repository.dart' as _i272;
import '../../contracts/profit/http_profit_repository.dart' as _i724;
import '../../contracts/profit/profit_repository.dart' as _i912;
import '../../contracts/withdrawal/http_withdrawal_repository.dart' as _i987;
import '../../contracts/withdrawal/withdrawal_repository.dart' as _i978;
import '../../contracts/work_order/http_work_order_repository.dart' as _i881;
import '../../contracts/work_order/work_order_repository.dart' as _i453;
import '../../core/api/api_client.dart' as _i430;
import '../../core/api/api_config.dart' as _i629;
import '../../core/api/api_module.dart' as _i254;
import '../../core/auth/auth_module.dart' as _i335;
import '../../core/auth/auth_token_provider.dart' as _i17;
import '../../core/auth/session_events.dart' as _i323;
import '../../core/auth/session_store.dart' as _i283;
import '../../core/auth/token_provider.dart' as _i67;
import '../../core/database/app_database.dart' as _i50;
import '../../core/database/command_queue_dao.dart' as _i424;
import '../../core/database/database_module.dart' as _i827;
import '../../core/database/identity_cache_store.dart' as _i560;
import '../../core/database/preferences_store.dart' as _i307;
import '../../core/design/app_theme.dart' as _i36;
import '../../core/i18n/app_locale_provider.dart' as _i512;
import '../../core/i18n/locale_provider.dart' as _i696;
import '../../core/native/firebase_push_gateway.dart' as _i317;
import '../../core/native/media_gateway.dart' as _i672;
import '../../core/native/push_gateway.dart' as _i50;
import '../../core/native/push_token_reporter.dart' as _i1064;
import '../../core/native/push_token_sync.dart' as _i119;
import '../../core/native/scan_gateway.dart' as _i831;
import '../../features/auth/application/auth_cubit.dart' as _i877;
import '../../features/device/application/device_detail_cubit.dart' as _i703;
import '../../features/device/application/device_list_cubit.dart' as _i377;
import '../../features/home/application/home_cubit.dart' as _i274;
import '../../features/ic_card/application/ic_card_checkout_cubit.dart'
    as _i935;
import '../../features/ic_card/application/ic_card_cubit.dart' as _i621;
import '../../features/ic_card/application/recharge_history_cubit.dart' as _i28;
import '../../features/messages/application/message_detail_cubit.dart' as _i516;
import '../../features/messages/application/messages_cubit.dart' as _i203;
import '../../features/messages/application/unread_count_cubit.dart' as _i12;
import '../../features/order/application/order_list_cubit.dart' as _i467;
import '../../features/payout/application/payout_account_cubit.dart' as _i224;
import '../../features/profile/application/change_password_cubit.dart' as _i924;
import '../../features/profit/application/bill_detail_cubit.dart' as _i212;
import '../../features/profit/application/profit_cubit.dart' as _i340;
import '../../features/withdrawal/application/withdrawal_apply_cubit.dart'
    as _i292;
import '../../features/withdrawal/application/withdrawal_cubit.dart' as _i817;
import '../../features/withdrawal/application/withdrawal_detail_cubit.dart'
    as _i571;
import '../../features/work_order/application/work_order_detail_cubit.dart'
    as _i568;
import '../../features/work_order/application/work_order_form_cubit.dart'
    as _i585;
import '../../features/work_order/application/work_order_list_cubit.dart'
    as _i741;

// initializes the registration of main-scope dependencies inside of GetIt
_i174.GetIt $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  final authModule = _$AuthModule();
  final databaseModule = _$DatabaseModule();
  final apiModule = _$ApiModule();
  gh.singleton<_i558.FlutterSecureStorage>(
    () => authModule.provideFlutterSecureStorage(),
  );
  gh.singleton<_i323.SessionEvents>(() => _i323.SessionEvents());
  gh.singleton<_i36.AppTheme>(() => _i36.AppTheme());
  gh.lazySingleton<_i50.AppDatabase>(() => databaseModule.provideAppDatabase());
  gh.lazySingleton<_i50.PushGateway>(() => _i317.FirebasePushGateway());
  gh.lazySingleton<_i831.ScanGateway>(() => _i831.MobileScanGateway());
  gh.lazySingleton<_i424.CommandQueueDao>(
    () => _i424.CommandQueueDao(gh<_i50.AppDatabase>()),
  );
  gh.lazySingleton<_i307.PreferencesStore>(
    () => _i307.PreferencesStore(gh<_i50.AppDatabase>()),
  );
  gh.lazySingleton<_i283.SessionStore>(
    () => _i283.SecureSessionStore(storage: gh<_i558.FlutterSecureStorage>()),
  );
  gh.lazySingleton<_i672.MediaGateway>(() => _i672.ImagePickerMediaGateway());
  gh.lazySingleton<_i17.AuthTokenProvider>(
    () => _i67.SecureTokenProvider(gh<_i283.SessionStore>()),
  );
  gh.singleton<_i560.IdentityCacheStore>(
    () => _i560.IdentityCacheStore(
      database: gh<_i50.AppDatabase>(),
      sessionStore: gh<_i283.SessionStore>(),
    ),
  );
  gh.lazySingleton<_i696.LocaleProvider>(
    () => _i512.AppLocaleProvider(
      preferencesStore: gh<_i307.PreferencesStore>(),
      dispatcher: gh<_i264.PlatformDispatcher>(),
    ),
  );
  gh.factory<_i361.Dio>(
    () => apiModule.provideDio(
      gh<_i629.ApiConfig>(),
      gh<_i17.AuthTokenProvider>(),
      gh<_i323.SessionEvents>(),
      gh<_i696.LocaleProvider>(),
    ),
    instanceName: 'rawDio',
  );
  gh.singleton<_i430.ApiClient>(
    () => _i430.ApiClient(
      config: gh<_i629.ApiConfig>(),
      dio: gh<_i361.Dio>(instanceName: 'rawDio'),
    ),
  );
  gh.lazySingleton<_i136.MessageRepository>(
    () => _i983.HttpMessageRepository(client: gh<_i430.ApiClient>()),
  );
  gh.singleton<_i1044.AuthApi>(
    () => _i1044.AuthApi(client: gh<_i430.ApiClient>()),
  );
  gh.lazySingleton<_i978.WithdrawalRepository>(
    () => _i987.HttpWithdrawalRepository(client: gh<_i430.ApiClient>()),
  );
  gh.lazySingleton<_i447.DeviceRepository>(
    () => _i140.HttpDeviceRepository(client: gh<_i430.ApiClient>()),
  );
  gh.lazySingleton<_i453.WorkOrderRepository>(
    () => _i881.HttpWorkOrderRepository(client: gh<_i430.ApiClient>()),
  );
  gh.lazySingleton<_i540.HomeRepository>(
    () => _i292.HttpHomeRepository(client: gh<_i430.ApiClient>()),
  );
  gh.lazySingleton<_i272.PayoutRepository>(
    () => _i202.HttpPayoutRepository(client: gh<_i430.ApiClient>()),
  );
  gh.lazySingleton<_i912.ProfitRepository>(
    () => _i724.HttpProfitRepository(client: gh<_i430.ApiClient>()),
  );
  gh.factory<_i568.WorkOrderDetailCubit>(
    () =>
        _i568.WorkOrderDetailCubit(repository: gh<_i453.WorkOrderRepository>()),
  );
  gh.factory<_i585.WorkOrderFormCubit>(
    () => _i585.WorkOrderFormCubit(repository: gh<_i453.WorkOrderRepository>()),
  );
  gh.factory<_i741.WorkOrderListCubit>(
    () => _i741.WorkOrderListCubit(repository: gh<_i453.WorkOrderRepository>()),
  );
  gh.singleton<_i12.UnreadCountCubit>(
    () => _i12.UnreadCountCubit(repository: gh<_i136.MessageRepository>()),
  );
  gh.factory<_i516.MessageDetailCubit>(
    () => _i516.MessageDetailCubit(repository: gh<_i136.MessageRepository>()),
  );
  gh.factory<_i203.MessagesCubit>(
    () => _i203.MessagesCubit(repository: gh<_i136.MessageRepository>()),
  );
  gh.lazySingleton<_i657.ICCardRepository>(
    () => _i1008.HttpICCardRepository(client: gh<_i430.ApiClient>()),
  );
  gh.lazySingleton<_i990.OrderRepository>(
    () => _i462.HttpOrderRepository(client: gh<_i430.ApiClient>()),
  );
  gh.factory<_i703.DeviceDetailCubit>(
    () => _i703.DeviceDetailCubit(repository: gh<_i447.DeviceRepository>()),
  );
  gh.factory<_i377.DeviceListCubit>(
    () => _i377.DeviceListCubit(
      repository: gh<_i447.DeviceRepository>(),
      cacheStore: gh<_i560.IdentityCacheStore>(),
      sessionStore: gh<_i283.SessionStore>(),
    ),
  );
  gh.factory<_i212.BillDetailCubit>(
    () => _i212.BillDetailCubit(repository: gh<_i912.ProfitRepository>()),
  );
  gh.factory<_i340.ProfitCubit>(
    () => _i340.ProfitCubit(repository: gh<_i912.ProfitRepository>()),
  );
  gh.factory<_i292.WithdrawalApplyCubit>(
    () => _i292.WithdrawalApplyCubit(
      repository: gh<_i978.WithdrawalRepository>(),
    ),
  );
  gh.factory<_i817.WithdrawalCubit>(
    () => _i817.WithdrawalCubit(repository: gh<_i978.WithdrawalRepository>()),
  );
  gh.factory<_i571.WithdrawalDetailCubit>(
    () => _i571.WithdrawalDetailCubit(
      repository: gh<_i978.WithdrawalRepository>(),
    ),
  );
  gh.lazySingleton<_i112.AuthRepository>(
    () => _i931.HttpAuthRepository(
      authApi: gh<_i1044.AuthApi>(),
      sessionStore: gh<_i283.SessionStore>(),
    ),
  );
  gh.factory<_i467.OrderListCubit>(
    () => _i467.OrderListCubit(
      orderRepository: gh<_i990.OrderRepository>(),
      deviceRepository: gh<_i447.DeviceRepository>(),
    ),
  );
  gh.factory<_i224.PayoutAccountCubit>(
    () => _i224.PayoutAccountCubit(
      payoutRepository: gh<_i272.PayoutRepository>(),
      profitRepository: gh<_i912.ProfitRepository>(),
    ),
  );
  gh.singleton<_i119.PushTokenSync>(
    () => _i1064.PushTokenReporter(
      gateway: gh<_i50.PushGateway>(),
      repository: gh<_i136.MessageRepository>(),
      localeProvider: gh<_i696.LocaleProvider>(),
    ),
  );
  gh.factory<_i274.HomeCubit>(
    () => _i274.HomeCubit(
      repository: gh<_i540.HomeRepository>(),
      cacheStore: gh<_i560.IdentityCacheStore>(),
      sessionStore: gh<_i283.SessionStore>(),
    ),
  );
  gh.factory<_i935.ICCardCheckoutCubit>(
    () => _i935.ICCardCheckoutCubit(repository: gh<_i657.ICCardRepository>()),
  );
  gh.factory<_i621.ICCardCubit>(
    () => _i621.ICCardCubit(repository: gh<_i657.ICCardRepository>()),
  );
  gh.factory<_i28.RechargeHistoryCubit>(
    () => _i28.RechargeHistoryCubit(repository: gh<_i657.ICCardRepository>()),
  );
  gh.factory<_i924.ChangePasswordCubit>(
    () => _i924.ChangePasswordCubit(repository: gh<_i112.AuthRepository>()),
  );
  gh.singleton<_i877.AuthCubit>(
    () => _i877.AuthCubit(
      tokenProvider: gh<_i17.AuthTokenProvider>(),
      repository: gh<_i112.AuthRepository>(),
      sessionEvents: gh<_i323.SessionEvents>(),
      sessionStore: gh<_i283.SessionStore>(),
      identityCacheStore: gh<_i560.IdentityCacheStore>(),
      pushTokenSync: gh<_i119.PushTokenSync>(),
    ),
  );
  return getIt;
}

class _$AuthModule extends _i335.AuthModule {}

class _$DatabaseModule extends _i827.DatabaseModule {}

class _$ApiModule extends _i254.ApiModule {}
