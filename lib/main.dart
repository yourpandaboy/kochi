import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:kochi/routing/go_router.dart';
import 'package:kochi/utils/app_theme.dart';
import 'package:flutter/material.dart';
// import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:kochi/features/authentication/presentation/auth_splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await EasyLocalization.ensureInitialized();

  // // Enable all orientations
  // SystemChrome.setPreferredOrientations([
  //   DeviceOrientation.portraitUp,
  //   DeviceOrientation.portraitDown,
  //   DeviceOrientation.landscapeLeft,
  //   DeviceOrientation.landscapeRight,
  // ]);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FirebaseAppCheck.instance.activate(
    androidProvider: AndroidProvider.debug, // For your Android app
    appleProvider: AppleProvider.debug, // For your iOS app
  );

  usePathUrlStrategy();

  // final appBootstrap = AppBootstrap();

  runApp(
    const ProviderScope(child: MyApp()),
    // EasyLocalization(
    //   supportedLocales: const [Locale('en', 'US')],
    //   path: 'assets/lang',
    //   fallbackLocale: const Locale('en', 'US'),
    //   child: const ProviderScope(child: MyApp()),
    // ),
  );
  // * uncomment this to connect to the Firebase emulators
  // await appBootstrap.setupEmulators();
  // create a container configured with all the Firebase repositories
  // final container = await appBootstrap.createFirebaseProviderContainer();
  // use the container above to create the root widget
  // final root = appBootstrap.createRootWidget(container: container);
  // start the app
  // runApp();
}

class MyApp extends ConsumerWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);

    return AuthSplashScreen(
      child: MaterialApp.router(
        title: 'KoChi',
        debugShowCheckedModeBanner: false,
        routerConfig: router,
        // localizationsDelegates: context.localizationDelegates,
        // supportedLocales: context.supportedLocales,
        // locale: context.locale,
        theme: appTheme(),
      ),
    );
  }
}
