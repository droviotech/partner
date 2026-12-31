import 'package:partner/contracts/payout/payout_models.dart';
import 'package:partner/core/utils/volume_format.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

String partnerTypeLabel(AppLocalizations l10n, String? type) =>
    type == 'agent' ? l10n.partnerAgent : l10n.partnerOwner;

AppStatusTone partnerTypeTone(String? type) =>
    type == 'agent' ? AppStatusTone.purple : AppStatusTone.info;

String ownershipLabel(AppLocalizations l10n, String? ownership) =>
    ownership == 'rental' ? l10n.ownershipRental : l10n.ownershipSelf;

String waterTypeLabel(AppLocalizations l10n, String? waterType) =>
    waterType == 'mineral' ? l10n.waterTypeMineral : l10n.waterTypePure;

String waterVolumeSummary(AppLocalizations l10n, int pureMl, int mineralMl) =>
    '${l10n.waterTypePureShort} ${formatVolumeMl(pureMl, compact: true)} / '
    '${l10n.waterTypeMineralShort} ${formatVolumeMl(mineralMl, compact: true)}';

String networkStatusLabel(AppLocalizations l10n, String? status) =>
    status == 'online' ? l10n.networkOnline : l10n.networkOffline;

String runStatusLabel(AppLocalizations l10n, String? status) {
  switch (status) {
    case 'dispensing':
      return l10n.runDispensing;
    case 'maintenance':
      return l10n.runMaintenance;
    case 'powered_off':
      return l10n.runPoweredOff;
    default:
      return l10n.runStandby;
  }
}

String waterLevelLabel(AppLocalizations l10n, String? level) {
  switch (level) {
    case 'high':
      return l10n.waterLevelHigh;
    case 'medium':
      return l10n.waterLevelMedium;
    case 'low':
      return l10n.waterLevelLow;
    default:
      return '—';
  }
}

AppStatusTone networkStatusTone(String? status) =>
    status == 'online' ? AppStatusTone.success : AppStatusTone.neutral;

AppStatusTone runStatusTone(String? status) {
  switch (status) {
    case 'dispensing':
      return AppStatusTone.info;
    case 'maintenance':
      return AppStatusTone.warning;
    case 'powered_off':
      return AppStatusTone.neutral;
    default:
      return AppStatusTone.success;
  }
}

String workOrderStatusLabel(AppLocalizations l10n, String? status) {
  switch (status) {
    case 'processing':
      return l10n.workOrderProcessing;
    case 'completed':
      return l10n.workOrderCompleted;
    case 'closed':
      return l10n.workOrderClosed;
    default:
      return l10n.workOrderPendingReceive;
  }
}

AppStatusTone workOrderStatusTone(String? status) {
  switch (status) {
    case 'processing':
      return AppStatusTone.info;
    case 'completed':
      return AppStatusTone.success;
    case 'closed':
      return AppStatusTone.neutral;
    default:
      return AppStatusTone.warning;
  }
}

String problemTypeLabel(AppLocalizations l10n, String? type) {
  switch (type) {
    case 'device_fault':
      return l10n.repairProblemDeviceFault;
    case 'filter_expired':
      return l10n.repairProblemFilterExpired;
    case 'no_external_water':
      return l10n.repairProblemNoExternalWater;
    case 'offline':
      return l10n.problemOffline;
    case 'flow_meter_fault':
      return l10n.problemFlowMeterFault;
    case 'low_water_level':
      return l10n.problemLowWaterLevel;
    case 'board_offline':
      return l10n.problemBoardOffline;
    case 'tds_exceeds':
      return l10n.problemTdsExceeds;
    case 'tds_mineral_exceeds':
      return l10n.problemTdsMineralExceeds;
    case 'water_level_abnormal':
      return l10n.problemWaterLevelAbnormal;
    case 'water_meter_read_failure':
      return l10n.problemWaterMeterReadFailure;
    case 'electricity_meter_read_failure':
      return l10n.problemElectricityMeterReadFailure;
    case 'iccard_sync_failure':
      return l10n.problemIccardSyncFailure;
    case 'filter_expiring':
      return l10n.problemFilterExpiring;
    case 'device_installation':
      return l10n.problemDeviceInstallation;
    case 'device_transfer':
      return l10n.problemDeviceTransfer;
    default:
      return l10n.repairProblemOther;
  }
}

String withdrawalStatusLabel(AppLocalizations l10n, String? status) {
  switch (status) {
    case 'paying':
      return l10n.withdrawalStatusPaying;
    case 'paid':
      return l10n.withdrawalStatusPaid;
    case 'pay_failed':
      return l10n.withdrawalStatusFailed;
    case 'rejected':
      return l10n.withdrawalStatusRejected;
    default:
      return l10n.withdrawalStatusPendingApproval;
  }
}

