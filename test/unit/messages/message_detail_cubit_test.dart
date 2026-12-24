import 'package:flutter_test/flutter_test.dart';
import 'package:partner/features/messages/application/message_detail_cubit.dart';

import '../../support/fake_repositories.dart';

void main() {
  test('加载未读消息详情后调用单条已读', () async {
    final repository = FakeMessageRepository();
    final cubit = MessageDetailCubit(repository: repository);
    await cubit.load(42);
    expect(cubit.state.detail?.id, 42);
    expect(repository.markReadCalls, 1);
    await cubit.close();
  });
}
