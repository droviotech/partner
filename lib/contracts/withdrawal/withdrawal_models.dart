import 'package:partner/contracts/common/finance_status.dart';
import 'package:partner/contracts/common/json_utils.dart';

class WithdrawalDto {
  const WithdrawalDto({
    required this.id,
    required this.no,
    required this.partnerId,
    required this.partnerCode,
    required this.partnerName,
    required this.partnerType,
    required this.appliedAmountCents,
    required this.approvedAmountCents,
    required this.payAmountCents,
    required this.status,
    required this.appliedAt,
    required this.approvedAt,
    required this.paidAt,
    required this.failedAt,
    required this.adjustReason,
    required this.rejectReason,
    required this.minWithdrawCents,
    required this.providerTransferNo,
    required this.payoutSnapshot,
    required this.payoutReadiness,
  });

  final int id;
  final String no;
  final int partnerId;
  final String partnerCode;
  final String partnerName;
  final String partnerType;
  final int appliedAmountCents;
  final int approvedAmountCents;
  final int payAmountCents;
  final String status;
  final String appliedAt;
  final String approvedAt;
  final String paidAt;
  final String failedAt;
  final String adjustReason;
  final String rejectReason;
  final int minWithdrawCents;
  final String providerTransferNo;
  final Map<String, dynamic>? payoutSnapshot;
  final PayoutReadinessDto payoutReadiness;

  factory WithdrawalDto.fromJson(Map<String, dynamic> json) => WithdrawalDto(
    id: asInt(json['id']),
    no: asString(json['no']),
    partnerId: asInt(json['partner_id']),
    partnerCode: asString(json['partner_code']),
    partnerName: asString(json['partner_name']),
    partnerType: asString(json['partner_type']),
    appliedAmountCents: asInt(json['applied_amount_cents']),
    approvedAmountCents: asInt(json['approved_amount_cents']),
    payAmountCents: asInt(json['pay_amount_cents']),
    status: asString(json['status']),
    appliedAt: asString(json['applied_at']),
    approvedAt: asString(json['approved_at']),
    paidAt: asString(json['paid_at']),
    failedAt: asString(json['failed_at']),
    adjustReason: asString(json['adjust_reason']),
    rejectReason: asString(json['reject_reason']),
    minWithdrawCents: asInt(json['min_withdraw_cents']),
    providerTransferNo: asString(json['provider_transfer_no']),
    payoutSnapshot: asMap(json['payout_snapshot']),
    payoutReadiness: PayoutReadinessDto.fromJson(
      asMap(json['payout_readiness']) ?? const {},
    ),
  );
}

class WithdrawalBillDto {
  const WithdrawalBillDto({
    required this.billNo,
    required this.businessDate,
    required this.orderCount,
    required this.pureVolumeMl,
    required this.mineralVolumeMl,
    required this.amountCents,
  });

  final String billNo;
  final String businessDate;
  final int orderCount;
  final int pureVolumeMl;
  final int mineralVolumeMl;
  final int amountCents;

  factory WithdrawalBillDto.fromJson(Map<String, dynamic> json) =>
      WithdrawalBillDto(
        billNo: asString(json['bill_no']),
        businessDate: asString(json['business_date']),
        orderCount: asInt(json['order_count']),
        pureVolumeMl: asInt(json['pure_volume_ml']),
        mineralVolumeMl: asInt(json['mineral_volume_ml']),
        amountCents: asInt(json['amount_cents']),
      );
}

class WithdrawalAttemptDto {
  const WithdrawalAttemptDto({
    required this.id,
    required this.attemptNo,
    required this.provider,
    required this.providerTransferNo,
    required this.amountCents,
    required this.status,
    required this.failureReason,
    required this.createdAt,
    required this.idempotencyKey,
  });

  final int id;
  final int attemptNo;
  final String provider;
  final String providerTransferNo;
  final int amountCents;
  final String status;
  final String failureReason;
  final String createdAt;
  final String idempotencyKey;

  factory WithdrawalAttemptDto.fromJson(Map<String, dynamic> json) =>
      WithdrawalAttemptDto(
        id: asInt(json['id']),
        attemptNo: asInt(json['attempt_no']),
        provider: asString(json['provider']),
        providerTransferNo: asString(json['provider_transfer_no']),
        amountCents: asInt(json['amount_cents']),
        status: asString(json['status']),
        failureReason: asString(json['failure_reason']),
        createdAt: asString(json['created_at']),
        idempotencyKey: asString(json['idempotency_key']),
      );
}

class WithdrawalEventDto {
  const WithdrawalEventDto({
    required this.eventType,
    required this.operatorType,
    required this.operatorName,
    required this.note,
    this.providerTransferNo = '',
    required this.createdAt,
  });

  final String eventType;
  final String operatorType;
  final String operatorName;
  final String note;
  final String providerTransferNo;
  final String createdAt;

  factory WithdrawalEventDto.fromJson(Map<String, dynamic> json) =>
      WithdrawalEventDto(
        eventType: asString(json['event_type']),
        operatorType: asString(json['operator_type']),
        operatorName: asString(json['operator_name']),
        note: asString(json['note']),
        providerTransferNo: asString(json['provider_transfer_no']),
        createdAt: asString(json['created_at']),
      );
}

class WithdrawalDetailDto extends WithdrawalDto {
  const WithdrawalDetailDto({
    required super.id,
    required super.no,
    required super.partnerId,
    required super.partnerCode,
    required super.partnerName,
    required super.partnerType,
    required super.appliedAmountCents,
    required super.approvedAmountCents,
    required super.payAmountCents,
    required super.status,
    required super.appliedAt,
    required super.approvedAt,
    required super.paidAt,
    required super.failedAt,
    required super.adjustReason,
    required super.rejectReason,
    required super.minWithdrawCents,
    required super.providerTransferNo,
    required super.payoutSnapshot,
    required super.payoutReadiness,
    required this.approvalCapCents,
    required this.bills,
    required this.attempts,
    required this.events,
  });

  final int approvalCapCents;
  final List<WithdrawalBillDto> bills;
  final List<WithdrawalAttemptDto> attempts;
  final List<WithdrawalEventDto> events;

  factory WithdrawalDetailDto.fromJson(Map<String, dynamic> json) {
    final base = WithdrawalDto.fromJson(json);
    return WithdrawalDetailDto(
      id: base.id,
      no: base.no,
      partnerId: base.partnerId,
      partnerCode: base.partnerCode,
      partnerName: base.partnerName,
      partnerType: base.partnerType,
      appliedAmountCents: base.appliedAmountCents,
      approvedAmountCents: base.approvedAmountCents,
      payAmountCents: base.payAmountCents,
      status: base.status,
      appliedAt: base.appliedAt,
      approvedAt: base.approvedAt,
      paidAt: base.paidAt,
      failedAt: base.failedAt,
      adjustReason: base.adjustReason,
      rejectReason: base.rejectReason,
      minWithdrawCents: base.minWithdrawCents,
      providerTransferNo: base.providerTransferNo,
      payoutSnapshot: base.payoutSnapshot,
      payoutReadiness: base.payoutReadiness,
      approvalCapCents: asInt(json['approval_cap_cents']),
      bills: asMapList(
        json['bills'],
      ).map(WithdrawalBillDto.fromJson).toList(growable: false),
      attempts: asMapList(
        json['attempts'],
      ).map(WithdrawalAttemptDto.fromJson).toList(growable: false),
      events: asMapList(
        json['events'],
      ).map(WithdrawalEventDto.fromJson).toList(growable: false),
    );
  }
}
