import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kochi/data/image_upload_repository.dart';
import 'package:kochi/features/vendor_profile/domain/models/vendor_profile.model.dart';

class VendorProfileRepository {
  const VendorProfileRepository(
    this._firestore,
    this._auth,
    this._imageUploadRepository,
  );

  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;
  final ImageUploadRepository _imageUploadRepository;

  static String vendorProfilePath(String uid) => 'vendors/$uid';
  static String vendorLogoPath(String uid) => 'vendor_logos/$uid';

  String _requireUid() {
    final user = _auth.currentUser;
    if (user == null) throw Exception('User not authenticated');
    return user.uid;
  }

  Future<VendorProfile?> getVendorProfile() async {
    final uid = _requireUid();
    final doc = await _firestore.doc(vendorProfilePath(uid)).get();
    if (!doc.exists) return null;
    return VendorProfile.fromMap(doc.data()!);
  }

  Future<void> upsertVendorProfile(VendorProfile profile) async {
    final uid = _requireUid();
    await _firestore
        .doc(vendorProfilePath(uid))
        .set(profile.toMap(), SetOptions(merge: true));
  }

  Future<void> setOnlineStatus({
    required bool isOnline,
    double? latitude,
    double? longitude,
  }) async {
    final uid = _requireUid();
    await _firestore.doc(vendorProfilePath(uid)).set({
      'isOnline': isOnline,
      'latitude': latitude,
      'longitude': longitude,
      'lastOnlineAt': isOnline ? DateTime.now().toIso8601String() : null,
      'updatedAt': DateTime.now().toIso8601String(),
    }, SetOptions(merge: true));
  }

  Future<String> uploadVendorLogo(File imageFile) async {
    final uid = _requireUid();

    final downloadUrl = await _imageUploadRepository.uploadFile(
      file: imageFile,
      storagePath: vendorLogoPath(uid),
    );

    await _firestore.doc(vendorProfilePath(uid)).set({
      'logoUrl': downloadUrl,
      'updatedAt': DateTime.now().toIso8601String(),
    }, SetOptions(merge: true));

    return downloadUrl;
  }
}

final vendorProfileRepositoryProvider = Provider<VendorProfileRepository>((
  ref,
) {
  return VendorProfileRepository(
    FirebaseFirestore.instance,
    FirebaseAuth.instance,
    ref.read(imageUploadRepositoryProvider),
  );
});
