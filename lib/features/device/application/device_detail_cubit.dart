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
}
