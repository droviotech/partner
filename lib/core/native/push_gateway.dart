abstract class PushGateway {
  Future<void> init();
  Future<String?> get token;
  Stream<dynamic> get onMessage;
  Stream<Map<String, String>> get onNotificationTap;
  Future<void> requestPermission();
}
