import 'package:injectable/injectable.dart';
import 'package:partner/contracts/messages/message_repository.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

@singleton
class UnreadCountCubit extends SafeCubit<int> {
  UnreadCountCubit({required MessageRepository repository})
    : _repository = repository,
      super(0);

  final MessageRepository _repository;

  Future<void> refresh() async {
    try {
      emit(await _repository.unreadCount());
    } on Object {
      // 角标刷新失败保持当前值
    }
  }
}
