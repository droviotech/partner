import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:partner/contracts/ic_card/ic_card_models.dart';
import 'package:partner/contracts/ic_card/ic_card_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/api/idempotency_key.dart';
import 'package:partner/core/time/bangkok_time.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

enum CheckoutStatus { idle, pending, paid, failed, timeout }

class ICCardCheckoutState {
  const ICCardCheckoutState({
    required this.cardNo,
    required this.amountCents,
    this.channel,
    this.order,
    this.status = CheckoutStatus.idle,
    this.submitting = false,
    this.syncing = false,
    this.remainingSeconds = 300,
    this.error,
    this.errorMaxCents,
    this.cardDisabled = false,
    this.channels = const [],
    this.loadingChannels = false,
    this.channelsError,
  });

  final String cardNo;
  final int amountCents;
  final String? channel;
  final RechargeOrderDto? order;
  final CheckoutStatus status;
  final bool submitting;
  final bool syncing;
  final int remainingSeconds;
  final String? error;

  /// 下单被后端以金额超限拒绝时，后端返回的最新单笔上限（萨当）
  final int? errorMaxCents;

  /// 进入或恢复收银台时复核卡状态：卡已停用则阻止继续支付
  final bool cardDisabled;
  final List<String> channels;
  final bool loadingChannels;
  final String? channelsError;

  ICCardCheckoutState copyWith({
    String? channel,
    RechargeOrderDto? order,
    CheckoutStatus? status,
    bool? submitting,
    bool? syncing,
    int? remainingSeconds,
    String? error,
    bool clearError = false,
    int? errorMaxCents,
    bool clearErrorMaxCents = false,
    bool? cardDisabled,
    List<String>? channels,
    bool? loadingChannels,
    String? channelsError,
    bool clearChannelsError = false,
  }) => ICCardCheckoutState(
    cardNo: cardNo,
    amountCents: amountCents,
    channel: channel ?? this.channel,
    order: order ?? this.order,
    status: status ?? this.status,
    submitting: submitting ?? this.submitting,
    syncing: syncing ?? this.syncing,
    remainingSeconds: remainingSeconds ?? this.remainingSeconds,
    error: clearError ? null : error ?? this.error,
    errorMaxCents: clearErrorMaxCents
        ? null
        : errorMaxCents ?? this.errorMaxCents,
    cardDisabled: cardDisabled ?? this.cardDisabled,
    channels: channels ?? this.channels,
    loadingChannels: loadingChannels ?? this.loadingChannels,
    channelsError: clearChannelsError
        ? null
        : channelsError ?? this.channelsError,
  );
}

@injectable
class ICCardCheckoutCubit extends SafeCubit<ICCardCheckoutState> {
  ICCardCheckoutCubit({required ICCardRepository repository})
    : _repository = repository,
      super(const ICCardCheckoutState(cardNo: '', amountCents: 0));

  final ICCardRepository _repository;
  Timer? _timer;
  Timer? _pollTimer;
  DateTime? _deadline;
  bool _timeoutHandled = false;
  String? _pendingKey;
  String? _pendingSignature;

  void init({required String cardNo, required int amountCents}) {
    _timer?.cancel();
    _pollTimer?.cancel();
    _timeoutHandled = false;
    _deadline = DateTime.now().toUtc().add(const Duration(seconds: 300));
    emit(ICCardCheckoutState(cardNo: cardNo, amountCents: amountCents));
    _startTicker();
    unawaited(loadChannels());
    unawaited(checkCard());
  }

  /// 复核卡状态：管理员在确认支付前停用卡时，收银台不展示支付渠道并提示不可充值。
  Future<void> checkCard() async {
    if (state.cardNo.isEmpty) return;
    try {
      final card = await _repository.queryCard(state.cardNo);
      if (!card.canRecharge) {
        pausePolling();
        emit(state.copyWith(cardDisabled: true));
      }
    } on ApiException {
      // 查询失败不阻断收银台，下单时后端会再次校验卡状态
    }
  }

  Future<void> loadChannels() async {
    emit(state.copyWith(loadingChannels: true, clearChannelsError: true));
    try {
      final methods = await _repository.listPaymentMethods();
      emit(
        state.copyWith(
          channels: List.unmodifiable(methods),
          loadingChannels: false,
          clearChannelsError: true,
        ),
      );
    } on ApiException catch (e) {
      emit(
        state.copyWith(
          loadingChannels: false,
          channelsError: e.code ?? e.type.name,
        ),
      );
    }
  }

