import 'package:injectable/injectable.dart';
import 'package:partner/contracts/common/json_utils.dart';
import 'package:partner/contracts/messages/message_models.dart';
import 'package:partner/contracts/messages/message_repository.dart';
import 'package:partner/core/api/api_client.dart';

@LazySingleton(as: MessageRepository)
class HttpMessageRepository implements MessageRepository {
  HttpMessageRepository({required ApiClient client}) : _client = client;

  final ApiClient _client;

  @override
  Future<AppMessagePageDto> listMessages({
    String? type,
    int page = 1,
    int pageSize = 20,
  }) => _client.get<AppMessagePageDto>(
    'messages',
    query: {
      if (type != null && type.isNotEmpty) 'type': type,
      'page': page,
      'page_size': pageSize,
    },
    decode: (json) => AppMessagePageDto.fromJson(asMap(json) ?? const {}),
  );

  @override
  Future<AppMessageDetailDto> messageDetail(int id) =>
      _client.get<AppMessageDetailDto>(
        'messages/$id',
        decode: (json) => AppMessageDetailDto.fromJson(asMap(json) ?? const {}),
      );

  @override
  Future<void> markRead(int id) => _client.post<dynamic>('messages/$id/read');

  @override
  Future<void> markAllRead() => _client.post<dynamic>('messages/read-all');

  @override
  Future<int> unreadCount() => _client.get<int>(
    'messages/unread-count',
    decode: (json) => asInt((asMap(json) ?? const {})['unread_total']),
  );

  @override
  Future<void> registerPushToken({
    required String token,
    required String platform,
    required String locale,
    required String appVersion,
  }) => _client.post<dynamic>(
    'devices/push-token',
    body: {
      'token': token,
      'platform': platform,
      'locale': locale,
      'app_version': appVersion,
    },
  );

  @override
  Future<void> unregisterPushToken(String token) =>
      _client.delete<dynamic>('devices/push-token', body: {'token': token});
}
