import 'dart:io';
import 'dart:isolate';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

class ProductMedia {
  static const folder = 'product_media';
  static Future<Directory> directory() async => Directory(
    p.join((await getApplicationSupportDirectory()).path, folder),
  ).create(recursive: true);
  static Future<File> resolve(String path, {bool small = false}) async {
    if (!path.startsWith('$folder/')) return File(path);
    final root = await directory();
    final name = p.basename(path);
    final thumb = File(p.join(root.path, 'thumb_$name'));
    if (small && await thumb.exists()) return thumb;
    return File(p.join(root.path, name));
  }

  static Future<String> store(String source) async {
    final root = (await directory()).path;
    final name = '${const Uuid().v4()}.jpg';
    await Isolate.run(() {
      final decoded = img.decodeImage(File(source).readAsBytesSync());
      if (decoded == null) {
        throw const FormatException('صيغة الصورة غير مدعومة');
      }
      final image = img.bakeOrientation(decoded);
      final thumb = img.copyResize(
        image,
        width: image.width >= image.height ? 320 : null,
        height: image.height > image.width ? 320 : null,
      );
      File(
        p.join(root, name),
      ).writeAsBytesSync(img.encodeJpg(image, quality: 94));
      File(p.join(root, 'thumb_$name')).writeAsBytesSync(img.encodeJpg(thumb));
    });
    return '$folder/$name';
  }
}
