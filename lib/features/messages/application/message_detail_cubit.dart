import 'package:injectable/injectable.dart';
import 'package:partner/contracts/messages/message_models.dart';
import 'package:partner/contracts/messages/message_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

class MessageDetailState {
  const MessageDetailState({
    this.detail,
    this.loading = false,
    this.error,
    this.notFound = false,
  });

  final AppMessageDetailDto? detail;
  final bool loading;
  final String? error;
  final bool notFound;
}

@injectable
class MessageDetailCubit extends SafeCubit<MessageDetailState> {
  MessageDetailCubit({required MessageRepository repository})
    : _repository = repository,
      super(const MessageDetailState());

  final MessageRepository _repository;

  Future<void> load(int id) async {
    emit(const MessageDetailState(loading: true));
    try {
      final detail = await _repository.messageDetail(id);
      emit(MessageDetailState(detail: detail));
      if (!detail.read) {
        try {
          await _repository.markRead(id);
        } on ApiException {
          // 已读上报失败不阻塞详情展示
        }
      }
    } on ApiException catch (e) {
      emit(
        MessageDetailState(
          error: e.code ?? e.type.name,
          notFound: e.statusCode == 404,
        ),
      );
    }
  }
}
