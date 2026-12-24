/// 根据推送 payload 生成合作端深链，无法识别时返回 null。
String? routeForPushPayload(Map<String, String> payload) {
  final type = payload['type'] ?? '';
  final relatedType = payload['related_type'] ?? '';
  final relatedNo = payload['related_no'] ?? '';
  final relatedId = int.tryParse(payload['related_id'] ?? '');
  switch (relatedType) {
    case 'work_order':
      return relatedNo.isEmpty ? null : '/repair/$relatedNo';
    case 'device':
      return relatedId != null && relatedId > 0 ? '/devices/$relatedId' : null;
    case 'profit_bill':
      return '/profit';
    case 'withdrawal':
      return '/withdrawals';
  }
  switch (type) {
    case 'work_order':
      return relatedNo.isEmpty ? null : '/repair/$relatedNo';
    case 'device_alert':
      return relatedId != null && relatedId > 0 ? '/devices/$relatedId' : null;
  }
  return null;
}
