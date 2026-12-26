import 'package:partner/contracts/messages/message_models.dart';

class MessagesState {
  const MessagesState({
    this.items = const [],
    this.total = 0,
    this.unreadCounts = const {},
    this.unreadTotal = 0,
    this.loading = false,
    this.loadingMore = false,
    this.error,
    this.type,
  });

  final List<AppMessageDto> items;
  final int total;
  final Map<String, int> unreadCounts;
  final int unreadTotal;
  final bool loading;
  final bool loadingMore;
  final String? error;
  final String? type;

  bool get hasMore => items.length < total;

  MessagesState copyWith({
    List<AppMessageDto>? items,
    int? total,
    Map<String, int>? unreadCounts,
    int? unreadTotal,
    bool? loading,
    bool? loadingMore,
    String? error,
    bool clearError = false,
    String? type,
    bool clearType = false,
  }) => MessagesState(
    items: items ?? this.items,
    total: total ?? this.total,
    unreadCounts: unreadCounts ?? this.unreadCounts,
    unreadTotal: unreadTotal ?? this.unreadTotal,
    loading: loading ?? this.loading,
    loadingMore: loadingMore ?? this.loadingMore,
    error: clearError ? null : error ?? this.error,
    type: clearType ? null : type ?? this.type,
  );
}
