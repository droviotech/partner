import 'package:partner/contracts/common/json_utils.dart';

class EligibilityDto {
  const EligibilityDto({required this.eligible, required this.blockers});

  final bool eligible;
  final List<String> blockers;

  factory EligibilityDto.fromJson(Map<String, dynamic> json) => EligibilityDto(
    eligible: asBool(json['eligible']),
    blockers: asStringList(json['blockers']),
  );
}

class PayoutReadinessDto {
  const PayoutReadinessDto({required this.ready, required this.blockers});

  final bool ready;
  final List<String> blockers;

  factory PayoutReadinessDto.fromJson(Map<String, dynamic> json) =>
      PayoutReadinessDto(
        ready: asBool(json['ready']),
        blockers: asStringList(json['blockers']),
      );
}
