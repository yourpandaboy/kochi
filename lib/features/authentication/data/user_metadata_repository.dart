import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kochi/features/authentication/domain/app_user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_metadata_repository.g.dart';

/// Helper repository class to watch the user medatata in Firestore
class UserMetadataRepository {
  const UserMetadataRepository(this._firestore);
  final FirebaseFirestore _firestore;

  Stream<DateTime?> watchUserMetadata(UserID uid) {
    final ref = _firestore.doc('metadata/$uid');
    return ref.snapshots().map((snapshot) {
      if (!snapshot.exists) {
        // If document doesn't exist, create it with default values
        _firestore.doc('users/$uid').set({
          'email': null, // Will be updated when available
          'createdAt': FieldValue.serverTimestamp(),
          'lastLoginAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
        return null;
      }
      final data = snapshot.data();
      final refreshTime = data?['refreshTime'];
      if (refreshTime is Timestamp) {
        return refreshTime.toDate();
      } else {
        return null;
      }
    });
  }
}

@Riverpod(keepAlive: true)
UserMetadataRepository userMetadataRepository(UserMetadataRepositoryRef ref) {
  return UserMetadataRepository(FirebaseFirestore.instance);
}
