import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kochi/features/vendor_profile/domain/models/vendor_menu_item.model.dart';

class VendorMenuRepository {
  const VendorMenuRepository(this._firestore, this._auth, this._storage);

  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;
  final FirebaseStorage _storage;

  static String vendorMenuItemsCollectionPath(String uid) =>
      'vendors/$uid/menuItems';
  static String vendorMenuItemDocPath(String uid, String itemId) =>
      'vendors/$uid/menuItems/$itemId';
  static String vendorProductPhotoPath(String uid, String itemId) =>
      'vendor_products/$uid/$itemId.jpg';

  String _requireUid() {
    final user = _auth.currentUser;
    if (user == null) throw Exception('User not authenticated');
    return user.uid;
  }

  Stream<List<VendorMenuItem>> watchMenuItems() {
    final uid = _requireUid();
    return _firestore
        .collection(vendorMenuItemsCollectionPath(uid))
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => VendorMenuItem.fromMap(doc.data()))
              .toList(),
        );
  }

  Future<VendorMenuItem?> getMenuItem(String itemId) async {
    final uid = _requireUid();
    final doc = await _firestore.doc(vendorMenuItemDocPath(uid, itemId)).get();
    if (!doc.exists) return null;
    return VendorMenuItem.fromMap(doc.data()!);
  }

  Future<void> upsertMenuItem(VendorMenuItem item) async {
    final uid = _requireUid();
    await _firestore
        .doc(vendorMenuItemDocPath(uid, item.id))
        .set(item.toMap(), SetOptions(merge: true));
  }
}

final vendorMenuRepositoryProvider = Provider<VendorMenuRepository>((ref) {
  return VendorMenuRepository(
    FirebaseFirestore.instance,
    FirebaseAuth.instance,
    FirebaseStorage.instance,
  );
});
