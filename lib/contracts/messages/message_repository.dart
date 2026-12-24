import 'package:partner/contracts/messages/message_models.dart';

abstract class MessageRepository {
  Future<AppMessagePageDto> listMessages({
    String? type,
    int page = 1,
    int pageSize = 20,
  });

  Future<AppMessageDetailDto> messageDetail(int id);

  Future<void> markRead(int id);

  Future<void> markAllRead();

  Future<int> unreadCount();

  Future<void> registerPushToken({
    required String token,
    required String platform,
    required String locale,
    required String appVersion,
  });

  Future<void> unregisterPushToken(String token);
}
