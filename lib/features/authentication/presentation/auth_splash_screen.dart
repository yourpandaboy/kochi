import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kochi/common_widgets/custom_loading_indicator.dart';
import 'package:kochi/features/authentication/data/auth_service.dart';
import 'package:kochi/theme/color_styles.dart';
import 'package:kochi/utils/app_theme.dart';

class AuthSplashScreen extends ConsumerStatefulWidget {
  final Widget child;

  const AuthSplashScreen({Key? key, required this.child}) : super(key: key);

  @override
  ConsumerState<AuthSplashScreen> createState() => _AuthSplashScreenState();
}

class _AuthSplashScreenState extends ConsumerState<AuthSplashScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize auth service when the splash screen is created
    Future.microtask(() => ref.read(authServiceProvider).initialize());
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);

    // Create a loading screen widget
    Widget buildLoadingScreen() {
      return Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [ColorStyles.kochiBlue, ColorStyles.kochiBlueLight],
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // App logo or name could go here
                const SizedBox(height: 24),
                const CustomLoadingIndicator(size: 48, color: Colors.white),
                const SizedBox(height: 24),
                Text(
                  'Loading...',
                  style: Theme.of(
                    context,
                  ).textTheme.headlineSmall?.copyWith(color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // Create an error screen widget
    Widget buildErrorScreen() {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 48),
              const SizedBox(height: 16),
              Text(
                'Something went wrong',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () {
                  ref.read(authServiceProvider).initialize();
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    // Show loading screen while initializing
    if (authState == AuthState.initializing) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: appTheme(),
        home: buildLoadingScreen(),
      );
    }

    // Show error screen if initialization failed
    if (authState == AuthState.error) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: appTheme(),
        home: buildErrorScreen(),
      );
    }

    // Show the main app content once initialized
    return widget.child;
  }
}
//   @override
//   Widget build(BuildContext context) {
//     final authState = ref.watch(authStateProvider);

//     // Show loading screen while initializing
//     if (authState == AuthState.initializing) {
//       return Scaffold(
//         body: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               colors: [
//                 Theme.of(context).colorScheme.primary,
//                 Theme.of(context).colorScheme.secondary,
//               ],
//             ),
//           ),
//           child: Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 // App logo or name could go here
//                 const SizedBox(height: 24),
//                 const CustomLoadingIndicator(
//                   size: 48,
//                   color: Colors.white,
//                 ),
//                 const SizedBox(height: 24),
//                 Text(
//                   'Loading...',
//                   style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                         color: Colors.white,
//                       ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       );
//     }

//     // Show error screen if initialization failed
//     if (authState == AuthState.error) {
//       return Scaffold(
//         body: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Icon(
//                 Icons.error_outline,
//                 color: Colors.red,
//                 size: 48,
//               ),
//               const SizedBox(height: 16),
//               Text(
//                 'Something went wrong',
//                 style: Theme.of(context).textTheme.headlineSmall,
//               ),
//               const SizedBox(height: 8),
//               TextButton(
//                 onPressed: () {
//                   ref.read(authServiceProvider).initialize();
//                 },
//                 child: const Text('Retry'),
//               ),
//             ],
//           ),
//         ),
//       );
//     }

//     // Show the main app content once initialized
//     return widget.child;
//   }
// }
