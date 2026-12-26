import 'package:flutter_test/flutter_test.dart';
import 'package:partner/contracts/ic_card/ic_card_models.dart';
import 'package:partner/features/ic_card/application/recharge_history_cubit.dart';

import '../../support/fake_repositories.dart';

class _RecordingICCardRepository extends FakeICCardRepository {
  final List<int> pages = [];

  @override
  Future<RechargeOrderPageDto> listRechargeOrders({
    String? status,
    int page = 1,
    int pageSize = 20,
  }) async {
    pages.add(page);
    return RechargeOrderPageDto(
      items: [
        RechargeOrderDto(
          orderNo: 'RC-$page',
          cardNo: '123456789',
          amountCents: 10000,
          paidCents: 10000,
          refundCents: 0,
          paymentMethod: 'line_pay',
          status: 'paid',
          abnormal: false,
          abnormalReason: '',
          refundStatus: 'none',
          initiatorType: 'partner',
          payUrl: '',
          qrCode: '',
          expiresAt: '',
          createdAt: '2026-12-21T02:00:00Z',
          paidAt: '2026-12-21T02:01:00Z',
        ),
      ],
      total: 2,
      paidTotalCents: 20000,
    );
  }
}

void main() {
  test('分页加载充值记录并使用服务端累计金额', () async {
    final repository = _RecordingICCardRepository();
    final cubit = RechargeHistoryCubit(repository: repository);
    await cubit.load();
    expect(repository.pages, [1]);
    expect(cubit.state.items, hasLength(1));
    expect(cubit.state.hasMore, isTrue);
    expect(cubit.state.paidTotalCents, 20000);

    await cubit.loadMore();
    expect(repository.pages, [1, 2]);
    expect(cubit.state.items, hasLength(2));
    expect(cubit.state.hasMore, isFalse);
    await cubit.close();
  });
}
