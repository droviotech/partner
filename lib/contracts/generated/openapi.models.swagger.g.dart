// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'openapi.models.swagger.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ErrsError _$ErrsErrorFromJson(Map<String, dynamic> json) => ErrsError(
  code: json['code'] as String?,
  details: json['details'],
  message: json['message'] as String?,
);

Map<String, dynamic> _$ErrsErrorToJson(ErrsError instance) => <String, dynamic>{
  'code': instance.code,
  'details': instance.details,
  'message': instance.message,
};

HandlerAppMessageDetailResponse _$HandlerAppMessageDetailResponseFromJson(
  Map<String, dynamic> json,
) => HandlerAppMessageDetailResponse(
  active: json['active'] as bool?,
  content: json['content'] as String?,
  id: (json['id'] as num?)?.toInt(),
  publishedAt: json['published_at'] as String?,
  publisherName: json['publisher_name'] as String?,
  read: json['read'] as bool?,
  regionCode: json['region_code'] as String?,
  relatedId: (json['related_id'] as num?)?.toInt(),
  relatedNo: json['related_no'] as String?,
  relatedType: json['related_type'] as String?,
  relatedWarehouseId: (json['related_warehouse_id'] as num?)?.toInt(),
  result: json['result'] as String?,
  title: json['title'] as String?,
  type: json['type'] as String?,
);

Map<String, dynamic> _$HandlerAppMessageDetailResponseToJson(
  HandlerAppMessageDetailResponse instance,
) => <String, dynamic>{
  'active': instance.active,
  'content': instance.content,
  'id': instance.id,
  'published_at': instance.publishedAt,
  'publisher_name': instance.publisherName,
  'read': instance.read,
  'region_code': instance.regionCode,
  'related_id': instance.relatedId,
  'related_no': instance.relatedNo,
  'related_type': instance.relatedType,
  'related_warehouse_id': instance.relatedWarehouseId,
  'result': instance.result,
  'title': instance.title,
  'type': instance.type,
};

HandlerAppMessageListItem _$HandlerAppMessageListItemFromJson(
  Map<String, dynamic> json,
) => HandlerAppMessageListItem(
  active: json['active'] as bool?,
  id: (json['id'] as num?)?.toInt(),
  publishedAt: json['published_at'] as String?,
  publisherName: json['publisher_name'] as String?,
  read: json['read'] as bool?,
  relatedId: (json['related_id'] as num?)?.toInt(),
  relatedNo: json['related_no'] as String?,
  relatedType: json['related_type'] as String?,
  relatedWarehouseId: (json['related_warehouse_id'] as num?)?.toInt(),
  result: json['result'] as String?,
  summary: json['summary'] as String?,
  title: json['title'] as String?,
  type: json['type'] as String?,
);

Map<String, dynamic> _$HandlerAppMessageListItemToJson(
  HandlerAppMessageListItem instance,
) => <String, dynamic>{
  'active': instance.active,
  'id': instance.id,
  'published_at': instance.publishedAt,
  'publisher_name': instance.publisherName,
  'read': instance.read,
  'related_id': instance.relatedId,
  'related_no': instance.relatedNo,
  'related_type': instance.relatedType,
  'related_warehouse_id': instance.relatedWarehouseId,
  'result': instance.result,
  'summary': instance.summary,
  'title': instance.title,
  'type': instance.type,
};

