import 'package:partner/contracts/common/json_utils.dart';

enum PartnerType { owner, agent }

class PartnerProfileDto {
  const PartnerProfileDto({
    required this.id,
    required this.code,
    required this.type,
    required this.name,
    required this.phone,
    required this.status,
    this.loginAccount = '',
  });

  final int id;
  final String code;
  final PartnerType type;
  final String name;
  final String phone;
  final String status;
  final String loginAccount;

  bool get isOwner => type == PartnerType.owner;

  factory PartnerProfileDto.fromJson(Map<String, dynamic> json) =>
      PartnerProfileDto(
        id: asInt(json['id']),
        code: asString(json['code']),
        type: asString(json['type']) == 'agent'
            ? PartnerType.agent
            : PartnerType.owner,
        name: asString(json['name']),
        phone: asString(json['phone']),
        status: asString(json['status']),
        loginAccount: asString(json['login_account']),
      );
}

class AuthSessionDto {
  const AuthSessionDto({required this.token, required this.partner});

  final String token;
  final PartnerProfileDto partner;

  factory AuthSessionDto.fromJson(Map<String, dynamic> json) => AuthSessionDto(
    token: asString(json['token']),
    partner: PartnerProfileDto.fromJson(asMap(json['partner']) ?? const {}),
  );
}
