import 'package:airwallex_payment_flutter/airwallex.dart';
import 'package:airwallex_payment_flutter/types/environment.dart' as awx;
import 'package:airwallex_payment_flutter/types/payment_result.dart';
import 'package:airwallex_payment_flutter/types/payment_session.dart';
import 'package:flutter/foundation.dart';
import 'package:partner/core/native/payment_gateway.dart';

class AirwallexPaymentGateway implements PaymentGateway {
  /// Airwallex SDK 的支付回跳地址，需与 AndroidManifest 和 Info.plist 的 scheme 保持一致。
  static const returnUrl = 'airwallexcheckout://com.drovio.partner';

  final Airwallex _sdk = Airwallex();
  bool _production = false;
  bool _sdkInitialized = false;

  @override
  void initialize({required bool production}) {
    _production = production;
  }

  void _ensureInitialized() {
    if (_sdkInitialized) return;
    Airwallex.initialize(
      environment: _production
          ? awx.Environment.production
          : awx.Environment.demo,
      enableLogging: kDebugMode,
    );
    _sdkInitialized = true;
  }

  @override
  Future<PaymentOutcome> pay(PaymentSessionRequest request) async {
    _ensureInitialized();
    final session = OneOffSession(
      paymentIntentId: request.paymentIntentId,
      clientSecret: request.clientSecret,
      amount: request.amount,
      currency: request.currency,
      countryCode: request.countryCode.isEmpty ? 'TH' : request.countryCode,
      lang: request.language,
      returnUrl: returnUrl,
      isBillingRequired: false,
      isEmailRequired: false,
      autoCapture: true,
      hidePaymentConsents: true,
      paymentMethods: request.paymentMethods.isEmpty
          ? null
          : request.paymentMethods,
    );

    final PaymentResult result;
    if (request.paymentMethods.length == 1 &&
        request.paymentMethods.first == 'card') {
      result = await _sdk.presentCardPaymentFlow(session);
    } else {
      result = await _sdk.presentEntirePaymentFlow(session);
    }

    if (result is PaymentSuccessResult) return PaymentOutcome.success;
    if (result is PaymentCancelledResult) return PaymentOutcome.cancelled;

    return PaymentOutcome.inProgress;
  }
}