  void setChannel(String channel) => emit(state.copyWith(channel: channel));

  /// 支付界面返回或回到 App 后自动轮询服务端结果，直到进入终态或倒计时结束。
  void beginPolling() {
    _pollTimer?.cancel();
    if (state.status != CheckoutStatus.pending || state.order == null) return;
    _pollTimer = Timer.periodic(const Duration(seconds: 2), (_) {
      if (state.status != CheckoutStatus.pending || state.order == null) {
        _pollTimer?.cancel();
        return;
      }
      if (!state.syncing) {
        unawaited(syncPayment());
      }
    });
  }

  void pausePolling() {
    _pollTimer?.cancel();
    _pollTimer = null;
  }

  /// 支付组件取消或无法拉起支付时回到选渠道状态，允许用户重新发起同一笔待支付订单。
  void restartPayment() {
    pausePolling();
    emit(
      state.copyWith(
        status: CheckoutStatus.idle,
        submitting: false,
        clearError: true,
        clearErrorMaxCents: true,
      ),
    );
  }

  Future<RechargeOrderDto?> createOrder() async {
    if (state.submitting) return null;
    final channel = state.channel;
    if (channel == null) {
      emit(state.copyWith(error: 'checkoutSelectChannel'));
      return null;
    }
    final signature = '${state.cardNo}:${state.amountCents}:$channel';
    if (_pendingKey == null || _pendingSignature != signature) {
      _pendingKey = generateIdempotencyKey();
      _pendingSignature = signature;
    }
    emit(
      state.copyWith(
        submitting: true,
        clearError: true,
        clearErrorMaxCents: true,
      ),
    );
    try {
      final order = await _repository.createRechargeOrder(
        cardNo: state.cardNo,
        amountCents: state.amountCents,
        paymentMethod: channel,
        idempotencyKey: _pendingKey!,
      );
      _pendingKey = null;
      _pendingSignature = null;
      emit(
        state.copyWith(
          order: order,
          status: _statusOfOrder(order),
          submitting: false,
        ),
      );
      _syncCountdownWithOrder(order);
      return order;
    } on ApiException catch (e) {
      final retryable =
          e.type == ApiErrorType.timeout ||
          e.type == ApiErrorType.network ||
          e.type == ApiErrorType.server ||
          e.type == ApiErrorType.unknown;
      if (!retryable) {
        _pendingKey = null;
        _pendingSignature = null;
      }
      int? maxCents;
      final rawMax = e.details?['max_cents'];
      if (rawMax is num) maxCents = rawMax.toInt();
      if (e.code == 'ICCARD_DISABLED') pausePolling();
      emit(
        state.copyWith(
          submitting: false,
          error: e.code ?? e.type.name,
          errorMaxCents: maxCents,
          cardDisabled: e.code == 'ICCARD_DISABLED' ? true : null,
        ),
      );
      return null;
    }
  }

  void _startTicker() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void _tick() {
    if (state.status == CheckoutStatus.paid ||
        state.status == CheckoutStatus.failed ||
        state.status == CheckoutStatus.timeout) {
      _timer?.cancel();
      return;
    }
    final next = state.remainingSeconds - 1;
    if (next > 0) {
      emit(state.copyWith(remainingSeconds: next));
      return;
    }
    _timer?.cancel();
    emit(state.copyWith(remainingSeconds: 0));
    unawaited(_timeout());
  }

  void _syncCountdownWithOrder(RechargeOrderDto order) {
    if (state.status != CheckoutStatus.pending) {
      _timer?.cancel();
      return;
    }
    final expires = parseBangkokInstant(order.expiresAt);
    if (expires == null) return;
    // 以服务端订单的实际有效期为准（下单时间 + business.pay_timeout），
    // 进入收银台的 5 分钟默认倒计时只是未下单时的占位
    _deadline = expires;
    final remaining = expires.difference(DateTime.now().toUtc()).inSeconds;
    if (remaining <= 0) {
      _timer?.cancel();
      emit(state.copyWith(remainingSeconds: 0));
      unawaited(_timeout());
      return;
    }
    emit(state.copyWith(remainingSeconds: remaining));
  }

