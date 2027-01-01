import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'image_storage_service.dart';

@LazySingleton(as: ImageStorageService)
class ImageStorageServiceImpl implements ImageStorageService {
  @override
  Future<String?> pickAndStoreImage({required String folder}) async {
    final pickedFile = await FilePicker.pickFile(type: FileType.image);
    if (pickedFile == null) return null;

    final applicationDirectory = await getApplicationSupportDirectory();
    final imageDirectory = Directory(
      p.join(applicationDirectory.path, 'images', folder),
    );
    await imageDirectory.create(recursive: true);

    final extension = p.extension(pickedFile.name);
    final fileName = '${DateTime.now().microsecondsSinceEpoch}$extension';
    final destination = File(p.join(imageDirectory.path, fileName));
    await destination.writeAsBytes(await pickedFile.readAsBytes());

    return destination.path;
  }

  @override
  Future<void> deleteImage(String path) async {
    if (path.isEmpty || path.startsWith('assets/')) return;

    final file = File(path);
    if (await file.exists()) await file.delete();
  }
}
