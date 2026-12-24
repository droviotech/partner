import 'package:injectable/injectable.dart';
import 'package:partner/contracts/home/home_models.dart';
import 'package:partner/contracts/home/home_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/auth/session_store.dart';
import 'package:partner/core/database/identity_cache_store.dart';
import 'package:partner/features/home/application/home_state.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

@injectable
class HomeCubit extends SafeCubit<HomeState> {
  HomeCubit({
    required HomeRepository repository,
    required IdentityCacheStore cacheStore,
    required SessionStore sessionStore,
  }) : _repository = repository,
       _cacheStore = cacheStore,
       _sessionStore = sessionStore,
       super(const HomeState());

  final HomeRepository _repository;
  final IdentityCacheStore _cacheStore;
  final SessionStore _sessionStore;
  static const _cacheKey = 'home';
  static const _cacheTtl = Duration(seconds: 30);

  Future<void> load({bool force = false}) async {
    final scopeId = await _sessionStore.readSubjectId();
    if (!force && scopeId != null) {
      final cached = _cacheStore.read<PartnerHomeDto>(
        scopeId,
        _cacheKey,
        maxAge: _cacheTtl,
      );
      if (cached != null) {
        emit(HomeState(data: cached));
        return;
      }
    }
    emit(state.copyWith(loading: true, clearError: true));
    try {
      final data = await _repository.loadHome();
      if (scopeId != null) {
        _cacheStore.write(scopeId, _cacheKey, data);
      }
      emit(HomeState(data: data));
    } on ApiException catch (e) {
      emit(state.copyWith(loading: false, error: e.code ?? e.type.name));
    }
  }

  Future<void> refresh() => load(force: true);
}
