import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kochi/data/image_upload_repository.dart';
import 'package:kochi/features/vendor_profile/data/vendor_menu_repository.dart';
import 'package:kochi/features/vendor_profile/domain/models/vendor_menu_item.model.dart';

final vendorMenuItemServiceProvider = Provider<VendorMenuItemService>((ref) {
  return VendorMenuItemService(ref);
});

class VendorMenuItemService {
  final Ref _ref;

  VendorMenuItemService(this._ref);

  String _requireUid() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) throw Exception('User not authenticated');
    return uid;
  }

  String _generateItemId(String uid) {
    return FirebaseFirestore.instance
        .collection(VendorMenuRepository.vendorMenuItemsCollectionPath(uid))
        .doc()
        .id;
  }

  Future<List<String>> uploadImages(List<File>? photos, String itemId) async {
    final uid = _requireUid();
    final imageUploadRepository = _ref.read(imageUploadRepositoryProvider);
    final downloadUrls = <String>[];

    if (photos != null && photos.isNotEmpty) {
      final downloadUrl = await imageUploadRepository.uploadFile(
        file: photos.first,
        storagePath: VendorMenuRepository.vendorProductPhotoPath(uid, itemId),
      );
      downloadUrls.add(downloadUrl);
    }

    return downloadUrls;
  }

  Future<void> saveMenuItem(VendorMenuItem item, {List<File>? photos}) async {
    final uid = _requireUid();
    final itemId = item.id.isEmpty ? _generateItemId(uid) : item.id;
    final now = DateTime.now();

    String? photoUrl = item.photoUrl;
    final photoUrls = await uploadImages(photos, itemId);
    if (photoUrls.isNotEmpty) {
      photoUrl = photoUrls.last;
    }

    final itemToSave = item.copyWith(
      id: itemId,
      photoUrl: photoUrl,
      createdAt: item.createdAt ?? now,
      updatedAt: now,
    );

    await _ref.read(vendorMenuRepositoryProvider).upsertMenuItem(itemToSave);
    // Stream auto-updates the UI from the Firestore write. No manual push needed.
  }
}
