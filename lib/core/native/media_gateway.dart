import 'package:injectable/injectable.dart';
import 'package:image_picker/image_picker.dart';

enum MediaSource { camera, gallery }

abstract class MediaGateway {
  Future<String?> pickPhoto({required MediaSource source});
}

@LazySingleton(as: MediaGateway)
class ImagePickerMediaGateway implements MediaGateway {
  final ImagePicker _picker = ImagePicker();

  @override
  Future<String?> pickPhoto({required MediaSource source}) async {
    final file = await _picker.pickImage(
      source: source == MediaSource.camera
          ? ImageSource.camera
          : ImageSource.gallery,
      maxWidth: 1600,
      imageQuality: 85,
    );
    return file?.path;
  }
}
