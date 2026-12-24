import 'package:partner/contracts/common/json_utils.dart';

class RecipientFieldRequirementDto {
  const RecipientFieldRequirementDto({
    required this.key,
    required this.label,
    required this.required,
  });

  final String key;
  final String label;
  final bool required;

  factory RecipientFieldRequirementDto.fromJson(Map<String, dynamic> json) =>
      RecipientFieldRequirementDto(
        key: asString(json['key']),
        label: asString(json['label']),
        required: asBool(json['required']),
      );
}

class RecipientRequirementsDto {
  const RecipientRequirementsDto({
    required this.provider,
    required this.requiredFields,
    required this.optionalFields,
    required this.conditionalFields,
  });

  final String provider;
  final List<String> requiredFields;
  final List<String> optionalFields;
  final List<RecipientFieldRequirementDto> conditionalFields;

  factory RecipientRequirementsDto.fromJson(Map<String, dynamic> json) =>
      RecipientRequirementsDto(
        provider: asString(json['provider']),
        requiredFields: asStringList(json['required_fields']),
        optionalFields: asStringList(json['optional_fields']),
        conditionalFields: asMapList(
          json['conditional_fields'],
        ).map(RecipientFieldRequirementDto.fromJson).toList(growable: false),
      );
}

class PayoutChangeLogDto {
  const PayoutChangeLogDto({
    required this.id,
    required this.time,
    required this.source,
    required this.operatorType,
    required this.operatorName,
    required this.before,
    required this.after,
  });

  final int id;
  final String time;
  final String source;
  final String operatorType;
  final String operatorName;
  final Map<String, dynamic>? before;
  final Map<String, dynamic>? after;

  factory PayoutChangeLogDto.fromJson(Map<String, dynamic> json) =>
      PayoutChangeLogDto(
        id: asInt(json['id']),
        time: asString(json['time']),
        source: asString(json['source']),
        operatorType: asString(json['operator_type']),
        operatorName: asString(json['operator_name']),
        before: asMap(json['before']),
        after: asMap(json['after']),
      );
}

class PayoutAccountDto {
  const PayoutAccountDto({
    required this.partnerId,
    required this.registered,
    required this.recipientType,
    required this.recipientName,
    required this.bankCode,
    required this.bankName,
    required this.accountLast4,
    required this.holderName,
    required this.email,
    required this.hasTaxId,
    required this.verifyStatus,
    required this.providerActive,
    required this.providerFailureCode,
    required this.providerSyncedAt,
    required this.providerRequirements,
    required this.changeLog,
    required this.updatedAt,
    required this.updatedByName,
    required this.providerExtra,
  });

  final int partnerId;
  final bool registered;
  final String recipientType;
  final String recipientName;
  final String bankCode;
  final String bankName;
  final String accountLast4;
  final String holderName;
  final String email;
  final bool hasTaxId;
  final String verifyStatus;
  final bool providerActive;
  final String providerFailureCode;
  final String providerSyncedAt;
  final RecipientRequirementsDto providerRequirements;
  final List<PayoutChangeLogDto> changeLog;
  final String updatedAt;
  final String updatedByName;
  final Map<String, dynamic>? providerExtra;

  bool get verified => verifyStatus == 'verified';

  factory PayoutAccountDto.fromJson(Map<String, dynamic> json) =>
      PayoutAccountDto(
        partnerId: asInt(json['partner_id']),
        registered: asBool(json['registered']),
        recipientType: asString(json['recipient_type']),
        recipientName: asString(json['recipient_name']),
        bankCode: asString(json['bank_code']),
        bankName: asString(json['bank_name']),
        accountLast4: asString(json['account_last4']),
        holderName: asString(json['holder_name']),
        email: asString(json['email']),
        hasTaxId: asBool(json['has_tax_id']),
        verifyStatus: asString(json['verify_status']),
        providerActive: asBool(json['provider_active']),
        providerFailureCode: asString(json['provider_failure_code']),
        providerSyncedAt: asString(json['provider_synced_at']),
        providerRequirements: RecipientRequirementsDto.fromJson(
          asMap(json['provider_requirements']) ?? const {},
        ),
        changeLog: asMapList(
          json['change_log'],
        ).map(PayoutChangeLogDto.fromJson).toList(growable: false),
        updatedAt: asString(json['updated_at']),
        updatedByName: asString(json['updated_by_name']),
        providerExtra: asMap(json['provider_extra']),
      );
}

class PartnerBankDto {
  const PartnerBankDto({required this.code, required this.name});

  final String code;
  final String name;

  factory PartnerBankDto.fromJson(Map<String, dynamic> json) => PartnerBankDto(
    code: asString(json['code']),
    name: asString(json['name']),
  );
}

class PayoutAccountSaveParams {
  const PayoutAccountSaveParams({
    required this.recipientType,
    required this.recipientName,
    required this.bankCode,
    required this.holderName,
    this.accountNo = '',
    this.email = '',
    this.taxId = '',
    this.clearTaxId = false,
    this.providerExtra,
  });

  final String recipientType;
  final String recipientName;
  final String bankCode;
  final String holderName;
  final String accountNo;
  final String email;
  final String taxId;
  final bool clearTaxId;
  final Map<String, dynamic>? providerExtra;

  Map<String, dynamic> toJson() => {
    'recipient_type': recipientType,
    'recipient_name': recipientName,
    'bank_code': bankCode,
    'account_no': accountNo,
    'holder_name': holderName,
    'email': email,
    'tax_id': taxId,
    'clear_tax_id': clearTaxId,
    if (providerExtra != null && providerExtra!.isNotEmpty)
      'provider_extra': providerExtra,
  };
}
