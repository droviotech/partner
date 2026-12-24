/// 移动端原生支付组件的调用抽象。
///
/// 业务层只负责把后端下发的支付会话交给这里；具体的渠道 SDK、回跳 scheme 与平台差异
/// 都封在实现里，测试可以注入假实现而不依赖原生通道。
enum PaymentOutcome { success, cancelled, inProgress }

class PaymentSessionRequest {
  const PaymentSessionRequest({
    required this.paymentIntentId,
    required this.clientSecret,
    required this.amount,
    required this.currency,
    required this.countryCode,
    required this.paymentMethods,
    this.language,
  });

  final String paymentIntentId;
  final String clientSecret;
  final double amount;
  final String currency;
  final String countryCode;
  final List<String> paymentMethods;
  final String? language;
}

abstract class PaymentGateway {
  /// 初始化原生支付组件；非生产环境使用渠道沙盒。
  void initialize({required bool production});

  /// 打开渠道原生支付界面，返回支付结果。
  ///
  /// 渠道异常通过 Future 抛出，由页面保留当前订单并提示重试。
  Future<PaymentOutcome> pay(PaymentSessionRequest request);
}