  void refreshCountdown() {
    if (state.status == CheckoutStatus.paid ||
        state.status == CheckoutStatus.failed ||
        state.status == CheckoutStatus.timeout) {
      return;
    }
    final orderExpires = state.order == null
        ? null
        : parseBangkokInstant(state.order!.expiresAt);
    var deadline = _deadline;
    if (orderExpires != null &&
        (deadline == null || orderExpires.isBefore(deadline))) {
      deadline = orderExpires;
    }
    if (deadline == null) return;
    final remaining = deadline.difference(DateTime.now().toUtc()).inSeconds;
    if (remaining <= 0) {
      _timer?.cancel();
      emit(state.copyWith(remainingSeconds: 0));
      unawaited(_timeout());
      return;
    }
    if (remaining < state.remainingSeconds) {
      emit(state.copyWith(remainingSeconds: remaining));
    }
  }

  Future<void> _timeout() async {
    if (_timeoutHandled) return;
    _timeoutHandled = true;
    _timer?.cancel();
    pausePolling();
    final order = state.order;
    if (order == null ||
        order.orderNo.isEmpty ||
        state.status != CheckoutStatus.pending) {
      emit(state.copyWith(remainingSeconds: 0, status: CheckoutStatus.timeout));
      return;
    }
    try {
      final updated = await _repository.cancelRechargeOrder(order.orderNo);
      final status = updated.status == 'paid'
          ? CheckoutStatus.paid
          : CheckoutStatus.timeout;
      emit(
        state.copyWith(
          order: updated,
          status: status,
          remainingSeconds: 0,
          clearError: true,
        ),
      );
    } on ApiException catch (e) {
      emit(
        state.copyWith(
          remainingSeconds: 0,
          status: CheckoutStatus.timeout,
          error: e.code ?? e.type.name,
        ),
      );
    }
  }

  Future<void> syncPayment() async {
    final order = state.order;
    if (order == null || state.syncing) return;
    emit(state.copyWith(syncing: true, clearError: true));
    try {
      final updated = await _repository.syncPayment(order.orderNo);
      final merged = _retainPaymentInfo(updated, order);
      final status = _statusOfOrder(merged);
      if (status == CheckoutStatus.paid ||
          status == CheckoutStatus.failed ||
          status == CheckoutStatus.timeout) {
        _timer?.cancel();
        pausePolling();
      }
      final resolvedStatus =
          state.status == CheckoutStatus.timeout &&
              status == CheckoutStatus.pending
          ? CheckoutStatus.timeout
          : status;
      emit(
        state.copyWith(order: merged, status: resolvedStatus, syncing: false),
      );
      if (resolvedStatus == CheckoutStatus.pending) {
        _syncCountdownWithOrder(merged);
      }
    } on ApiException catch (e) {
      emit(state.copyWith(syncing: false, error: e.code ?? e.type.name));
    }
  }

  // 同步、取消与列表接口不返回下单时的付款提示；订单仍待支付时保留会话与链接，
  // 否则刷新状态或从后台返回后会失去再次唤起支付的入口。
  RechargeOrderDto _retainPaymentInfo(
    RechargeOrderDto updated,
    RechargeOrderDto previous,
  ) {
    return RechargeOrderDto(
      orderNo: updated.orderNo,
      cardNo: updated.cardNo,
      amountCents: updated.amountCents,
      paidCents: updated.paidCents,
      refundCents: updated.refundCents,
      paymentMethod: updated.paymentMethod,
      status: updated.status,
      abnormal: updated.abnormal,
      abnormalReason: updated.abnormalReason,
      refundStatus: updated.refundStatus,
      initiatorType: updated.initiatorType,
      payUrl: updated.payUrl.isNotEmpty ? updated.payUrl : previous.payUrl,
      qrCode: updated.qrCode.isNotEmpty ? updated.qrCode : previous.qrCode,
      expiresAt: updated.expiresAt.isNotEmpty
          ? updated.expiresAt
          : previous.expiresAt,
      createdAt: updated.createdAt,
      paidAt: updated.paidAt,
      paymentSession: updated.paymentSession ?? previous.paymentSession,
    );
  }

  CheckoutStatus _statusOfOrder(RechargeOrderDto order) {
    switch (order.status) {
      case 'paid':
        return CheckoutStatus.paid;
      case 'cancelled':
        return state.remainingSeconds <= 0
            ? CheckoutStatus.timeout
            : CheckoutStatus.failed;
      default:
        return CheckoutStatus.pending;
    }
  }

  @override
  Future<void> close() async {
    _timer?.cancel();
    _pollTimer?.cancel();
    await super.close();
  }
}
