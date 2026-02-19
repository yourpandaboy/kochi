import 'dart:async';

import 'package:kochi/features/authentication/data/auth_repository.dart';
import 'package:kochi/features/authentication/data/auth_service.dart';
import 'package:kochi/features/authentication/presentation/sign_in/email_password_sign_in_form_type.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'email_password_sign_in_controller.g.dart';

// Custom class to return registration result with message
class AuthResult {
  final bool success;
  final String? message;
  final bool isRegistration;

  AuthResult({
    required this.success,
    this.message,
    this.isRegistration = false,
  });
}

@riverpod
class EmailPasswordSignInController extends _$EmailPasswordSignInController {
  @override
  FutureOr<void> build() {
    // nothing to do
  }

  Future<AuthResult> submit({
    required String email,
    required String password,
    String? name,
    required EmailPasswordSignInFormType formType,
  }) async {
    state = const AsyncValue.loading();
    try {
      switch (formType) {
        case EmailPasswordSignInFormType.signIn:
          await _signIn(email, password);
          state = const AsyncValue.data(null);
          return AuthResult(success: true);

        case EmailPasswordSignInFormType.register:
          await _register(email, password, name);
          state = const AsyncValue.data(null);
          return AuthResult(
            success: true,
            message:
                'Account created successfully! Please sign in with your credentials.',
            isRegistration: true,
          );
      }
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return AuthResult(success: false, message: e.toString());
    }
  }

  Future<void> _signIn(String email, String password) async {
    final authService = ref.read(authServiceProvider);
    await authService.signIn(email, password);
  }

  Future<void> _register(String email, String password, String? name) async {
    final authRepository = ref.read(authRepositoryProvider);
    // Create the user account
    await authRepository.createUserWithEmailAndPassword(
      email,
      password,
      name: name ?? 'Guest',
    );

    // Sign out immediately after registration so user has to log in
    await authRepository.signOut();
  }
}
