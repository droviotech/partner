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