HandlerAppMessageListResponse _$HandlerAppMessageListResponseFromJson(
  Map<String, dynamic> json,
) => HandlerAppMessageListResponse(
  items:
      (json['items'] as List<dynamic>?)
          ?.map(
            (e) =>
                HandlerAppMessageListItem.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      [],
  total: (json['total'] as num?)?.toInt(),
  unreadCounts: json['unread_counts'] as Map<String, dynamic>?,
  unreadTotal: (json['unread_total'] as num?)?.toInt(),
);

Map<String, dynamic> _$HandlerAppMessageListResponseToJson(
  HandlerAppMessageListResponse instance,
) => <String, dynamic>{
  'items': instance.items?.map((e) => e.toJson()).toList(),
  'total': instance.total,
  'unread_counts': instance.unreadCounts,
  'unread_total': instance.unreadTotal,
};

HandlerAppMessageUnreadCountResponse
_$HandlerAppMessageUnreadCountResponseFromJson(Map<String, dynamic> json) =>
    HandlerAppMessageUnreadCountResponse(
      unreadTotal: (json['unread_total'] as num?)?.toInt(),
    );

Map<String, dynamic> _$HandlerAppMessageUnreadCountResponseToJson(
  HandlerAppMessageUnreadCountResponse instance,
) => <String, dynamic>{'unread_total': instance.unreadTotal};

HandlerCommissionBillDetailResponse
_$HandlerCommissionBillDetailResponseFromJson(Map<String, dynamic> json) =>
    HandlerCommissionBillDetailResponse(
      amountCents: (json['amount_cents'] as num?)?.toInt(),
      billNo: json['bill_no'] as String?,
      businessDate: json['business_date'] as String?,
      createdAt: json['created_at'] as String?,
      deviceCount: (json['device_count'] as num?)?.toInt(),
      mineralAmountCents: (json['mineral_amount_cents'] as num?)?.toInt(),
      mineralVolumeMl: (json['mineral_volume_ml'] as num?)?.toInt(),
      orderCount: (json['order_count'] as num?)?.toInt(),
      orders:
          (json['orders'] as List<dynamic>?)
              ?.map(
                (e) => HandlerCommissionBillOrderItem.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          [],
      partnerCode: json['partner_code'] as String?,
      partnerId: (json['partner_id'] as num?)?.toInt(),
      partnerName: json['partner_name'] as String?,
      partnerType: json['partner_type'] as String?,
      pureAmountCents: (json['pure_amount_cents'] as num?)?.toInt(),
      pureVolumeMl: (json['pure_volume_ml'] as num?)?.toInt(),
    );

Map<String, dynamic> _$HandlerCommissionBillDetailResponseToJson(
  HandlerCommissionBillDetailResponse instance,
) => <String, dynamic>{
  'amount_cents': instance.amountCents,
  'bill_no': instance.billNo,
  'business_date': instance.businessDate,
  'created_at': instance.createdAt,
  'device_count': instance.deviceCount,
  'mineral_amount_cents': instance.mineralAmountCents,
  'mineral_volume_ml': instance.mineralVolumeMl,
  'order_count': instance.orderCount,
  'orders': instance.orders?.map((e) => e.toJson()).toList(),
  'partner_code': instance.partnerCode,
  'partner_id': instance.partnerId,
  'partner_name': instance.partnerName,
  'partner_type': instance.partnerType,
  'pure_amount_cents': instance.pureAmountCents,
  'pure_volume_ml': instance.pureVolumeMl,
};

HandlerCommissionBillItem _$HandlerCommissionBillItemFromJson(
  Map<String, dynamic> json,
) => HandlerCommissionBillItem(
  amountCents: (json['amount_cents'] as num?)?.toInt(),
  billNo: json['bill_no'] as String?,
  businessDate: json['business_date'] as String?,
  createdAt: json['created_at'] as String?,
  deviceCount: (json['device_count'] as num?)?.toInt(),
  mineralVolumeMl: (json['mineral_volume_ml'] as num?)?.toInt(),
  orderCount: (json['order_count'] as num?)?.toInt(),
  partnerCode: json['partner_code'] as String?,
  partnerId: (json['partner_id'] as num?)?.toInt(),
  partnerName: json['partner_name'] as String?,
  partnerType: json['partner_type'] as String?,
  pureVolumeMl: (json['pure_volume_ml'] as num?)?.toInt(),
);

Map<String, dynamic> _$HandlerCommissionBillItemToJson(
  HandlerCommissionBillItem instance,
) => <String, dynamic>{
  'amount_cents': instance.amountCents,
  'bill_no': instance.billNo,
  'business_date': instance.businessDate,
  'created_at': instance.createdAt,
  'device_count': instance.deviceCount,
  'mineral_volume_ml': instance.mineralVolumeMl,
  'order_count': instance.orderCount,
  'partner_code': instance.partnerCode,
  'partner_id': instance.partnerId,
  'partner_name': instance.partnerName,
  'partner_type': instance.partnerType,
  'pure_volume_ml': instance.pureVolumeMl,
};

HandlerCommissionBillListResponse _$HandlerCommissionBillListResponseFromJson(
  Map<String, dynamic> json,
) => HandlerCommissionBillListResponse(
  items:
      (json['items'] as List<dynamic>?)
          ?.map(
            (e) =>
                HandlerCommissionBillItem.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      [],
  total: (json['total'] as num?)?.toInt(),
);

Map<String, dynamic> _$HandlerCommissionBillListResponseToJson(
  HandlerCommissionBillListResponse instance,
) => <String, dynamic>{
  'items': instance.items?.map((e) => e.toJson()).toList(),
  'total': instance.total,
};

HandlerCommissionBillOrderItem _$HandlerCommissionBillOrderItemFromJson(
  Map<String, dynamic> json,
) => HandlerCommissionBillOrderItem(
  amountCents: (json['amount_cents'] as num?)?.toInt(),
  businessAt: json['business_at'] as String?,
  deviceName: json['device_name'] as String?,
  deviceSn: json['device_sn'] as String?,
  orderNo: json['order_no'] as String?,
  volumeMl: (json['volume_ml'] as num?)?.toInt(),
  waterType: json['water_type'] as String?,
);

Map<String, dynamic> _$HandlerCommissionBillOrderItemToJson(
  HandlerCommissionBillOrderItem instance,
) => <String, dynamic>{
  'amount_cents': instance.amountCents,
  'business_at': instance.businessAt,
  'device_name': instance.deviceName,
  'device_sn': instance.deviceSn,
  'order_no': instance.orderNo,
  'volume_ml': instance.volumeMl,
  'water_type': instance.waterType,
};

HandlerICCardRechargeOrderListResponse
_$HandlerICCardRechargeOrderListResponseFromJson(Map<String, dynamic> json) =>
    HandlerICCardRechargeOrderListResponse(
      items:
          (json['items'] as List<dynamic>?)
              ?.map(
                (e) => HandlerICCardRechargeOrderResponse.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          [],
      paidTotalCents: (json['paid_total_cents'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toInt(),
    );

Map<String, dynamic> _$HandlerICCardRechargeOrderListResponseToJson(
  HandlerICCardRechargeOrderListResponse instance,
) => <String, dynamic>{
  'items': instance.items?.map((e) => e.toJson()).toList(),
  'paid_total_cents': instance.paidTotalCents,
  'total': instance.total,
};

HandlerICCardRechargeOrderResponse _$HandlerICCardRechargeOrderResponseFromJson(
  Map<String, dynamic> json,
) => HandlerICCardRechargeOrderResponse(
  abnormal: json['abnormal'] as bool?,
  abnormalReason: json['abnormal_reason'] as String?,
  amountCents: (json['amount_cents'] as num?)?.toInt(),
  cardNo: json['card_no'] as String?,
  createdAt: json['created_at'] as String?,
  expiresAt: json['expires_at'] as String?,
  initiatorType:
      handlerICCardRechargeOrderResponseInitiatorTypeNullableFromJson(
        json['initiator_type'],
      ),
  orderNo: json['order_no'] as String?,
  paidAt: json['paid_at'] as String?,
  paidCents: (json['paid_cents'] as num?)?.toInt(),
  partnerCode: json['partner_code'] as String?,
  partnerId: (json['partner_id'] as num?)?.toInt(),
  partnerName: json['partner_name'] as String?,
  partnerType: handlerICCardRechargeOrderResponsePartnerTypeNullableFromJson(
    json['partner_type'],
  ),
  payUrl: json['pay_url'] as String?,
  paymentMethod:
      handlerICCardRechargeOrderResponsePaymentMethodNullableFromJson(
        json['payment_method'],
      ),
  paymentSession: json['payment_session'] == null
      ? null
      : HandlerRechargePaymentSessionResponse.fromJson(
          json['payment_session'] as Map<String, dynamic>,
        ),
  qrCode: json['qr_code'] as String?,
  refundCents: (json['refund_cents'] as num?)?.toInt(),
  refundStatus: handlerICCardRechargeOrderResponseRefundStatusNullableFromJson(
    json['refund_status'],
  ),
  status: handlerICCardRechargeOrderResponseStatusNullableFromJson(
    json['status'],
  ),
);

Map<String, dynamic> _$HandlerICCardRechargeOrderResponseToJson(
  HandlerICCardRechargeOrderResponse instance,
) => <String, dynamic>{
  'abnormal': instance.abnormal,
  'abnormal_reason': instance.abnormalReason,
  'amount_cents': instance.amountCents,
  'card_no': instance.cardNo,
  'created_at': instance.createdAt,
  'expires_at': instance.expiresAt,
  'initiator_type':
      handlerICCardRechargeOrderResponseInitiatorTypeNullableToJson(
        instance.initiatorType,
      ),
  'order_no': instance.orderNo,
  'paid_at': instance.paidAt,
  'paid_cents': instance.paidCents,
  'partner_code': instance.partnerCode,
  'partner_id': instance.partnerId,
  'partner_name': instance.partnerName,
  'partner_type': handlerICCardRechargeOrderResponsePartnerTypeNullableToJson(
    instance.partnerType,
  ),
  'pay_url': instance.payUrl,
  'payment_method':
      handlerICCardRechargeOrderResponsePaymentMethodNullableToJson(
        instance.paymentMethod,
      ),
  'payment_session': instance.paymentSession?.toJson(),
  'qr_code': instance.qrCode,
  'refund_cents': instance.refundCents,
  'refund_status': handlerICCardRechargeOrderResponseRefundStatusNullableToJson(
    instance.refundStatus,
  ),
  'status': handlerICCardRechargeOrderResponseStatusNullableToJson(
    instance.status,
  ),
};

HandlerPartnerBankItem _$HandlerPartnerBankItemFromJson(
  Map<String, dynamic> json,
) => HandlerPartnerBankItem(
  code: json['code'] as String?,
  name: json['name'] as String?,
);

Map<String, dynamic> _$HandlerPartnerBankItemToJson(
  HandlerPartnerBankItem instance,
) => <String, dynamic>{'code': instance.code, 'name': instance.name};

HandlerPartnerChangePasswordRequest
_$HandlerPartnerChangePasswordRequestFromJson(Map<String, dynamic> json) =>
    HandlerPartnerChangePasswordRequest(
      newPassword: json['new_password'] as String,
      oldPassword: json['old_password'] as String,
    );

Map<String, dynamic> _$HandlerPartnerChangePasswordRequestToJson(
  HandlerPartnerChangePasswordRequest instance,
) => <String, dynamic>{
  'new_password': instance.newPassword,
  'old_password': instance.oldPassword,
};

HandlerPartnerDeviceDetailResponse _$HandlerPartnerDeviceDetailResponseFromJson(
  Map<String, dynamic> json,
) => HandlerPartnerDeviceDetailResponse(
  address: json['address'] as String?,
  id: (json['id'] as num?)?.toInt(),
  model: json['model'] as String?,
  name: json['name'] as String?,
  networkStatus: json['network_status'] as String?,
  ownership: json['ownership'] as String?,
  recentOrders:
      (json['recent_orders'] as List<dynamic>?)
          ?.map(
            (e) => HandlerPartnerWaterOrderBrief.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList() ??
      [],
  region: json['region'] as String?,
  runStatus: json['run_status'] as String?,
  sn: json['sn'] as String?,
  tdsMineral: (json['tds_mineral'] as num?)?.toInt(),
  tdsPure: (json['tds_pure'] as num?)?.toInt(),
  tdsRaw: (json['tds_raw'] as num?)?.toInt(),
  tdsTank: (json['tds_tank'] as num?)?.toInt(),
  tenureStart: json['tenure_start'] as String?,
  tenureVolumeMl: (json['tenure_volume_ml'] as num?)?.toInt(),
  todayVolumeMl: (json['today_volume_ml'] as num?)?.toInt(),
  waterLevel: handlerPartnerDeviceDetailResponseWaterLevelNullableFromJson(
    json['water_level'],
  ),
  waterLevelMl: (json['water_level_ml'] as num?)?.toInt(),
  workOrders:
      (json['work_orders'] as List<dynamic>?)
          ?.map(
            (e) => HandlerPartnerWorkOrderBrief.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList() ??
      [],
);

Map<String, dynamic> _$HandlerPartnerDeviceDetailResponseToJson(
  HandlerPartnerDeviceDetailResponse instance,
) => <String, dynamic>{
  'address': instance.address,
  'id': instance.id,
  'model': instance.model,
  'name': instance.name,
  'network_status': instance.networkStatus,
  'ownership': instance.ownership,
  'recent_orders': instance.recentOrders?.map((e) => e.toJson()).toList(),
  'region': instance.region,
  'run_status': instance.runStatus,
  'sn': instance.sn,
  'tds_mineral': instance.tdsMineral,
  'tds_pure': instance.tdsPure,
  'tds_raw': instance.tdsRaw,
  'tds_tank': instance.tdsTank,
  'tenure_start': instance.tenureStart,
  'tenure_volume_ml': instance.tenureVolumeMl,
  'today_volume_ml': instance.todayVolumeMl,
  'water_level': handlerPartnerDeviceDetailResponseWaterLevelNullableToJson(
    instance.waterLevel,
  ),
  'water_level_ml': instance.waterLevelMl,
  'work_orders': instance.workOrders?.map((e) => e.toJson()).toList(),
};

HandlerPartnerDeviceItem _$HandlerPartnerDeviceItemFromJson(
  Map<String, dynamic> json,
) => HandlerPartnerDeviceItem(
  address: json['address'] as String?,
  id: (json['id'] as num?)?.toInt(),
  model: json['model'] as String?,
  name: json['name'] as String?,
  networkStatus: json['network_status'] as String?,
  ownership: json['ownership'] as String?,
  region: json['region'] as String?,
  runStatus: json['run_status'] as String?,
  sn: json['sn'] as String?,
  tenureStart: json['tenure_start'] as String?,
  tenureVolumeMl: (json['tenure_volume_ml'] as num?)?.toInt(),
  todayVolumeMl: (json['today_volume_ml'] as num?)?.toInt(),
);

Map<String, dynamic> _$HandlerPartnerDeviceItemToJson(
  HandlerPartnerDeviceItem instance,
) => <String, dynamic>{
  'address': instance.address,
  'id': instance.id,
  'model': instance.model,
  'name': instance.name,
  'network_status': instance.networkStatus,
  'ownership': instance.ownership,
  'region': instance.region,
  'run_status': instance.runStatus,
  'sn': instance.sn,
  'tenure_start': instance.tenureStart,
  'tenure_volume_ml': instance.tenureVolumeMl,
  'today_volume_ml': instance.todayVolumeMl,
};

HandlerPartnerDeviceListResponse _$HandlerPartnerDeviceListResponseFromJson(
  Map<String, dynamic> json,
) => HandlerPartnerDeviceListResponse(
  items:
      (json['items'] as List<dynamic>?)
          ?.map(
            (e) => HandlerPartnerDeviceItem.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      [],
  total: (json['total'] as num?)?.toInt(),
);

Map<String, dynamic> _$HandlerPartnerDeviceListResponseToJson(
  HandlerPartnerDeviceListResponse instance,
) => <String, dynamic>{
  'items': instance.items?.map((e) => e.toJson()).toList(),
  'total': instance.total,
};

HandlerPartnerFinanceSummaryResponse
_$HandlerPartnerFinanceSummaryResponseFromJson(Map<String, dynamic> json) =>
    HandlerPartnerFinanceSummaryResponse(
      appliableCents: (json['appliable_cents'] as num?)?.toInt(),
      minWithdrawCents: (json['min_withdraw_cents'] as num?)?.toInt(),
      payoutReadiness: json['payout_readiness'] == null
          ? null
          : HandlerPartnerPayoutReadinessDTO.fromJson(
              json['payout_readiness'] as Map<String, dynamic>,
            ),
      settledCents: (json['settled_cents'] as num?)?.toInt(),
      settlingCents: (json['settling_cents'] as num?)?.toInt(),
      unsettledCents: (json['unsettled_cents'] as num?)?.toInt(),
      withdrawalEligibility: json['withdrawal_eligibility'] == null
          ? null
          : HandlerPartnerWithdrawalEligibilityDTO.fromJson(
              json['withdrawal_eligibility'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$HandlerPartnerFinanceSummaryResponseToJson(
  HandlerPartnerFinanceSummaryResponse instance,
) => <String, dynamic>{
  'appliable_cents': instance.appliableCents,
  'min_withdraw_cents': instance.minWithdrawCents,
  'payout_readiness': instance.payoutReadiness?.toJson(),
  'settled_cents': instance.settledCents,
  'settling_cents': instance.settlingCents,
  'unsettled_cents': instance.unsettledCents,
  'withdrawal_eligibility': instance.withdrawalEligibility?.toJson(),
};

HandlerPartnerHomeResponse _$HandlerPartnerHomeResponseFromJson(
  Map<String, dynamic> json,
) => HandlerPartnerHomeResponse(
  appliableCents: (json['appliable_cents'] as num?)?.toInt(),
  code: json['code'] as String?,
  deviceCount: (json['device_count'] as num?)?.toInt(),
  maintenanceCount: (json['maintenance_count'] as num?)?.toInt(),
  minWithdrawCents: (json['min_withdraw_cents'] as num?)?.toInt(),
  monthOrderCount: (json['month_order_count'] as num?)?.toInt(),
  name: json['name'] as String?,
  partnerId: (json['partner_id'] as num?)?.toInt(),
  partnerType: json['partner_type'] as String?,
  payoutReadiness: json['payout_readiness'] == null
      ? null
      : HandlerPartnerPayoutReadinessDTO.fromJson(
          json['payout_readiness'] as Map<String, dynamic>,
        ),
  phone: json['phone'] as String?,
  settledCents: (json['settled_cents'] as num?)?.toInt(),
  settlingCents: (json['settling_cents'] as num?)?.toInt(),
  todayIncomeCents: (json['today_income_cents'] as num?)?.toInt(),
  todayWaterMl: (json['today_water_ml'] as num?)?.toInt(),
  unsettledCents: (json['unsettled_cents'] as num?)?.toInt(),
  withdrawalEligibility: json['withdrawal_eligibility'] == null
      ? null
      : HandlerPartnerWithdrawalEligibilityDTO.fromJson(
          json['withdrawal_eligibility'] as Map<String, dynamic>,
        ),
  workOrderTodo: (json['work_order_todo'] as num?)?.toInt(),
);

Map<String, dynamic> _$HandlerPartnerHomeResponseToJson(
  HandlerPartnerHomeResponse instance,
) => <String, dynamic>{
  'appliable_cents': instance.appliableCents,
  'code': instance.code,
  'device_count': instance.deviceCount,
  'maintenance_count': instance.maintenanceCount,
  'min_withdraw_cents': instance.minWithdrawCents,
  'month_order_count': instance.monthOrderCount,
  'name': instance.name,
  'partner_id': instance.partnerId,
  'partner_type': instance.partnerType,
  'payout_readiness': instance.payoutReadiness?.toJson(),
  'phone': instance.phone,
  'settled_cents': instance.settledCents,
  'settling_cents': instance.settlingCents,
  'today_income_cents': instance.todayIncomeCents,
  'today_water_ml': instance.todayWaterMl,
  'unsettled_cents': instance.unsettledCents,
  'withdrawal_eligibility': instance.withdrawalEligibility?.toJson(),
  'work_order_todo': instance.workOrderTodo,
};

HandlerPartnerICCardLedgerItem _$HandlerPartnerICCardLedgerItemFromJson(
  Map<String, dynamic> json,
) => HandlerPartnerICCardLedgerItem(
  amountCents: (json['amount_cents'] as num?)?.toInt(),
  balanceCents: (json['balance_cents'] as num?)?.toInt(),
  occurredAt: json['occurred_at'] as String?,
  remark: json['remark'] as String?,
  type: json['type'] as String?,
);

Map<String, dynamic> _$HandlerPartnerICCardLedgerItemToJson(
  HandlerPartnerICCardLedgerItem instance,
) => <String, dynamic>{
  'amount_cents': instance.amountCents,
  'balance_cents': instance.balanceCents,
  'occurred_at': instance.occurredAt,
  'remark': instance.remark,
  'type': instance.type,
};

HandlerPartnerICCardRechargeRequest
_$HandlerPartnerICCardRechargeRequestFromJson(Map<String, dynamic> json) =>
    HandlerPartnerICCardRechargeRequest(
      amountCents: (json['amount_cents'] as num).toInt(),
      paymentMethod: handlerPartnerICCardRechargeRequestPaymentMethodFromJson(
        json['payment_method'],
      ),
    );

Map<String, dynamic> _$HandlerPartnerICCardRechargeRequestToJson(
  HandlerPartnerICCardRechargeRequest instance,
) => <String, dynamic>{
  'amount_cents': instance.amountCents,
  'payment_method': handlerPartnerICCardRechargeRequestPaymentMethodToJson(
    instance.paymentMethod,
  ),
};

HandlerPartnerICCardResponse _$HandlerPartnerICCardResponseFromJson(
  Map<String, dynamic> json,
) => HandlerPartnerICCardResponse(
  balanceCents: (json['balance_cents'] as num?)?.toInt(),
  canRecharge: json['can_recharge'] as bool?,
  cardNo: json['card_no'] as String?,
  recentLedgers:
      (json['recent_ledgers'] as List<dynamic>?)
          ?.map(
            (e) => HandlerPartnerICCardLedgerItem.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList() ??
      [],
  status: handlerPartnerICCardResponseStatusNullableFromJson(json['status']),
);

Map<String, dynamic> _$HandlerPartnerICCardResponseToJson(
  HandlerPartnerICCardResponse instance,
) => <String, dynamic>{
  'balance_cents': instance.balanceCents,
  'can_recharge': instance.canRecharge,
  'card_no': instance.cardNo,
  'recent_ledgers': instance.recentLedgers?.map((e) => e.toJson()).toList(),
  'status': handlerPartnerICCardResponseStatusNullableToJson(instance.status),
};

HandlerPartnerLoginRequest _$HandlerPartnerLoginRequestFromJson(
  Map<String, dynamic> json,
) => HandlerPartnerLoginRequest(
  loginAccount: json['login_account'] as String?,
  password: json['password'] as String?,
);

Map<String, dynamic> _$HandlerPartnerLoginRequestToJson(
  HandlerPartnerLoginRequest instance,
) => <String, dynamic>{
  'login_account': instance.loginAccount,
  'password': instance.password,
};

HandlerPartnerLoginResponse _$HandlerPartnerLoginResponseFromJson(
  Map<String, dynamic> json,
) => HandlerPartnerLoginResponse(
  partner: json['partner'] == null
      ? null
      : HandlerPartnerProfile.fromJson(json['partner'] as Map<String, dynamic>),
  token: json['token'] as String?,
);

Map<String, dynamic> _$HandlerPartnerLoginResponseToJson(
  HandlerPartnerLoginResponse instance,
) => <String, dynamic>{
  'partner': instance.partner?.toJson(),
  'token': instance.token,
};

HandlerPartnerOrderItem _$HandlerPartnerOrderItemFromJson(
  Map<String, dynamic> json,
) => HandlerPartnerOrderItem(
  actualVolumeMl: (json['actual_volume_ml'] as num?)?.toInt(),
  completedAt: json['completed_at'] as String?,
  deviceId: (json['device_id'] as num?)?.toInt(),
  deviceName: json['device_name'] as String?,
  deviceSn: json['device_sn'] as String?,
  orderNo: json['order_no'] as String?,
  profitAmountCents: (json['profit_amount_cents'] as num?)?.toInt(),
  totalCents: (json['total_cents'] as num?)?.toInt(),
  waterType: json['water_type'] as String?,
);

Map<String, dynamic> _$HandlerPartnerOrderItemToJson(
  HandlerPartnerOrderItem instance,
) => <String, dynamic>{
  'actual_volume_ml': instance.actualVolumeMl,
  'completed_at': instance.completedAt,
  'device_id': instance.deviceId,
  'device_name': instance.deviceName,
  'device_sn': instance.deviceSn,
  'order_no': instance.orderNo,
  'profit_amount_cents': instance.profitAmountCents,
  'total_cents': instance.totalCents,
  'water_type': instance.waterType,
};

HandlerPartnerOrderListResponse _$HandlerPartnerOrderListResponseFromJson(
  Map<String, dynamic> json,
) => HandlerPartnerOrderListResponse(
  items:
      (json['items'] as List<dynamic>?)
          ?.map(
            (e) => HandlerPartnerOrderItem.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      [],
  total: (json['total'] as num?)?.toInt(),
);

Map<String, dynamic> _$HandlerPartnerOrderListResponseToJson(
  HandlerPartnerOrderListResponse instance,
) => <String, dynamic>{
  'items': instance.items?.map((e) => e.toJson()).toList(),
  'total': instance.total,
};

HandlerPartnerPaymentMethodsResponse
_$HandlerPartnerPaymentMethodsResponseFromJson(Map<String, dynamic> json) =>
    HandlerPartnerPaymentMethodsResponse(
      paymentMethods:
          handlerPartnerPaymentMethodsResponsePaymentMethodsListFromJson(
            json['payment_methods'] as List?,
          ),
    );

Map<String, dynamic> _$HandlerPartnerPaymentMethodsResponseToJson(
  HandlerPartnerPaymentMethodsResponse instance,
) => <String, dynamic>{
  'payment_methods':
      handlerPartnerPaymentMethodsResponsePaymentMethodsListToJson(
        instance.paymentMethods,
      ),
};

HandlerPartnerPayoutAccountItem _$HandlerPartnerPayoutAccountItemFromJson(
  Map<String, dynamic> json,
) => HandlerPartnerPayoutAccountItem(
  accountLast4: json['account_last4'] as String?,
  bankCode: json['bank_code'] as String?,
  bankName: json['bank_name'] as String?,
  changeLog:
      (json['change_log'] as List<dynamic>?)
          ?.map(
            (e) => HandlerPartnerPayoutChangeLogItem.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList() ??
      [],
  email: json['email'] as String?,
  hasTaxId: json['has_tax_id'] as bool?,
  holderName: json['holder_name'] as String?,
  partnerId: (json['partner_id'] as num?)?.toInt(),
  providerActive: json['provider_active'] as bool?,
  providerExtra: json['provider_extra'] as Map<String, dynamic>?,
  providerFailureCode: json['provider_failure_code'] as String?,
  providerRequirements: json['provider_requirements'] == null
      ? null
      : HandlerPartnerRecipientRequirements.fromJson(
          json['provider_requirements'] as Map<String, dynamic>,
        ),
  providerSyncedAt: json['provider_synced_at'] as String?,
  recipientName: json['recipient_name'] as String?,
  recipientType: json['recipient_type'] as String?,
  registered: json['registered'] as bool?,
  updatedAt: json['updated_at'] as String?,
  updatedByName: json['updated_by_name'] as String?,
  verifyStatus: json['verify_status'] as String?,
);

Map<String, dynamic> _$HandlerPartnerPayoutAccountItemToJson(
  HandlerPartnerPayoutAccountItem instance,
) => <String, dynamic>{
  'account_last4': instance.accountLast4,
  'bank_code': instance.bankCode,
  'bank_name': instance.bankName,
  'change_log': instance.changeLog?.map((e) => e.toJson()).toList(),
  'email': instance.email,
  'has_tax_id': instance.hasTaxId,
  'holder_name': instance.holderName,
  'partner_id': instance.partnerId,
  'provider_active': instance.providerActive,
  'provider_extra': instance.providerExtra,
  'provider_failure_code': instance.providerFailureCode,
  'provider_requirements': instance.providerRequirements?.toJson(),
  'provider_synced_at': instance.providerSyncedAt,
  'recipient_name': instance.recipientName,
  'recipient_type': instance.recipientType,
  'registered': instance.registered,
  'updated_at': instance.updatedAt,
  'updated_by_name': instance.updatedByName,
  'verify_status': instance.verifyStatus,
};

HandlerPartnerPayoutAccountSaveRequest
_$HandlerPartnerPayoutAccountSaveRequestFromJson(Map<String, dynamic> json) =>
    HandlerPartnerPayoutAccountSaveRequest(
      accountNo: json['account_no'] as String?,
      bankCode: json['bank_code'] as String,
      clearTaxId: json['clear_tax_id'] as bool?,
      email: json['email'] as String?,
      holderName: json['holder_name'] as String,
      providerExtra: json['provider_extra'] as Map<String, dynamic>?,
      recipientName: json['recipient_name'] as String,
      recipientType:
          handlerPartnerPayoutAccountSaveRequestRecipientTypeFromJson(
            json['recipient_type'],
          ),
      taxId: json['tax_id'] as String?,
    );

Map<String, dynamic> _$HandlerPartnerPayoutAccountSaveRequestToJson(
  HandlerPartnerPayoutAccountSaveRequest instance,
) => <String, dynamic>{
  'account_no': instance.accountNo,
  'bank_code': instance.bankCode,
  'clear_tax_id': instance.clearTaxId,
  'email': instance.email,
  'holder_name': instance.holderName,
  'provider_extra': instance.providerExtra,
  'recipient_name': instance.recipientName,
  'recipient_type': handlerPartnerPayoutAccountSaveRequestRecipientTypeToJson(
    instance.recipientType,
  ),
  'tax_id': instance.taxId,
};

HandlerPartnerPayoutChangeLogItem _$HandlerPartnerPayoutChangeLogItemFromJson(
  Map<String, dynamic> json,
) => HandlerPartnerPayoutChangeLogItem(
  after: json['after'] as Map<String, dynamic>?,
  before: json['before'] as Map<String, dynamic>?,
  id: (json['id'] as num?)?.toInt(),
  operatorName: json['operator_name'] as String?,
  operatorType: json['operator_type'] as String?,
  source: json['source'] as String?,
  time: json['time'] as String?,
);

Map<String, dynamic> _$HandlerPartnerPayoutChangeLogItemToJson(
  HandlerPartnerPayoutChangeLogItem instance,
) => <String, dynamic>{
  'after': instance.after,
  'before': instance.before,
  'id': instance.id,
  'operator_name': instance.operatorName,
  'operator_type': instance.operatorType,
  'source': instance.source,
  'time': instance.time,
};

HandlerPartnerPayoutReadinessDTO _$HandlerPartnerPayoutReadinessDTOFromJson(
  Map<String, dynamic> json,
) => HandlerPartnerPayoutReadinessDTO(
  blockers:
      (json['blockers'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
  ready: json['ready'] as bool?,
);

Map<String, dynamic> _$HandlerPartnerPayoutReadinessDTOToJson(
  HandlerPartnerPayoutReadinessDTO instance,
) => <String, dynamic>{'blockers': instance.blockers, 'ready': instance.ready};

HandlerPartnerProfile _$HandlerPartnerProfileFromJson(
  Map<String, dynamic> json,
) => HandlerPartnerProfile(
  code: json['code'] as String?,
  id: (json['id'] as num?)?.toInt(),
  loginAccount: json['login_account'] as String?,
  name: json['name'] as String?,
  phone: json['phone'] as String?,
  status: json['status'] as String?,
  type: json['type'] as String?,
);

Map<String, dynamic> _$HandlerPartnerProfileToJson(
  HandlerPartnerProfile instance,
) => <String, dynamic>{
  'code': instance.code,
  'id': instance.id,
  'login_account': instance.loginAccount,
  'name': instance.name,
  'phone': instance.phone,
  'status': instance.status,
  'type': instance.type,
};

HandlerPartnerRecipientFieldRequirement
_$HandlerPartnerRecipientFieldRequirementFromJson(Map<String, dynamic> json) =>
    HandlerPartnerRecipientFieldRequirement(
      key: json['key'] as String?,
      label: json['label'] as String?,
      required: json['required'] as bool?,
    );

Map<String, dynamic> _$HandlerPartnerRecipientFieldRequirementToJson(
  HandlerPartnerRecipientFieldRequirement instance,
) => <String, dynamic>{
  'key': instance.key,
  'label': instance.label,
  'required': instance.required,
};

HandlerPartnerRecipientRequirements
_$HandlerPartnerRecipientRequirementsFromJson(Map<String, dynamic> json) =>
    HandlerPartnerRecipientRequirements(
      conditionalFields:
          (json['conditional_fields'] as List<dynamic>?)
              ?.map(
                (e) => HandlerPartnerRecipientFieldRequirement.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          [],
      optionalFields:
          (json['optional_fields'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      provider: json['provider'] as String?,
      requiredFields:
          (json['required_fields'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
    );

Map<String, dynamic> _$HandlerPartnerRecipientRequirementsToJson(
  HandlerPartnerRecipientRequirements instance,
) => <String, dynamic>{
  'conditional_fields': instance.conditionalFields
      ?.map((e) => e.toJson())
      .toList(),
  'optional_fields': instance.optionalFields,
  'provider': instance.provider,
  'required_fields': instance.requiredFields,
};

HandlerPartnerUploadResponse _$HandlerPartnerUploadResponseFromJson(
  Map<String, dynamic> json,
) => HandlerPartnerUploadResponse(url: json['url'] as String?);

Map<String, dynamic> _$HandlerPartnerUploadResponseToJson(
  HandlerPartnerUploadResponse instance,
) => <String, dynamic>{'url': instance.url};

HandlerPartnerWaterOrderBrief _$HandlerPartnerWaterOrderBriefFromJson(
  Map<String, dynamic> json,
) => HandlerPartnerWaterOrderBrief(
  actualVolumeMl: (json['actual_volume_ml'] as num?)?.toInt(),
  completedAt: json['completed_at'] as String?,
  orderNo: json['order_no'] as String?,
  profitAmountCents: (json['profit_amount_cents'] as num?)?.toInt(),
  totalCents: (json['total_cents'] as num?)?.toInt(),
  waterType: json['water_type'] as String?,
);

Map<String, dynamic> _$HandlerPartnerWaterOrderBriefToJson(
  HandlerPartnerWaterOrderBrief instance,
) => <String, dynamic>{
  'actual_volume_ml': instance.actualVolumeMl,
  'completed_at': instance.completedAt,
  'order_no': instance.orderNo,
  'profit_amount_cents': instance.profitAmountCents,
  'total_cents': instance.totalCents,
  'water_type': instance.waterType,
};

HandlerPartnerWithdrawalEligibilityDTO
_$HandlerPartnerWithdrawalEligibilityDTOFromJson(Map<String, dynamic> json) =>
    HandlerPartnerWithdrawalEligibilityDTO(
      blockers:
          (json['blockers'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      eligible: json['eligible'] as bool?,
    );

Map<String, dynamic> _$HandlerPartnerWithdrawalEligibilityDTOToJson(
  HandlerPartnerWithdrawalEligibilityDTO instance,
) => <String, dynamic>{
  'blockers': instance.blockers,
  'eligible': instance.eligible,
};

HandlerPartnerWorkOrderBrief _$HandlerPartnerWorkOrderBriefFromJson(
  Map<String, dynamic> json,
) => HandlerPartnerWorkOrderBrief(
  createdAt: json['created_at'] as String?,
  id: (json['id'] as num?)?.toInt(),
  no: json['no'] as String?,
  problemType: json['problem_type'] as String?,
  status: json['status'] as String?,
);

Map<String, dynamic> _$HandlerPartnerWorkOrderBriefToJson(
  HandlerPartnerWorkOrderBrief instance,
) => <String, dynamic>{
  'created_at': instance.createdAt,
  'id': instance.id,
  'no': instance.no,
  'problem_type': instance.problemType,
  'status': instance.status,
};

HandlerPartnerWorkOrderCreateRequest
_$HandlerPartnerWorkOrderCreateRequestFromJson(Map<String, dynamic> json) =>
    HandlerPartnerWorkOrderCreateRequest(
      attachmentUrls:
          (json['attachment_urls'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      description: json['description'] as String,
      deviceId: (json['device_id'] as num).toInt(),
      problemType: handlerPartnerWorkOrderCreateRequestProblemTypeFromJson(
        json['problem_type'],
      ),
    );

Map<String, dynamic> _$HandlerPartnerWorkOrderCreateRequestToJson(
  HandlerPartnerWorkOrderCreateRequest instance,
) => <String, dynamic>{
  'attachment_urls': instance.attachmentUrls,
  'description': instance.description,
  'device_id': instance.deviceId,
  'problem_type': handlerPartnerWorkOrderCreateRequestProblemTypeToJson(
    instance.problemType,
  ),
};

HandlerPartnerWorkOrderListResponse
_$HandlerPartnerWorkOrderListResponseFromJson(Map<String, dynamic> json) =>
    HandlerPartnerWorkOrderListResponse(
      items:
          (json['items'] as List<dynamic>?)
              ?.map(
                (e) => HandlerWorkOrderAdminSummary.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          [],
      total: (json['total'] as num?)?.toInt(),
    );

Map<String, dynamic> _$HandlerPartnerWorkOrderListResponseToJson(
  HandlerPartnerWorkOrderListResponse instance,
) => <String, dynamic>{
  'items': instance.items?.map((e) => e.toJson()).toList(),
  'total': instance.total,
};

HandlerPushTokenDeleteRequest _$HandlerPushTokenDeleteRequestFromJson(
  Map<String, dynamic> json,
) => HandlerPushTokenDeleteRequest(token: json['token'] as String);

Map<String, dynamic> _$HandlerPushTokenDeleteRequestToJson(
  HandlerPushTokenDeleteRequest instance,
) => <String, dynamic>{'token': instance.token};

HandlerPushTokenSaveRequest _$HandlerPushTokenSaveRequestFromJson(
  Map<String, dynamic> json,
) => HandlerPushTokenSaveRequest(
  appVersion: json['app_version'] as String?,
  locale: handlerPushTokenSaveRequestLocaleFromJson(json['locale']),
  platform: handlerPushTokenSaveRequestPlatformFromJson(json['platform']),
  token: json['token'] as String,
);

Map<String, dynamic> _$HandlerPushTokenSaveRequestToJson(
  HandlerPushTokenSaveRequest instance,
) => <String, dynamic>{
  'app_version': instance.appVersion,
  'locale': handlerPushTokenSaveRequestLocaleToJson(instance.locale),
  'platform': handlerPushTokenSaveRequestPlatformToJson(instance.platform),
  'token': instance.token,
};

HandlerRechargePaymentSessionResponse
_$HandlerRechargePaymentSessionResponseFromJson(Map<String, dynamic> json) =>
    HandlerRechargePaymentSessionResponse(
      amount: (json['amount'] as num?)?.toDouble(),
      clientSecret: json['client_secret'] as String?,
      countryCode: json['country_code'] as String?,
      currency: json['currency'] as String?,
      paymentIntentId: json['payment_intent_id'] as String?,
      paymentMethods:
          (json['payment_methods'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      provider: handlerRechargePaymentSessionResponseProviderNullableFromJson(
        json['provider'],
      ),
    );

Map<String, dynamic> _$HandlerRechargePaymentSessionResponseToJson(
  HandlerRechargePaymentSessionResponse instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'client_secret': instance.clientSecret,
  'country_code': instance.countryCode,
  'currency': instance.currency,
  'payment_intent_id': instance.paymentIntentId,
  'payment_methods': instance.paymentMethods,
  'provider': handlerRechargePaymentSessionResponseProviderNullableToJson(
    instance.provider,
  ),
};

HandlerRegionPathNode _$HandlerRegionPathNodeFromJson(
  Map<String, dynamic> json,
) => HandlerRegionPathNode(
  code: json['code'] as String?,
  id: (json['id'] as num?)?.toInt(),
  level: json['level'] as String?,
  name: json['name'] as String?,
  nameEn: json['name_en'] as String?,
  nameTh: json['name_th'] as String?,
);

Map<String, dynamic> _$HandlerRegionPathNodeToJson(
  HandlerRegionPathNode instance,
) => <String, dynamic>{
  'code': instance.code,
  'id': instance.id,
  'level': instance.level,
  'name': instance.name,
  'name_en': instance.nameEn,
  'name_th': instance.nameTh,
};

HandlerRegionPathResponse _$HandlerRegionPathResponseFromJson(
  Map<String, dynamic> json,
) => HandlerRegionPathResponse(
  district: json['district'] == null
      ? null
      : HandlerRegionPathNode.fromJson(
          json['district'] as Map<String, dynamic>,
        ),
  province: json['province'] == null
      ? null
      : HandlerRegionPathNode.fromJson(
          json['province'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$HandlerRegionPathResponseToJson(
  HandlerRegionPathResponse instance,
) => <String, dynamic>{
  'district': instance.district?.toJson(),
  'province': instance.province?.toJson(),
};

HandlerWithdrawalAdminDetailResponse
_$HandlerWithdrawalAdminDetailResponseFromJson(
  Map<String, dynamic> json,
) => HandlerWithdrawalAdminDetailResponse(
  adjustReason: json['adjust_reason'] as String?,
  appliedAmountCents: (json['applied_amount_cents'] as num?)?.toInt(),
  appliedAt: json['applied_at'] as String?,
  approvalCapCents: (json['approval_cap_cents'] as num?)?.toInt(),
  approvedAmountCents: (json['approved_amount_cents'] as num?)?.toInt(),
  approvedAt: json['approved_at'] as String?,
  attempts:
      (json['attempts'] as List<dynamic>?)
          ?.map(
            (e) => HandlerWithdrawalAttemptItem.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList() ??
      [],
  bills:
      (json['bills'] as List<dynamic>?)
          ?.map(
            (e) =>
                HandlerWithdrawalBillItem.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      [],
  events:
      (json['events'] as List<dynamic>?)
          ?.map(
            (e) =>
                HandlerWithdrawalEventItem.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      [],
  failedAt: json['failed_at'] as String?,
  id: (json['id'] as num?)?.toInt(),
  minWithdrawCents: (json['min_withdraw_cents'] as num?)?.toInt(),
  no: json['no'] as String?,
  paidAt: json['paid_at'] as String?,
  partnerCode: json['partner_code'] as String?,
  partnerId: (json['partner_id'] as num?)?.toInt(),
  partnerName: json['partner_name'] as String?,
  partnerType: json['partner_type'] as String?,
  payAmountCents: (json['pay_amount_cents'] as num?)?.toInt(),
  payoutReadiness: json['payout_readiness'] == null
      ? null
      : HandlerWithdrawalReadinessDTO.fromJson(
          json['payout_readiness'] as Map<String, dynamic>,
        ),
  payoutSnapshot: json['payout_snapshot'] as Map<String, dynamic>?,
  providerTransferNo: json['provider_transfer_no'] as String?,
  rejectReason: json['reject_reason'] as String?,
  status: json['status'] as String?,
);

Map<String, dynamic> _$HandlerWithdrawalAdminDetailResponseToJson(
  HandlerWithdrawalAdminDetailResponse instance,
) => <String, dynamic>{
  'adjust_reason': instance.adjustReason,
  'applied_amount_cents': instance.appliedAmountCents,
  'applied_at': instance.appliedAt,
  'approval_cap_cents': instance.approvalCapCents,
  'approved_amount_cents': instance.approvedAmountCents,
  'approved_at': instance.approvedAt,
  'attempts': instance.attempts?.map((e) => e.toJson()).toList(),
  'bills': instance.bills?.map((e) => e.toJson()).toList(),
  'events': instance.events?.map((e) => e.toJson()).toList(),
  'failed_at': instance.failedAt,
  'id': instance.id,
  'min_withdraw_cents': instance.minWithdrawCents,
  'no': instance.no,
  'paid_at': instance.paidAt,
  'partner_code': instance.partnerCode,
  'partner_id': instance.partnerId,
  'partner_name': instance.partnerName,
  'partner_type': instance.partnerType,
  'pay_amount_cents': instance.payAmountCents,
  'payout_readiness': instance.payoutReadiness?.toJson(),
  'payout_snapshot': instance.payoutSnapshot,
  'provider_transfer_no': instance.providerTransferNo,
  'reject_reason': instance.rejectReason,
  'status': instance.status,
};

HandlerWithdrawalAdminItem _$HandlerWithdrawalAdminItemFromJson(
  Map<String, dynamic> json,
) => HandlerWithdrawalAdminItem(
  adjustReason: json['adjust_reason'] as String?,
  appliedAmountCents: (json['applied_amount_cents'] as num?)?.toInt(),
  appliedAt: json['applied_at'] as String?,
  approvedAmountCents: (json['approved_amount_cents'] as num?)?.toInt(),
  approvedAt: json['approved_at'] as String?,
  failedAt: json['failed_at'] as String?,
  id: (json['id'] as num?)?.toInt(),
  minWithdrawCents: (json['min_withdraw_cents'] as num?)?.toInt(),
  no: json['no'] as String?,
  paidAt: json['paid_at'] as String?,
  partnerCode: json['partner_code'] as String?,
  partnerId: (json['partner_id'] as num?)?.toInt(),
  partnerName: json['partner_name'] as String?,
  partnerType: json['partner_type'] as String?,
  payAmountCents: (json['pay_amount_cents'] as num?)?.toInt(),
  payoutReadiness: json['payout_readiness'] == null
      ? null
      : HandlerWithdrawalReadinessDTO.fromJson(
          json['payout_readiness'] as Map<String, dynamic>,
        ),
  payoutSnapshot: json['payout_snapshot'] as Map<String, dynamic>?,
  providerTransferNo: json['provider_transfer_no'] as String?,
  rejectReason: json['reject_reason'] as String?,
  status: json['status'] as String?,
);

Map<String, dynamic> _$HandlerWithdrawalAdminItemToJson(
  HandlerWithdrawalAdminItem instance,
) => <String, dynamic>{
  'adjust_reason': instance.adjustReason,
  'applied_amount_cents': instance.appliedAmountCents,
  'applied_at': instance.appliedAt,
  'approved_amount_cents': instance.approvedAmountCents,
  'approved_at': instance.approvedAt,
  'failed_at': instance.failedAt,
  'id': instance.id,
  'min_withdraw_cents': instance.minWithdrawCents,
  'no': instance.no,
  'paid_at': instance.paidAt,
  'partner_code': instance.partnerCode,
  'partner_id': instance.partnerId,
  'partner_name': instance.partnerName,
  'partner_type': instance.partnerType,
  'pay_amount_cents': instance.payAmountCents,
  'payout_readiness': instance.payoutReadiness?.toJson(),
  'payout_snapshot': instance.payoutSnapshot,
  'provider_transfer_no': instance.providerTransferNo,
  'reject_reason': instance.rejectReason,
  'status': instance.status,
};

HandlerWithdrawalAdminListResponse _$HandlerWithdrawalAdminListResponseFromJson(
  Map<String, dynamic> json,
) => HandlerWithdrawalAdminListResponse(
  items:
      (json['items'] as List<dynamic>?)
          ?.map(
            (e) =>
                HandlerWithdrawalAdminItem.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      [],
  total: (json['total'] as num?)?.toInt(),
);

Map<String, dynamic> _$HandlerWithdrawalAdminListResponseToJson(
  HandlerWithdrawalAdminListResponse instance,
) => <String, dynamic>{
  'items': instance.items?.map((e) => e.toJson()).toList(),
  'total': instance.total,
};

HandlerWithdrawalAttemptItem _$HandlerWithdrawalAttemptItemFromJson(
  Map<String, dynamic> json,
) => HandlerWithdrawalAttemptItem(
  amountCents: (json['amount_cents'] as num?)?.toInt(),
  attemptNo: (json['attempt_no'] as num?)?.toInt(),
  createdAt: json['created_at'] as String?,
  failureReason: json['failure_reason'] as String?,
  id: (json['id'] as num?)?.toInt(),
  idempotencyKey: json['idempotency_key'] as String?,
  provider: json['provider'] as String?,
  providerTransferNo: json['provider_transfer_no'] as String?,
  status: json['status'] as String?,
);

Map<String, dynamic> _$HandlerWithdrawalAttemptItemToJson(
  HandlerWithdrawalAttemptItem instance,
) => <String, dynamic>{
  'amount_cents': instance.amountCents,
  'attempt_no': instance.attemptNo,
  'created_at': instance.createdAt,
  'failure_reason': instance.failureReason,
  'id': instance.id,
  'idempotency_key': instance.idempotencyKey,
  'provider': instance.provider,
  'provider_transfer_no': instance.providerTransferNo,
  'status': instance.status,
};

HandlerWithdrawalBillItem _$HandlerWithdrawalBillItemFromJson(
  Map<String, dynamic> json,
) => HandlerWithdrawalBillItem(
  amountCents: (json['amount_cents'] as num?)?.toInt(),
  billNo: json['bill_no'] as String?,
  businessDate: json['business_date'] as String?,
  mineralVolumeMl: (json['mineral_volume_ml'] as num?)?.toInt(),
  orderCount: (json['order_count'] as num?)?.toInt(),
  pureVolumeMl: (json['pure_volume_ml'] as num?)?.toInt(),
);

Map<String, dynamic> _$HandlerWithdrawalBillItemToJson(
  HandlerWithdrawalBillItem instance,
) => <String, dynamic>{
  'amount_cents': instance.amountCents,
  'bill_no': instance.billNo,
  'business_date': instance.businessDate,
  'mineral_volume_ml': instance.mineralVolumeMl,
  'order_count': instance.orderCount,
  'pure_volume_ml': instance.pureVolumeMl,
};

HandlerWithdrawalEventItem _$HandlerWithdrawalEventItemFromJson(
  Map<String, dynamic> json,
) => HandlerWithdrawalEventItem(
  createdAt: json['created_at'] as String?,
  eventType: json['event_type'] as String?,
  note: json['note'] as String?,
  operatorName: json['operator_name'] as String?,
  operatorType: json['operator_type'] as String?,
);

Map<String, dynamic> _$HandlerWithdrawalEventItemToJson(
  HandlerWithdrawalEventItem instance,
) => <String, dynamic>{
  'created_at': instance.createdAt,
  'event_type': instance.eventType,
  'note': instance.note,
  'operator_name': instance.operatorName,
  'operator_type': instance.operatorType,
};

HandlerWithdrawalReadinessDTO _$HandlerWithdrawalReadinessDTOFromJson(
  Map<String, dynamic> json,
) => HandlerWithdrawalReadinessDTO(
  blockers:
      (json['blockers'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
  ready: json['ready'] as bool?,
);

Map<String, dynamic> _$HandlerWithdrawalReadinessDTOToJson(
  HandlerWithdrawalReadinessDTO instance,
) => <String, dynamic>{'blockers': instance.blockers, 'ready': instance.ready};

HandlerWorkOrderAdminDetailResponse
_$HandlerWorkOrderAdminDetailResponseFromJson(
  Map<String, dynamic> json,
) => HandlerWorkOrderAdminDetailResponse(
  alarmTypes:
      (json['alarm_types'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      [],
  assignedAt: json['assigned_at'] as String?,
  assigneeId: (json['assignee_id'] as num?)?.toInt(),
  assigneeName: json['assignee_name'] as String?,
  assigneePhone: json['assignee_phone'] as String?,
  attachmentUrls:
      (json['attachment_urls'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      [],
  closeReason: json['close_reason'] as String?,
  closedAt: json['closed_at'] as String?,
  completedAt: json['completed_at'] as String?,
  createdAt: json['created_at'] as String?,
  creatorId: (json['creator_id'] as num?)?.toInt(),
  creatorName: json['creator_name'] as String?,
  description: json['description'] as String?,
  deviceId: (json['device_id'] as num?)?.toInt(),
  deviceSn: json['device_sn'] as String?,
  events:
      (json['events'] as List<dynamic>?)
          ?.map(
            (e) =>
                HandlerWorkOrderAdminItem.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      [],
  installationDevice: json['installation_device'] == null
      ? null
      : HandlerWorkOrderInstallationDevice.fromJson(
          json['installation_device'] as Map<String, dynamic>,
        ),
  installationPlan: json['installation_plan'] == null
      ? null
      : HandlerWorkOrderInstallationPlan.fromJson(
          json['installation_plan'] as Map<String, dynamic>,
        ),
  installationTargetLocation: json['installation_target_location'] as String?,
  no: json['no'] as String?,
  problemType: json['problem_type'] as String?,
  processingNote: json['processing_note'] as String?,
  processingPhotos:
      (json['processing_photos'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      [],
  receivedAt: json['received_at'] as String?,
  regionCode: json['region_code'] as String?,
  source: json['source'] as String?,
  startedAt: json['started_at'] as String?,
  status: json['status'] as String?,
  transferDestinationReady: json['transfer_destination_ready'] as bool?,
  transferTargetLocation: json['transfer_target_location'] as String?,
);

Map<String, dynamic> _$HandlerWorkOrderAdminDetailResponseToJson(
  HandlerWorkOrderAdminDetailResponse instance,
) => <String, dynamic>{
  'alarm_types': instance.alarmTypes,
  'assigned_at': instance.assignedAt,
  'assignee_id': instance.assigneeId,
  'assignee_name': instance.assigneeName,
  'assignee_phone': instance.assigneePhone,
  'attachment_urls': instance.attachmentUrls,
  'close_reason': instance.closeReason,
  'closed_at': instance.closedAt,
  'completed_at': instance.completedAt,
  'created_at': instance.createdAt,
  'creator_id': instance.creatorId,
  'creator_name': instance.creatorName,
  'description': instance.description,
  'device_id': instance.deviceId,
  'device_sn': instance.deviceSn,
  'events': instance.events?.map((e) => e.toJson()).toList(),
  'installation_device': instance.installationDevice?.toJson(),
  'installation_plan': instance.installationPlan?.toJson(),
  'installation_target_location': instance.installationTargetLocation,
  'no': instance.no,
  'problem_type': instance.problemType,
  'processing_note': instance.processingNote,
  'processing_photos': instance.processingPhotos,
  'received_at': instance.receivedAt,
  'region_code': instance.regionCode,
  'source': instance.source,
  'started_at': instance.startedAt,
  'status': instance.status,
  'transfer_destination_ready': instance.transferDestinationReady,
  'transfer_target_location': instance.transferTargetLocation,
};

HandlerWorkOrderAdminItem _$HandlerWorkOrderAdminItemFromJson(
  Map<String, dynamic> json,
) => HandlerWorkOrderAdminItem(
  createdAt: json['created_at'] as String?,
  eventType: json['event_type'] as String?,
  note: json['note'] as String?,
  operatorName: json['operator_name'] as String?,
  operatorType: json['operator_type'] as String?,
);

Map<String, dynamic> _$HandlerWorkOrderAdminItemToJson(
  HandlerWorkOrderAdminItem instance,
) => <String, dynamic>{
  'created_at': instance.createdAt,
  'event_type': instance.eventType,
  'note': instance.note,
  'operator_name': instance.operatorName,
  'operator_type': instance.operatorType,
};

HandlerWorkOrderAdminSummary _$HandlerWorkOrderAdminSummaryFromJson(
  Map<String, dynamic> json,
) => HandlerWorkOrderAdminSummary(
  address: json['address'] as String?,
  assigneeName: json['assignee_name'] as String?,
  createdAt: json['created_at'] as String?,
  deviceName: json['device_name'] as String?,
  deviceSn: json['device_sn'] as String?,
  installationTargetLocation: json['installation_target_location'] as String?,
  no: json['no'] as String?,
  problemType: json['problem_type'] as String?,
  regionCode: json['region_code'] as String?,
  regionPath: json['region_path'] == null
      ? null
      : HandlerRegionPathResponse.fromJson(
          json['region_path'] as Map<String, dynamic>,
        ),
  source: json['source'] as String?,
  status: json['status'] as String?,
  transferTargetLocation: json['transfer_target_location'] as String?,
);

Map<String, dynamic> _$HandlerWorkOrderAdminSummaryToJson(
  HandlerWorkOrderAdminSummary instance,
) => <String, dynamic>{
  'address': instance.address,
  'assignee_name': instance.assigneeName,
  'created_at': instance.createdAt,
  'device_name': instance.deviceName,
  'device_sn': instance.deviceSn,
  'installation_target_location': instance.installationTargetLocation,
  'no': instance.no,
  'problem_type': instance.problemType,
  'region_code': instance.regionCode,
  'region_path': instance.regionPath?.toJson(),
  'source': instance.source,
  'status': instance.status,
  'transfer_target_location': instance.transferTargetLocation,
};

HandlerWorkOrderInstallationDevice _$HandlerWorkOrderInstallationDeviceFromJson(
  Map<String, dynamic> json,
) => HandlerWorkOrderInstallationDevice(
  filters:
      (json['filters'] as List<dynamic>?)
          ?.map(
            (e) => HandlerWorkOrderInstallationDeviceFilter.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList() ??
      [],
  model: json['model'] as String?,
);

Map<String, dynamic> _$HandlerWorkOrderInstallationDeviceToJson(
  HandlerWorkOrderInstallationDevice instance,
) => <String, dynamic>{
  'filters': instance.filters?.map((e) => e.toJson()).toList(),
  'model': instance.model,
};

HandlerWorkOrderInstallationDeviceFilter
_$HandlerWorkOrderInstallationDeviceFilterFromJson(Map<String, dynamic> json) =>
    HandlerWorkOrderInstallationDeviceFilter(
      module: handlerWorkOrderInstallationDeviceFilterModuleNullableFromJson(
        json['module'],
      ),
      name: json['name'] as String?,
      seq: (json['seq'] as num?)?.toInt(),
    );

Map<String, dynamic> _$HandlerWorkOrderInstallationDeviceFilterToJson(
  HandlerWorkOrderInstallationDeviceFilter instance,
) => <String, dynamic>{
  'module': handlerWorkOrderInstallationDeviceFilterModuleNullableToJson(
    instance.module,
  ),
  'name': instance.name,
  'seq': instance.seq,
};

HandlerWorkOrderInstallationPlan _$HandlerWorkOrderInstallationPlanFromJson(
  Map<String, dynamic> json,
) => HandlerWorkOrderInstallationPlan(
  address: json['address'] as String?,
  deviceName: json['device_name'] as String?,
  latitude: (json['latitude'] as num?)?.toDouble(),
  longitude: (json['longitude'] as num?)?.toDouble(),
  regionCode: json['region_code'] as String?,
);

Map<String, dynamic> _$HandlerWorkOrderInstallationPlanToJson(
  HandlerWorkOrderInstallationPlan instance,
) => <String, dynamic>{
  'address': instance.address,
  'device_name': instance.deviceName,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'region_code': instance.regionCode,
};

PartnerUploadsPost$RequestBody _$PartnerUploadsPost$RequestBodyFromJson(
  Map<String, dynamic> json,
) => PartnerUploadsPost$RequestBody(file: json['file'] as String);

Map<String, dynamic> _$PartnerUploadsPost$RequestBodyToJson(
  PartnerUploadsPost$RequestBody instance,
) => <String, dynamic>{'file': instance.file};