/// 提现记录是否展示打款金额：仅打款中 / 打款成功 / 打款失败展示，待审批与已驳回不展示
bool withdrawalShowsPayAmount(String? status) =>
    status == 'paying' || status == 'paid' || status == 'pay_failed';

AppStatusTone withdrawalStatusTone(String? status) {
  switch (status) {
    case 'paying':
      return AppStatusTone.info;
    case 'paid':
      return AppStatusTone.success;
    case 'pay_failed':
      return AppStatusTone.danger;
    case 'rejected':
      return AppStatusTone.neutral;
    default:
      return AppStatusTone.warning;
  }
}

String messageTypeLabel(AppLocalizations l10n, String? type) {
  switch (type) {
    case 'device_alert':
      return l10n.msgTypeDeviceAlert;
    case 'work_order':
      return l10n.msgTypeWorkOrder;
    case 'announcement':
      return l10n.msgTypeAnnouncement;
    case 'business':
      return l10n.msgTypeBusiness;
    default:
      return l10n.msgTypeAll;
  }
}

String businessMessageSubtypeLabel(AppLocalizations l10n, String? relatedType) {
  switch (relatedType) {
    case 'device':
      return l10n.msgBusinessDevice;
    case 'profit_bill':
      return l10n.msgBusinessProfit;
    case 'withdrawal':
      return l10n.msgBusinessWithdrawal;
    default:
      return l10n.msgTypeBusiness;
  }
}

AppStatusTone messageTypeTone(String? type) {
  switch (type) {
    case 'device_alert':
      return AppStatusTone.warning;
    case 'work_order':
      return AppStatusTone.info;
    case 'business':
      return AppStatusTone.success;
    default:
      return AppStatusTone.neutral;
  }
}

String rechargeStatusLabel(AppLocalizations l10n, String? status) {
  switch (status) {
    case 'paid':
      return l10n.rechargeStatusPaid;
    case 'cancelled':
      return l10n.rechargeStatusCancelled;
    default:
      return l10n.rechargeStatusPending;
  }
}

AppStatusTone rechargeStatusTone(String? status) {
  switch (status) {
    case 'paid':
      return AppStatusTone.success;
    case 'cancelled':
      return AppStatusTone.neutral;
    default:
      return AppStatusTone.warning;
  }
}

String rechargeChannelLabel(AppLocalizations l10n, String? method) {
  switch (method) {
    case 'line_pay':
      return l10n.channelLinePay;
    case 'alipay':
      return l10n.channelAlipay;
    case 'wechat_pay':
      return l10n.channelWechatPay;
    case 'truemoney':
      return l10n.channelTruemoney;
    case 'prompt_pay':
      return l10n.channelPromptPay;
    case 'fps_hkd':
      return l10n.channelFpsHkd;
    case 'fps_cny':
      return l10n.channelFpsCny;
    case 'card':
      return l10n.channelCard;
    default:
      return method ?? '';
  }
}

String payoutBlockersText(AppLocalizations l10n, List<String> blockers) {
  final messages = blockers
      .map((code) {
        switch (code) {
          case 'payout_not_registered':
          case 'payout_recipient_missing':
            return l10n.payoutBlockerRecipientMissing;
          case 'payout_pending_verification':
            return l10n.payoutBlockerPendingVerification;
          case 'payout_verification_failed':
            return l10n.payoutBlockerVerificationFailed;
          case 'payout_inactive':
            return l10n.payoutBlockerInactive;
          case 'payout_provider_error':
            return l10n.payoutBlockerProviderError;
          default:
            return null;
        }
      })
      .whereType<String>()
      .toSet();
  return messages.join('；');
}

/// 按银行编码取当前语言的银行名称，字典未命中时回退后端返回的名称
String payoutBankName(
  List<PartnerBankDto> banks,
  String code,
  String fallback,
) {
  for (final bank in banks) {
    if (bank.code == code) return bank.name;
  }
  if (fallback.trim().isNotEmpty) return fallback;
  return code;
}

/// 收款信息变更记录的来源端
String payoutChangeSourceLabel(AppLocalizations l10n, String? source) {
  switch (source) {
    case 'partner':
      return l10n.payoutChangeSourcePartner;
    case 'web':
      return l10n.payoutChangeSourceWeb;
    default:
      return source ?? '';
  }
}

/// 收款信息变更记录字段的展示顺序，后端 before/after 里是字段键
const _payoutChangeLogFieldOrder = [
  'recipient_type',
  'recipient_name',
  'bank_code',
  'bank_name',
  'account_last4',
  'holder_name',
  'email',
  'has_tax_id',
  'tax_id_last4',
];

