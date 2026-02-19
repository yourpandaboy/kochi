// lib/features/profile/data/profile_repository.dart
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:kochi/data/image_upload_repository.dart';
import 'package:kochi/features/profile/domain/models/profile.model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'profile_repository.g.dart';

class ProfileRepository {
  const ProfileRepository(
    this._firestore,
    this._auth,
    this._imageUploadRepository,
  );
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;
  final ImageUploadRepository _imageUploadRepository;

  static String profilePath(String uid) => 'users/$uid';
  static String profileImagePath(String uid) => 'profile_images/$uid';

  String _requireUid() {
    final user = _auth.currentUser;
    if (user == null) throw Exception('User not authenticated');
    return user.uid;
  }

  Future<void> setActiveRole(AppRole role) async {
    final uid = _requireUid();
    await _firestore.doc(profilePath(uid)).set({
      'activeRole': role.name,
      'updatedAt': DateTime.now().toIso8601String(),
    }, SetOptions(merge: true));
  }

  Future<void> applyForVendorAutoApprove() async {
    final uid = _requireUid();
    await _firestore.doc(profilePath(uid)).set({
      'vendorStatus': VendorStatus.approved.name,
      'activeRole': AppRole.vendor.name,
      'updatedAt': DateTime.now().toIso8601String(),
    }, SetOptions(merge: true));
  }

  Future<Profile?> getProfile() async {
    final user = _auth.currentUser;
    if (user == null) return null;

    final doc = await _firestore.doc(profilePath(user.uid)).get();
    if (!doc.exists) return null;

    return Profile.fromMap(doc.data()!);
  }

  Future<void> createProfile(Profile profile) async {
    final uid = _requireUid();

    await _firestore
        .doc(profilePath(uid))
        .set(profile.toMap(), SetOptions(merge: true));
  }

  Future<void> updateProfile(Profile profile) async {
    final uid = _requireUid();

    await _firestore.doc(profilePath(uid)).update(profile.toMap());
  }

  Future<void> updateProfileImage(Profile profile) async {
    final uid = _requireUid();

    await _firestore.doc(profilePath(uid)).update(profile.toMap());
  }

  Future<String> uploadProfileImage(File imageFile) async {
    final uid = _requireUid();

    try {
      final downloadUrl = await _imageUploadRepository.uploadFile(
        file: imageFile,
        storagePath: profileImagePath(uid),
      );

      // Update the user's profile with the new photo URL
      await _firestore.doc(profilePath(uid)).set({
        'photoUrl': downloadUrl,
        'updatedAt': DateTime.now().toIso8601String(),
      }, SetOptions(merge: true));

      return downloadUrl;
    } catch (e) {
      throw Exception('Error uploading profile image: $e');
    }
  }
}

// ### End of Repository ###

// ### Start of Providers ###

@Riverpod(keepAlive: true)
ProfileRepository profileRepository(ProfileRepositoryRef ref) =>
    ProfileRepository(
      FirebaseFirestore.instance,
      FirebaseAuth.instance,
      ref.read(imageUploadRepositoryProvider),
    );
