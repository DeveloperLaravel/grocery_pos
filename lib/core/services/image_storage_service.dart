abstract interface class ImageStorageService {
  Future<String?> pickAndStoreImage({
    required String folder,
  });

  Future<void> deleteImage(String path);
}