/// 收款信息变更记录的具体变动，一行一项「字段: 变更前 → 变更后」
List<String> payoutChangeLogLines(
  AppLocalizations l10n,
  PayoutChangeLogDto log, {
  List<PartnerBankDto> banks = const [],
}) {
  final before = log.before ?? const <String, dynamic>{};
  final after = log.after ?? const <String, dynamic>{};
  final keys = <String>{...before.keys, ...after.keys}
    ..remove('tax_id_changed');
  // 银行编码与银行名称是同一项：优先用 bank_code 查当前语言的银行字典，
  // 历史记录里的 bank_name 是中文快照，仅在缺少编码或字典未命中时兜底
  if (keys.contains('bank_code')) keys.remove('bank_name');
  final orderedKeys = [
    ..._payoutChangeLogFieldOrder.where(keys.contains),
    ...keys.where((key) => !_payoutChangeLogFieldOrder.contains(key)),
  ];
  final lines = <String>[];
  for (final key in orderedKeys) {
    final beforeValue = _payoutChangeLogValue(
      l10n,
      key,
      before[key],
      banks,
      bankNameSnapshot: before['bank_name'],
    );
    final afterValue = _payoutChangeLogValue(
      l10n,
      key,
      after[key],
      banks,
      bankNameSnapshot: after['bank_name'],
    );
    if (beforeValue != afterValue) {
      lines.add(
        '${_payoutChangeLogLabel(l10n, key)}: $beforeValue → $afterValue',
      );
    }
  }
  return lines.isEmpty ? [l10n.payoutChangeNoContent] : lines;
}

String _payoutChangeLogLabel(AppLocalizations l10n, String key) {
  switch (key) {
    case 'recipient_type':
      return l10n.payoutRecipientType;
    case 'recipient_name':
      return l10n.payoutRecipientName;
    case 'bank_code':
    case 'bank_name':
      return l10n.payoutBank;
    case 'account_last4':
      return l10n.payoutAccountNo;
    case 'holder_name':
      return l10n.payoutHolderName;
    case 'email':
      return l10n.payoutEmail;
    case 'has_tax_id':
      return l10n.payoutHasTaxId;
    case 'tax_id_last4':
      return l10n.payoutTaxId;
    default:
      return key;
  }
}

String _payoutChangeLogValue(
  AppLocalizations l10n,
  String key,
  Object? value,
  List<PartnerBankDto> banks, {
  Object? bankNameSnapshot,
}) {
  if (value == null) return '—';
  if (value is String && value.trim().isEmpty) return '—';
  switch (key) {
    case 'recipient_type':
      final code = value.toString();
      if (code == 'individual') return l10n.payoutIndividual;
      if (code == 'corporation') return l10n.payoutCorporation;
      return code;
    case 'has_tax_id':
      return value == true ? l10n.payoutChangeYes : l10n.payoutChangeNo;
    case 'account_last4':
      return '****${value.toString()}';
    case 'bank_code':
      final code = value.toString();
      for (final bank in banks) {
        if (bank.code == code) return bank.name;
      }
      if (bankNameSnapshot is String && bankNameSnapshot.trim().isNotEmpty) {
        return bankNameSnapshot;
      }
      return code;
    default:
      return value.toString();
  }
}

String workOrderEventLabel(AppLocalizations l10n, String? eventType) {
  switch (eventType) {
    case 'created':
      return l10n.workOrderEventCreated;
    case 'assigned':
      return l10n.workOrderEventAssigned;
    case 'received':
      return l10n.workOrderEventReceived;
    case 'started':
      return l10n.workOrderEventStarted;
    case 'completed':
      return l10n.workOrderEventCompleted;
    case 'closed':
      return l10n.workOrderEventClosed;
    default:
      return eventType ?? '';
  }
}

String workOrderSourceLabel(AppLocalizations l10n, String? source) {
  switch (source) {
    case 'partner_report':
      return l10n.workOrderSourcePartnerReport;
    case 'alarm':
      return l10n.workOrderSourceAlarm;
    case 'manual':
      return l10n.workOrderSourceManual;
    default:
      return source ?? '';
  }
}

String withdrawalEventLabel(AppLocalizations l10n, String? eventType) {
  switch (eventType) {
    case 'created':
      return l10n.eventCreated;
    case 'approved':
      return l10n.eventApproved;
    case 'rejected':
      return l10n.eventRejected;
    case 'payment_submitted':
      return l10n.eventPaymentSubmitted;
    case 'paid':
      return l10n.eventPaid;
    case 'pay_failed':
      return l10n.eventPayFailed;
    case 'retried':
      return l10n.eventRetried;
    default:
      return eventType ?? '';
  }
}

String? withdrawalFailureReasonLabel(AppLocalizations l10n, String? reason) {
  final code = reason?.trim() ?? '';
  if (code.isEmpty) return null;

  switch (code) {
    case 'insufficient_balance':
      return l10n.payoutFailureInsufficientBalance;
    case 'invalid_recipient':
      return l10n.payoutFailureInvalidRecipient;
    default:
      if (RegExp(r'^[a-z][a-z0-9_]*$').hasMatch(code)) {
        return l10n.withdrawalStatusFailed;
      }
      return code;
  }
}
