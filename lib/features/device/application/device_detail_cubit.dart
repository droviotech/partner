import 'package:injectable/injectable.dart';
import 'package:partner/contracts/device/device_models.dart';
import 'package:partner/contracts/device/device_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

class DeviceDetailState {
  const DeviceDetailState({this.detail, this.loading = false, this.error});

  final PartnerDeviceDetailDto? detail;
  final bool loading;
  final String? error;
}

@injectable
class DeviceDetailCubit extends SafeCubit<DeviceDetailState> {
  DeviceDetailCubit({required DeviceRepository repository})
    : _repository = repository,
      super(const DeviceDetailState());

  final DeviceRepository _repository;

  Future<void> load(int id) async {
    emit(const DeviceDetailState(loading: true));
    try {
      final detail = await _repository.deviceDetail(id);
      emit(DeviceDetailState(detail: detail));
    } on ApiException catch (e) {
      emit(DeviceDetailState(error: e.code ?? e.type.name));
    }
  }

  /// 下拉刷新：保留当前详情，按最新数据覆盖
  Future<void> refresh(int id) async {
    final current = state.detail;
    if (current == null) return load(id);
    emit(DeviceDetailState(detail: current, loading: true));
    try {
      final detail = await _repository.deviceDetail(id);
      emit(DeviceDetailState(detail: detail));
    } on ApiException catch (_) {
      emit(DeviceDetailState(detail: current));
    }
  }
}
