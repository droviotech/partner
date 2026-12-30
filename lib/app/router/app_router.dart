import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:partner/core/routing/app_route_observer.dart';
import 'package:partner/features/auth/application/auth_cubit.dart';
import 'package:partner/features/auth/application/auth_state.dart';
import 'package:partner/features/auth/presentation/login_page.dart';
import 'package:partner/features/device/presentation/device_detail_page.dart';
import 'package:partner/features/ic_card/presentation/ic_card_checkout_page.dart';
import 'package:partner/features/ic_card/presentation/ic_card_payment_result_page.dart';
import 'package:partner/features/ic_card/presentation/ic_card_page.dart';
import 'package:partner/features/ic_card/presentation/ic_card_recharges_page.dart';
import 'package:partner/features/messages/application/unread_count_cubit.dart';
import 'package:partner/features/messages/presentation/message_detail_page.dart';
import 'package:partner/features/order/presentation/orders_page.dart';
import 'package:partner/features/payout/presentation/payout_account_page.dart';
import 'package:partner/features/profile/presentation/change_password_page.dart';
import 'package:partner/features/profit/presentation/bill_detail_page.dart';
import 'package:partner/features/profit/presentation/profit_page.dart';
import 'package:partner/features/scan/presentation/scan_page.dart';
import 'package:partner/features/withdrawal/presentation/withdrawals_page.dart';
import 'package:partner/features/withdrawal/presentation/withdrawal_detail_page.dart';
import 'package:partner/features/work_order/presentation/work_order_create_page.dart';
import 'package:partner/features/work_order/presentation/work_order_detail_page.dart';
import 'package:partner/features/work_order/presentation/work_order_list_page.dart';
import 'app_shell.dart';
import 'route_guards.dart';

class AppRouter {
  AppRouter({required AuthCubit authCubit, UnreadCountCubit? unreadCubit})
    : _authCubit = authCubit,
      _unreadCubit = unreadCubit {
    _refreshStream = GoRouterRefreshStream(_authCubit.stream);
    router = GoRouter(
      initialLocation: '/',
      refreshListenable: _refreshStream,
      redirect: (context, state) => authRedirect(_authCubit.state, state),
      observers: [appRouteObserver],
      routes: [
        GoRoute(
          path: '/login',
          builder: (context, state) => _withAuth(const LoginPage()),
        ),
        GoRoute(
          path: '/',
          builder: (context, state) {
            final unread = _unreadCubit;
            final shell = AppShell(unreadCubit: unread);
            final withAuth = BlocProvider.value(
              value: _authCubit,
              child: shell,
            );
            if (unread == null) return withAuth;
            return BlocProvider.value(value: unread, child: withAuth);
          },
        ),
        _page(
          '/devices/:id',
          (state) => DeviceDetailPage(
            deviceId: int.tryParse(state.pathParameters['id'] ?? '') ?? 0,
          ),
        ),
        _page(
          '/orders',
          (state) => OrdersPage(
            deviceSn: state.uri.queryParameters['device'],
            initialDate: state.uri.queryParameters['date'],
            initialPreset: state.uri.queryParameters['preset'],
          ),
        ),
        _page('/profit', (state) => const ProfitPage()),
        _page(
          '/profit/:billNo',
          (state) => BillDetailPage(
            billNo: Uri.decodeComponent(state.pathParameters['billNo'] ?? ''),
          ),
        ),
        _page('/withdrawals', (state) => const WithdrawalsPage()),
        _page(
          '/withdrawals/:id',
          (state) => WithdrawalDetailPage(
            withdrawalId: int.tryParse(state.pathParameters['id'] ?? '') ?? 0,
          ),
        ),
        _page('/repair', (state) => const WorkOrderListPage()),
        _page(
          '/repair/create',
          (state) => WorkOrderCreatePage(
            initialDeviceId: int.tryParse(
              state.uri.queryParameters['device_id'] ?? '',
            ),
            initialDeviceName: state.uri.queryParameters['device_name'] ?? '',
            initialDeviceSn: state.uri.queryParameters['device_sn'] ?? '',
          ),
        ),
        _page(
          '/repair/:orderNo',
          (state) => WorkOrderDetailPage(
            orderNo: state.pathParameters['orderNo'] ?? '',
          ),
        ),
        _page(
          '/messages/:id',
          (state) => MessageDetailPage(
            messageId: int.tryParse(state.pathParameters['id'] ?? '') ?? 0,
          ),
        ),
        _page('/scan', (state) => const ScanPage()),
        _page('/ic-card', (state) => const ICCardPage()),
        _page(
          '/ic-card/checkout',
          (state) => ICCardCheckoutPage(
            cardNo: state.uri.queryParameters['card'] ?? '',
            amountCents:
                int.tryParse(state.uri.queryParameters['amount'] ?? '') ?? 0,
          ),
        ),
        _page(
          '/ic-card/result',
          (state) => ICCardPaymentResultPage(
            cardNo: state.uri.queryParameters['card'] ?? '',
            amountCents:
                int.tryParse(state.uri.queryParameters['amount'] ?? '') ?? 0,
            orderNo: state.uri.queryParameters['order'] ?? '',
            paymentMethod: state.uri.queryParameters['channel'] ?? '',
            paidAt: state.uri.queryParameters['paid_at'] ?? '',
            paid: state.uri.queryParameters['paid'] == '1',
            timedOut: state.uri.queryParameters['timeout'] == '1',
          ),
        ),
        _page('/ic-card/recharges', (state) => const ICCardRechargesPage()),
        _page('/payout-account', (state) => const PayoutAccountPage()),
        _page('/change-password', (state) => const ChangePasswordPage()),
      ],
    );
  }

  final AuthCubit _authCubit;
  final UnreadCountCubit? _unreadCubit;
  late final GoRouterRefreshStream _refreshStream;
  late final GoRouter router;

  GoRoute _page(String path, Widget Function(GoRouterState state) builder) =>
      GoRoute(
        path: path,
        builder: (context, state) => _withAuth(builder(state)),
      );

  Widget _withAuth(Widget child) =>
      BlocProvider.value(value: _authCubit, child: child);

  void dispose() {
    _refreshStream.dispose();
    router.dispose();
  }
}

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<AuthState> stream) {
    notifyListeners();
    _subscription = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<AuthState> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
