import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kochi/constants/app_sizes.dart';

class ErrorScreen extends StatelessWidget {
  const ErrorScreen({super.key, this.message = 'An error occurred'});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 80),
              gapH16,
              Text(
                message,
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              gapH32,
              ElevatedButton(
                onPressed: () {
                  // Try to go back to the home page
                  context.go('/');
                },
                child: const Text('Return to Home'),
              ),
              gapH16,
              TextButton(
                onPressed: () {
                  // Attempt to sign out and go to sign in page
                  context.go('/sign-in');
                },
                child: const Text('Sign Out'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
