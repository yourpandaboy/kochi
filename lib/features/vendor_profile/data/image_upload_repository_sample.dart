// import 'dart:io';

// import 'package:tara_app/features/job/domain/models/job.model.dart';
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:flutter/services.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';

// part 'image_upload_repository.g.dart';

// /// Class for uploading images to Firebase Storage
// class ImageUploadRepository {
//   ImageUploadRepository(this._storage);
//   final FirebaseStorage _storage;

//   /// Upload an image asset to Firebase Storage and returns the download URL
//   Future<String> uploadProductImageFromAsset(File f, JobID jobId,
//       {String? fileName}) async {
//     // load asset byte data from bundle
//     // final byteData = await rootBundle.load(assetPath);

//     // Extract filename
//     // Example name: assets/products/bruschetta-plate.jpg
//     // final components = assetPath.split('/');
//     // final filename = components[2];
//     // upload to Firebase Storage
//     var b = await f.readAsBytes();
//     final result = await _uploadAsset(b, fileName ?? 'no file name');

//     // return download URL
//     return result.ref.getDownloadURL();
//   }

//   UploadTask _uploadAsset(Uint8List byteData, String filename) {
//     // final bytes = byteData.buffer
//     //     .asUint8List(byteData.offsetInBytes, byteData.lengthInBytes);
//     final ref = _storage.ref('jobs/$filename');
//     return ref.putData(
//       byteData,
//       SettableMetadata(contentType: 'image/jpeg'),
//     );
//   }

//   Future<String> uploadProfileImage(File imageFile, String userId) async {
//     final bytes = await imageFile.readAsBytes();
//     final filename = 'profile_$userId.jpg';
//     final uploadTask = _uploadProfileImage(bytes, filename);
//     await uploadTask;
//     return uploadTask.snapshot.ref.getDownloadURL();
//   }

//   UploadTask _uploadProfileImage(Uint8List byteData, String filename) {
//     final ref = _storage.ref('profile_images/$filename');
//     return ref.putData(
//       byteData,
//       SettableMetadata(contentType: 'image/jpeg'),
//     );
//   }

//   /// Delete the product image from Firebase storage
//   Future<void> deleteProductImage(String imageUrl) {
//     // * This line will throw an exception when running with the Firebase local emulator.
//     // * 'parts != null': url could not be parsed, ensure it's a valid storage url
//     // * More info here: https://github.com/firebase/flutterfire/issues/7019
//     return _storage.refFromURL(imageUrl).delete();
//   }
// }

// @riverpod
// ImageUploadRepository imageUploadRepository(ImageUploadRepositoryRef ref) {
//   return ImageUploadRepository(FirebaseStorage.instance);
// }
