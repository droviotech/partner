import 'package:injectable/injectable.dart';
import 'package:partner/contracts/common/json_utils.dart';
import 'package:partner/contracts/ic_card/ic_card_models.dart';
import 'package:partner/contracts/ic_card/ic_card_repository.dart';
import 'package:partner/core/api/api_client.dart';

@LazySingleton(as: ICCardRepository)
class HttpICCardRepository implements ICCardRepository {
  HttpICCardRepository({required ApiClient client}) : _client = client;

  final ApiClient _client;

  @override
  Future<ICCardDto> queryCard(String cardNo) => _client.get<ICCardDto>(
    'ic-cards/${Uri.encodeComponent(cardNo)}',
    decode: (json) => ICCardDto.fromJson(asMap(json) ?? const {}),
  );

  @override
  Future<List<String>> listPaymentMethods() => _client.get<List<String>>(
    'payment-methods',
    decode: (json) => asStringList(asMap(json)?['payment_methods']),
  );

  @override
  Future<RechargeOrderDto> createRechargeOrder({
    required String cardNo,
    required int amountCents,
    required String paymentMethod,
    required String idempotencyKey,
  }) => _client.post<RechargeOrderDto>(
    'ic-cards/${Uri.encodeComponent(cardNo)}/recharge-orders',
    body: {'amount_cents': amountCents, 'payment_method': paymentMethod},
    headers: {'Idempotency-Key': idempotencyKey},
    decode: (json) => RechargeOrderDto.fromJson(asMap(json) ?? const {}),
  );

  @override
  Future<RechargeOrderPageDto> listRechargeOrders({
    String? status,
    int page = 1,
    int pageSize = 20,
  }) => _client.get<RechargeOrderPageDto>(
    'recharge-orders',
    query: {
      if (status != null && status.isNotEmpty) 'status': status,
      'page': page,
      'page_size': pageSize,
    },
    decode: (json) => RechargeOrderPageDto.fromJson(asMap(json) ?? const {}),
  );

  @override
  Future<RechargeOrderDto> syncPayment(String orderNo) =>
      _client.post<RechargeOrderDto>(
        'recharge-orders/${Uri.encodeComponent(orderNo)}/payment/sync',
        decode: (json) => RechargeOrderDto.fromJson(asMap(json) ?? const {}),
      );

  @override
  Future<RechargeOrderDto> cancelRechargeOrder(String orderNo) =>
      _client.post<RechargeOrderDto>(
        'recharge-orders/${Uri.encodeComponent(orderNo)}/cancel',
        decode: (json) => RechargeOrderDto.fromJson(asMap(json) ?? const {}),
      );
}
