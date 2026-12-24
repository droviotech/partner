import 'package:injectable/injectable.dart';
import 'package:partner/contracts/work_order/work_order_models.dart';
import 'package:partner/contracts/work_order/work_order_repository.dart';
import 'package:partner/core/api/api_exception.dart';
import 'package:partner/core/api/idempotency_key.dart';
import 'package:partner/core/bloc/safe_cubit.dart';

class WorkOrderPhoto {
  const WorkOrderPhoto({
    required this.path,
    this.url,
    this.uploading = false,
    this.error,
  });

  final String path;
  final String? url;
  final bool uploading;
  final String? error;

  WorkOrderPhoto copyWith({
    String? url,
    bool? uploading,
    String? error,
    bool clearError = false,
  }) => WorkOrderPhoto(
    path: path,
    url: url ?? this.url,
    uploading: uploading ?? this.uploading,
    error: clearError ? null : error ?? this.error,
  );
}

class WorkOrderFormState {
  const WorkOrderFormState({
    this.selectedDeviceId,
    this.problemType = 'device_fault',
    this.description = '',
    this.photos = const [],
    this.submitting = false,
    this.error,
  });

  final int? selectedDeviceId;
  final String problemType;
  final String description;
  final List<WorkOrderPhoto> photos;
  final bool submitting;
  final String? error;

  bool get uploading => photos.any((photo) => photo.uploading);
  bool get hasPhotoError => photos.any((photo) => photo.error != null);

  WorkOrderFormState copyWith({
    int? selectedDeviceId,
    bool clearDevice = false,
    String? problemType,
    String? description,
    List<WorkOrderPhoto>? photos,
    bool? submitting,
    String? error,
    bool clearError = false,
  }) => WorkOrderFormState(
    selectedDeviceId: clearDevice
        ? null
        : selectedDeviceId ?? this.selectedDeviceId,
    problemType: problemType ?? this.problemType,
    description: description ?? this.description,
    photos: photos ?? this.photos,
    submitting: submitting ?? this.submitting,
    error: clearError ? null : error ?? this.error,
  );
}

@injectable
class WorkOrderFormCubit extends SafeCubit<WorkOrderFormState> {
  WorkOrderFormCubit({required WorkOrderRepository repository})
    : _repository = repository,
      super(const WorkOrderFormState());

  final WorkOrderRepository _repository;
  String? _pendingKey;
  String? _pendingSignature;

  void init({int? deviceId}) {
    emit(
      state.copyWith(
        selectedDeviceId: deviceId,
        clearDevice: deviceId == null,
        clearError: true,
      ),
    );
  }

  void setProblemType(String value) => emit(state.copyWith(problemType: value));

  void setDescription(String value) =>
      emit(state.copyWith(description: value, clearError: true));

  Future<void> addPhoto(String path) async {
    if (state.photos.length >= 5) return;
    final next = [...state.photos, WorkOrderPhoto(path: path, uploading: true)];
    emit(state.copyWith(photos: next));
    await _uploadAt(next.length - 1);
  }

  Future<void> retryPhoto(int index) async {
    if (index < 0 || index >= state.photos.length) return;
    final updated = [...state.photos];
    updated[index] = WorkOrderPhoto(path: updated[index].path, uploading: true);
    emit(state.copyWith(photos: updated, clearError: true));
    await _uploadAt(index);
  }

  Future<void> _uploadAt(int index) async {
    try {
      final url = await _repository.uploadImage(state.photos[index].path);
      final updated = [...state.photos];
      updated[index] = WorkOrderPhoto(path: updated[index].path, url: url);
      emit(state.copyWith(photos: updated));
    } on ApiException catch (e) {
      final updated = [...state.photos];
      updated[index] = WorkOrderPhoto(
        path: updated[index].path,
        error: e.code ?? e.type.name,
      );
      emit(state.copyWith(photos: updated));
    }
  }

  void removePhoto(int index) {
    if (index < 0 || index >= state.photos.length) return;
    final updated = [...state.photos]..removeAt(index);
    emit(state.copyWith(photos: updated));
  }

  Future<WorkOrderDetailDto?> submit() async {
    if (state.submitting) return null;
    if (state.selectedDeviceId == null ||
        state.description.trim().isEmpty ||
        state.uploading ||
        state.hasPhotoError) {
      emit(state.copyWith(error: 'invalid'));
      return null;
    }
    final params = WorkOrderCreateParams(
      deviceId: state.selectedDeviceId!,
      problemType: state.problemType,
      description: state.description.trim(),
      attachmentUrls: state.photos
          .map((photo) => photo.url)
          .whereType<String>()
          .toList(growable: false),
    );
    final signature = params.toJson().toString();
    if (_pendingKey == null || _pendingSignature != signature) {
      _pendingKey = generateIdempotencyKey();
      _pendingSignature = signature;
    }
    emit(state.copyWith(submitting: true, clearError: true));
    try {
      final created = await _repository.createWorkOrder(
        params,
        idempotencyKey: _pendingKey!,
      );
      _pendingKey = null;
      _pendingSignature = null;
      emit(state.copyWith(submitting: false));
      return created;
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
      emit(state.copyWith(submitting: false, error: e.code ?? e.type.name));
      return null;
    }
  }
}
