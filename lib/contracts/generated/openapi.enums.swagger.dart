// coverage:ignore-file
// ignore_for_file: type=lint

import 'package:json_annotation/json_annotation.dart';
import 'package:collection/collection.dart';

enum HandlerICCardRechargeOrderResponseInitiatorType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('staff')
  staff('staff'),
  @JsonValue('partner')
  partner('partner');

  final String? value;

  const HandlerICCardRechargeOrderResponseInitiatorType(this.value);
}

enum HandlerICCardRechargeOrderResponsePartnerType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('owner')
  owner('owner'),
  @JsonValue('agent')
  agent('agent');

  final String? value;

  const HandlerICCardRechargeOrderResponsePartnerType(this.value);
}

enum HandlerICCardRechargeOrderResponsePaymentMethod {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('line_pay')
  linePay('line_pay'),
  @JsonValue('alipay')
  alipay('alipay'),
  @JsonValue('wechat_pay')
  wechatPay('wechat_pay');

  final String? value;

  const HandlerICCardRechargeOrderResponsePaymentMethod(this.value);
}

enum HandlerICCardRechargeOrderResponseRefundStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('none')
  none('none'),
  @JsonValue('pending')
  pending('pending'),
  @JsonValue('succeeded')
  succeeded('succeeded'),
  @JsonValue('failed')
  failed('failed');

  final String? value;

  const HandlerICCardRechargeOrderResponseRefundStatus(this.value);
}

enum HandlerICCardRechargeOrderResponseStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('pending_payment')
  pendingPayment('pending_payment'),
  @JsonValue('paid')
  paid('paid'),
  @JsonValue('cancelled')
  cancelled('cancelled');

  final String? value;

  const HandlerICCardRechargeOrderResponseStatus(this.value);
}

enum HandlerPartnerDeviceDetailResponseWaterLevel {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('high')
  high('high'),
  @JsonValue('medium')
  medium('medium'),
  @JsonValue('low')
  low('low');

  final String? value;

  const HandlerPartnerDeviceDetailResponseWaterLevel(this.value);
}

enum HandlerPartnerICCardRechargeRequestPaymentMethod {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('line_pay')
  linePay('line_pay'),
  @JsonValue('alipay')
  alipay('alipay'),
  @JsonValue('wechat_pay')
  wechatPay('wechat_pay');

  final String? value;

  const HandlerPartnerICCardRechargeRequestPaymentMethod(this.value);
}

enum HandlerPartnerICCardResponseStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('pending_match')
  pendingMatch('pending_match'),
  @JsonValue('enabled')
  enabled('enabled'),
  @JsonValue('disabled')
  disabled('disabled');

  final String? value;

  const HandlerPartnerICCardResponseStatus(this.value);
}

enum HandlerPartnerPaymentMethodsResponsePaymentMethods {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('line_pay')
  linePay('line_pay'),
  @JsonValue('alipay')
  alipay('alipay'),
  @JsonValue('wechat_pay')
  wechatPay('wechat_pay');

  final String? value;

  const HandlerPartnerPaymentMethodsResponsePaymentMethods(this.value);
}

enum HandlerPartnerPayoutAccountSaveRequestRecipientType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('individual')
  individual('individual'),
  @JsonValue('corporation')
  corporation('corporation');

  final String? value;

  const HandlerPartnerPayoutAccountSaveRequestRecipientType(this.value);
}

enum HandlerPartnerWorkOrderCreateRequestProblemType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('device_fault')
  deviceFault('device_fault'),
  @JsonValue('filter_expired')
  filterExpired('filter_expired'),
  @JsonValue('no_external_water')
  noExternalWater('no_external_water'),
  @JsonValue('other')
  other('other');

  final String? value;

  const HandlerPartnerWorkOrderCreateRequestProblemType(this.value);
}

enum HandlerPushTokenSaveRequestLocale {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('th')
  th('th'),
  @JsonValue('zh-Hans')
  zhHans('zh-Hans');

  final String? value;

  const HandlerPushTokenSaveRequestLocale(this.value);
}

enum HandlerPushTokenSaveRequestPlatform {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('android')
  android('android'),
  @JsonValue('ios')
  ios('ios');

  final String? value;

  const HandlerPushTokenSaveRequestPlatform(this.value);
}

enum HandlerRechargePaymentSessionResponseProvider {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('airwallex')
  airwallex('airwallex');

  final String? value;

  const HandlerRechargePaymentSessionResponseProvider(this.value);
}

enum HandlerWorkOrderInstallationDeviceFilterModule {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('pure')
  pure('pure'),
  @JsonValue('mineral')
  mineral('mineral');

  final String? value;

  const HandlerWorkOrderInstallationDeviceFilterModule(this.value);
}

enum PartnerDevicesGetOwnership {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('self')
  self('self'),
  @JsonValue('rental')
  rental('rental');

  final String? value;

  const PartnerDevicesGetOwnership(this.value);
}

enum PartnerDevicesGetNetworkStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('online')
  online('online'),
  @JsonValue('offline')
  offline('offline');

  final String? value;

  const PartnerDevicesGetNetworkStatus(this.value);
}

enum PartnerDevicesGetRunStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('standby')
  standby('standby'),
  @JsonValue('dispensing')
  dispensing('dispensing'),
  @JsonValue('maintenance')
  maintenance('maintenance'),
  @JsonValue('powered_off')
  poweredOff('powered_off');

  final String? value;

  const PartnerDevicesGetRunStatus(this.value);
}

enum PartnerMessagesGetAcceptLanguage {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('th')
  th('th'),
  @JsonValue('zh-Hans')
  zhHans('zh-Hans');

  final String? value;

  const PartnerMessagesGetAcceptLanguage(this.value);
}

enum PartnerMessagesGetType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('announcement')
  announcement('announcement'),
  @JsonValue('scrap_approval')
  scrapApproval('scrap_approval'),
  @JsonValue('inbound_outbound')
  inboundOutbound('inbound_outbound'),
  @JsonValue('device_alert')
  deviceAlert('device_alert'),
  @JsonValue('work_order')
  workOrder('work_order'),
  @JsonValue('business')
  business('business');

  final String? value;

  const PartnerMessagesGetType(this.value);
}

enum PartnerMessagesIdGetAcceptLanguage {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('th')
  th('th'),
  @JsonValue('zh-Hans')
  zhHans('zh-Hans');

  final String? value;

  const PartnerMessagesIdGetAcceptLanguage(this.value);
}

enum PartnerRechargeOrdersGetStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('pending_payment')
  pendingPayment('pending_payment'),
  @JsonValue('paid')
  paid('paid'),
  @JsonValue('cancelled')
  cancelled('cancelled');

  final String? value;

  const PartnerRechargeOrdersGetStatus(this.value);
}

enum PartnerWorkOrdersGetStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('pending')
  pending('pending'),
  @JsonValue('processing')
  processing('processing'),
  @JsonValue('completed')
  completed('completed'),
  @JsonValue('closed')
  closed('closed');

  final String? value;

  const PartnerWorkOrdersGetStatus(this.value);
}

enum PartnerWorkOrdersGetStatusGroup {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('active')
  active('active'),
  @JsonValue('history')
  history('history');

  final String? value;

  const PartnerWorkOrdersGetStatusGroup(this.value);
}
