import 'package:partner/contracts/ic_card/ic_card_models.dart';

abstract class ICCardRepository {
  Future<ICCardDto> queryCard(String cardNo);

  Future<List<String>> listPaymentMethods();

  Future<RechargeOrderDto> createRechargeOrder({
    required String cardNo,
    required int amountCents,
    required String paymentMethod,
    required String idempotencyKey,
  });

  Future<RechargeOrderPageDto> listRechargeOrders({
    String? status,
    int page = 1,
    int pageSize = 20,
  });

  Future<RechargeOrderDto> syncPayment(String orderNo);

  Future<RechargeOrderDto> cancelRechargeOrder(String orderNo);
}
