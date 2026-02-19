import 'package:flutter/material.dart';
import 'package:kochi/constants/app_sizes.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Replace 'assets/images/logo.png' with your app's logo
            Image.asset('assets/images/tara-logo.png', width: 120, height: 120),
            gapH16,
            const CircularProgressIndicator(),
            gapH16,
            const Text(
              'TARA',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
