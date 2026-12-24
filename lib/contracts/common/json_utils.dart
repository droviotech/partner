int asInt(Object? value, [int fallback = 0]) {
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? fallback;
  return fallback;
}

int? asNullableInt(Object? value) {
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

String asString(Object? value, [String fallback = '']) {
  if (value is String) return value;
  if (value == null) return fallback;
  return value.toString();
}

String? asNullableString(Object? value) {
  if (value is String) return value;
  return null;
}

bool asBool(Object? value, [bool fallback = false]) {
  if (value is bool) return value;
  return fallback;
}

List<String> asStringList(Object? value) {
  if (value is! List) return const [];
  return value.map((item) => item?.toString() ?? '').toList(growable: false);
}

Map<String, int> asIntMap(Object? value) {
  if (value is! Map) return const {};
  return value.map((key, item) => MapEntry(key.toString(), asInt(item)));
}

Map<String, dynamic>? asMap(Object? value) {
  if (value is Map) return Map<String, dynamic>.from(value);
  return null;
}

List<Map<String, dynamic>> asMapList(Object? value) {
  if (value is! List) return const [];
  return value
      .whereType<Map>()
      .map((item) => Map<String, dynamic>.from(item))
      .toList(growable: false);
}
