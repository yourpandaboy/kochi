import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kochi/features/authentication/domain/app_user.dart';
import 'package:kochi/notifications/data/fcm_service_provider.dart';
import 'package:kochi/features/authentication/data/firebase_app_user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_repository.g.dart';

class AuthRepository {
  AuthRepository(this._auth, this._ref, this._firestore);
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;
  final Ref _ref;

  Future<void> signInWithEmailAndPassword(String email, String password) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      // Update user's last login time
      final uid = userCredential.user!.uid;
      await _firestore.doc('users/$uid').set({
        'lastLoginAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      // Initialize FCM after successful sign in
      await _ref.read(fcmServiceProvider).initialize();
    } on FirebaseAuthException catch (e) {
      print('Firebase Auth Error: ${e.code} - ${e.message}');
      switch (e.code) {
        case 'too-many-requests':
          throw 'Too many failed login attempts. Please try again later or reset your password.';
        case 'wrong-password':
          throw 'The password is invalid.';
        case 'user-not-found':
          throw 'No user found with this email.';
        case 'invalid-email':
          throw 'The email address is invalid.';
        default:
          throw e.message ?? 'An error occurred during sign in.';
      }
    }
  }

  Future<void> createUserWithEmailAndPassword(
    String email,
    String password, {
    String? name,
  }) async {
    final userCredential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    // Get the created user
    User? user = userCredential.user;
    if (user != null) {
      // Update the user's display name
      await user.updateDisplayName(name);
      await user.reload(); // Refresh the user data
      print('User display name updated to: ${user.displayName}');
    }
    // Get the user ID
    final uid = userCredential.user!.uid;
    // await _firestore.collection('users').add({
    //   'uid': uid,
    //   'email': email,
    //   'name': name ?? 'Guest',
    //   'createdAt': FieldValue.serverTimestamp(),
    // });
    // await _firestore.collection('users').doc(uid).set({
    //   'uid': uid,
    //   'email': email,
    //   'name': name ?? 'Guest',
    //   'createdAt': FieldValue.serverTimestamp(),
    // });
    try {
      await _firestore.collection('users').doc(uid).set({
        'uid': uid,
        'email': email,
        'name': name ?? 'Guest',
        'createdAt': FieldValue.serverTimestamp(),
        'lastLoginAt': FieldValue.serverTimestamp(),
      });
      print('Document successfully created/updated');
    } catch (e) {
      print('Error creating/updating document: $e');
    }

    // Initialize FCM after successful account creation
    await _ref.read(fcmServiceProvider).initialize();
  }

  Future<void> signOut() async {
    // Delete FCM token before signing out
    await _ref.read(fcmServiceProvider).deleteToken();
    return _auth.signOut();
  }

  /// Checks if the current user's authentication token is still valid
  Future<bool> isTokenValid() async {
    try {
      final currentUser = _auth.currentUser;
      if (currentUser == null) return false;

      // Force token refresh and check if it succeeds
      await currentUser.getIdToken(true);

      // Get the token claims to check expiration
      final idTokenResult = await currentUser.getIdTokenResult();
      final expirationTime = idTokenResult.expirationTime;

      if (expirationTime == null) return false;

      // Check if token is expired or will expire in the next minute
      return expirationTime.isAfter(DateTime.now());
    } catch (e) {
      print('Error checking token validity: $e');
      return false;
    }
  }

  /// Notifies about changes to the user's sign-in state (such as sign-in or
  /// sign-out).
  Stream<AppUser?> authStateChanges() {
    return _auth.authStateChanges().map(_convertUser);
  }

  /// Notifies about changes to the user's sign-in state (such as sign-in or
  /// sign-out) and also token refresh events.
  Stream<AppUser?> idTokenChanges() {
    return _auth.idTokenChanges().map(_convertUser);
  }

  AppUser? get currentUser => _convertUser(_auth.currentUser);

  /// Helper method to convert a [User] to an [AppUser]
  AppUser? _convertUser(User? user) =>
      user != null ? FirebaseAppUser(user) : null;
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(AuthRepositoryRef ref) {
  return AuthRepository(FirebaseAuth.instance, ref, FirebaseFirestore.instance);
}

// * Using keepAlive since other providers need it to be an
// * [AlwaysAliveProviderListenable]
@Riverpod(keepAlive: true)
Stream<AppUser?> authStateChanges(AuthStateChangesRef ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return authRepository.authStateChanges();
}

@Riverpod(keepAlive: true)
Stream<AppUser?> idTokenChanges(IdTokenChangesRef ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return authRepository.idTokenChanges();
}

@riverpod
FutureOr<bool> isCurrentUserAdmin(IsCurrentUserAdminRef ref) async {
  final user = ref.watch(idTokenChangesProvider).value;
  if (user != null) {
    return user.isAdmin();
  } else {
    return false;
  }
}

@riverpod
FutureOr<bool> isCurrentSuperUserAdmin(IsCurrentUserAdminRef ref) {
  final user = ref.watch(idTokenChangesProvider).value;
  if (user != null) {
    return user.isSuperAdmin();
  } else {
    return false;
  }
}
