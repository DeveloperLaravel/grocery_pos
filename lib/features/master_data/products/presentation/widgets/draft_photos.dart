import 'unit_text.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:desktop_drop/desktop_drop.dart';
import 'product_photo.dart';

class DraftPhotos extends StatelessWidget {
  final List<String> photos;
  final bool importing;
  final Future<void> Function(List<String>) addPhotos;
  final ValueChanged<String> primary;
  final ValueChanged<String> remove;
  const DraftPhotos({
    super.key,
    required this.photos,
    required this.importing,
    required this.addPhotos,
    required this.primary,
    required this.remove,
  });
  @override
  Widget build(BuildContext context) => DropTarget(
    onDragDone: (d) => addPhotos(d.files.map((e) => e.path).toList()),
    child: Column(
      children: [
        OutlinedButton.icon(
          icon: const Icon(Icons.add_photo_alternate_outlined),
          label: Text(
            trUnit(
              context,
              'اختر صوراً أو اسحبها هنا • اضغط الصورة لتعيينها رئيسية',
              'Choose or drop photos here • Tap a photo to set it as primary',
            ),
          ),
          onPressed: importing
              ? null
              : () async {
                  final files = await FilePicker.pickFiles(
                    type: FileType.image,
                  );
                  if (!context.mounted || files.isEmpty) return;
                  final paths = files
                      .map((file) => file.path)
                      .whereType<String>()
                      .where((p) => p.isNotEmpty && !p.startsWith('content:'))
                      .toList();
                  if (paths.length != files.length) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(trUnit(
                          context,
                          'بعض الصور غير متاحة محليًا. نزّلها على الجهاز ثم أعد اختيارها.',
                          'Some photos are unavailable locally. Download and select them again.',
                        )),
                      ),
                    );
                  }
                  if (paths.isNotEmpty) await addPhotos(paths);
                },
        ),
        if (importing) const LinearProgressIndicator(),
        Wrap(
          children: [
            for (final path in photos)
              SizedBox.square(
                dimension: 96,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    GestureDetector(
                      onTap: () => primary(path),
                      child: ProductPhoto(path),
                    ),
                    if (path == photos.first)
                      Align(
                        alignment: AlignmentDirectional.bottomEnd,
                        child: Icon(
                          Icons.star,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    Align(
                      alignment: AlignmentDirectional.topStart,
                      child: IconButton.filledTonal(
                        onPressed: () => remove(path),
                        icon: const Icon(Icons.close),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    ),
  );
}
