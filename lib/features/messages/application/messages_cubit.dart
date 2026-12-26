import 'package:injectable/injectable.dart';
import 'package:partner/contracts/messages/message_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/features/messages/application/messages_state.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

@injectable
class MessagesCubit extends SafeCubit<MessagesState> {
  MessagesCubit({required MessageRepository repository})
    : _repository = repository,
      super(const MessagesState());

  final MessageRepository _repository;
  static const _pageSize = 20;
  int _page = 1;

  Future<void> init({String? initialType}) async {
    emit(MessagesState(type: (initialType ?? '').isEmpty ? null : initialType));
    await load();
  }

  Future<void> load() async {
    _page = 1;
    emit(state.copyWith(loading: true, clearError: true));
    try {
      final page = await _repository.listMessages(
        type: state.type,
        page: 1,
        pageSize: _pageSize,
      );
      emit(
        state.copyWith(
          items: page.items,
          total: page.total,
          unreadCounts: page.unreadCounts,
          unreadTotal: page.unreadTotal,
          loading: false,
          clearError: true,
        ),
      );
    } on ApiException catch (e) {
      emit(state.copyWith(loading: false, error: e.code ?? e.type.name));
    }
  }

  Future<void> refresh() => load();

  Future<void> loadMore() async {
    if (state.loading || state.loadingMore || !state.hasMore) return;
    final nextPage = _page + 1;
    emit(state.copyWith(loadingMore: true));
    try {
      final page = await _repository.listMessages(
        type: state.type,
        page: nextPage,
        pageSize: _pageSize,
      );
      _page = nextPage;
      emit(
        state.copyWith(
          items: [...state.items, ...page.items],
          total: page.total,
          unreadCounts: page.unreadCounts,
          unreadTotal: page.unreadTotal,
          loadingMore: false,
        ),
      );
    } on ApiException catch (e) {
      emit(state.copyWith(loadingMore: false, error: e.code ?? e.type.name));
    }
  }

  Future<void> setType(String? type) {
    emit(state.copyWith(type: type, clearType: type == null));
    return load();
  }

  Future<int> markAllRead() async {
    final before = state.unreadTotal;
    await _repository.markAllRead();
    await load();
    return before;
  }
}
