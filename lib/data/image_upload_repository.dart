import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ImageUploadRepository {
  const ImageUploadRepository(this._storage);

  final FirebaseStorage _storage;

  Future<String> uploadFile({
    required File file,
    required String storagePath,
    String contentType = 'image/jpeg',
  }) async {
    final ref = _storage.ref(storagePath);

    final uploadTask = await ref.putFile(
      file,
      SettableMetadata(contentType: contentType),
    );

    if (uploadTask.state != TaskState.success) {
      throw Exception('Failed to upload image');
    }

    return ref.getDownloadURL();
  }

  Future<void> deleteByUrl(String downloadUrl) async {
    await _storage.refFromURL(downloadUrl).delete();
  }
}

final imageUploadRepositoryProvider = Provider<ImageUploadRepository>((ref) {
  return ImageUploadRepository(FirebaseStorage.instance);
});
