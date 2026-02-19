import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kochi/features/profile/application/current_profile_provider.dart';
import 'package:kochi/features/profile/application/profile_service.dart';
import 'package:kochi/features/profile/domain/models/profile.model.dart';
import 'package:kochi/features/vendor_profile/application/current_vendor_profile_provider.dart';
import 'package:kochi/features/vendor_profile/application/vendor_profile_service.dart';
import 'package:kochi/notifications/data/fcm_service_provider.dart';
import 'auth_repository.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(ref);
});

final authStateProvider = StateProvider<AuthState>(
  (ref) => AuthState.initializing,
);

enum AuthState { initializing, authenticated, unauthenticated, error }

class AuthService {
  final Ref _ref;
  bool _isInitializing = false;

  AuthService(this._ref);

  Future<void> initialize() async {
    if (_isInitializing) return;
    _isInitializing = true;

    try {
      // Set initial state
      _ref.read(authStateProvider.notifier).state = AuthState.initializing;
      // String version = await appVersion();
      // _ref.read(appVersionProvider.notifier).state = version;
      // Get current user
      final user = FirebaseAuth.instance.currentUser;

      if (user != null) {
        // User is signed in, initialize FCM
        await _ref.read(fcmServiceProvider).initialize();

        // Update user's last seen
        await FirebaseFirestore.instance.doc('users/${user.uid}').set({
          'lastSeenAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));

        // Load user profile
        await _ref.read(profileServiceProvider).loadProfile();

        // Load vendor profile only if the user has vendor role
        final profile = _ref.read(currentProfileProvider).valueOrNull;
        if (profile?.activeRoleResolved == AppRole.vendor) {
          await _ref.read(vendorProfileServiceProvider).loadVendorProfile();
        } else {
          _ref.read(currentVendorProfileProvider.notifier).setProfile(null);
        }

        _ref.read(authStateProvider.notifier).state = AuthState.authenticated;
      } else {
        _ref.read(authStateProvider.notifier).state = AuthState.unauthenticated;
      }
    } catch (e) {
      print('Error initializing auth service: $e');
      _ref.read(authStateProvider.notifier).state = AuthState.error;
    } finally {
      _isInitializing = false;
    }
  }

  Future<void> signIn(String email, String password) async {
    try {
      // _ref.read(authStateProvider.notifier).state = AuthState.initializing;

      final authRepository = _ref.read(authRepositoryProvider);
      await authRepository.signInWithEmailAndPassword(email, password);

      // Initialize FCM and update last seen after successful sign in
      await _ref.read(fcmServiceProvider).initialize();
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await FirebaseFirestore.instance.doc('users/${user.uid}').set({
          'lastSeenAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }

      // Load user profile
      await _ref.read(profileServiceProvider).loadProfile();

      // Load vendor profile only if the user has vendor role
      if (user != null) {
        final profile = _ref.read(currentProfileProvider).valueOrNull;
        if (profile?.activeRoleResolved == AppRole.vendor) {
          await _ref.read(vendorProfileServiceProvider).loadVendorProfile();
        } else {
          _ref.read(currentVendorProfileProvider.notifier).setProfile(null);
        }
      }

      _ref.read(authStateProvider.notifier).state = AuthState.authenticated;
    } catch (e) {
      print('Error signing in: $e');
      rethrow;
    }
  }

  Future<void> signOut() async {
    try {
      _ref.read(authStateProvider.notifier).state = AuthState.initializing;

      final authRepository = _ref.read(authRepositoryProvider);
      await authRepository.signOut();

      _ref.read(profileServiceProvider).clear();
      _ref.read(vendorProfileServiceProvider).clear();

      _ref.read(authStateProvider.notifier).state = AuthState.unauthenticated;
    } catch (e) {
      print('Error signing out: $e');
      _ref.read(authStateProvider.notifier).state = AuthState.error;
      rethrow;
    }
  }
}
