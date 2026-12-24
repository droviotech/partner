import 'dart:async';
import 'package:injectable/injectable.dart';
import 'package:partner/contracts/auth/auth_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/auth/auth_token_provider.dart';
import 'package:partner/core/auth/session_events.dart';
import 'package:partner/core/auth/session_store.dart';
import 'package:partner/core/database/identity_cache_store.dart';
import 'package:partner/core/native/push_token_sync.dart';
import 'auth_state.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

@singleton
class AuthCubit extends SafeCubit<AuthState> {
  AuthCubit({
    required AuthTokenProvider tokenProvider,
    required AuthRepository repository,
    required SessionEvents sessionEvents,
    required SessionStore sessionStore,
    required IdentityCacheStore identityCacheStore,
    required PushTokenSync pushTokenSync,
  }) : _tokenProvider = tokenProvider,
       _repository = repository,
       _sessionStore = sessionStore,
       _identityCacheStore = identityCacheStore,
       _pushTokenSync = pushTokenSync,
       super(const AuthState()) {
    _sessionSubscription = sessionEvents.expired.listen((_) {
      unawaited(_expireSession());
    });
  }

  final AuthTokenProvider _tokenProvider;
  final AuthRepository _repository;
  final SessionStore _sessionStore;
  final IdentityCacheStore _identityCacheStore;
  final PushTokenSync _pushTokenSync;
  late final StreamSubscription<void> _sessionSubscription;

  Future<void> _expireSession() async {
    await _identityCacheStore.clearCurrentScope();
    await _tokenProvider.clear();
    emit(
      const AuthState(
        status: AuthStatus.unauthenticated,
        error: 'session_expired',
      ),
    );
  }

  Future<void> bootstrap() async {
    final token = await _tokenProvider.accessToken();
    if (token == null || token.isEmpty) {
      await _identityCacheStore.clearAllScopes();
      emit(const AuthState(status: AuthStatus.unauthenticated));
      return;
    }
    try {
      final profile = await _repository.loadProfile();
      await _sessionStore.writeSubjectId(profile.id);
      unawaited(_pushTokenSync.register());
      emit(AuthState(status: AuthStatus.authenticated, profile: profile));
    } on ApiException catch (e) {
      if (e.isSessionExpired) {
        await _expireSession();
      } else {
        emit(
          AuthState(
            status: AuthStatus.unauthenticated,
            error: e.code ?? e.type.name,
          ),
        );
      }
    }
  }

  Future<void> login({
    required String loginAccount,
    required String password,
  }) async {
    final previousSubjectId = await _sessionStore.readSubjectId();
    try {
      final profile = await _repository.login(
        loginAccount: loginAccount,
        password: password,
      );
      if (previousSubjectId != null && previousSubjectId != profile.id) {
        await _identityCacheStore.clearScope(previousSubjectId);
      }
      await _sessionStore.writeSubjectId(profile.id);
      unawaited(_pushTokenSync.register());
      emit(AuthState(status: AuthStatus.authenticated, profile: profile));
    } on ApiException catch (e) {
      emit(
        AuthState(
          status: AuthStatus.unauthenticated,
          error: e.code ?? e.type.name,
        ),
      );
    }
  }

  Future<void> logout() async {
    try {
      await _pushTokenSync.unregister();
    } on Object {
      // 推送 token 注销失败不阻塞退出登录
    }
    await _identityCacheStore.clearCurrentScope();
    await _repository.logout();
    await _tokenProvider.clear();
    emit(const AuthState(status: AuthStatus.unauthenticated));
  }

  /// 改密成功后清理本地登录态并回登录页。
  ///
  /// 服务端改密成功时该合作方全部旧会话已失效，这里不再调用注销接口，
  /// 只清业务缓存与 token，并带上「密码已修改，请重新登录」的提示码。
  Future<void> completePasswordChange() async {
    await _identityCacheStore.clearCurrentScope();
    await _tokenProvider.clear();
    emit(
      const AuthState(
        status: AuthStatus.unauthenticated,
        error: 'password_changed',
      ),
    );
  }

  @override
  Future<void> close() async {
    await _sessionSubscription.cancel();
    await super.close();
  }
}
