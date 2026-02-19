import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:tara_app/features/authentication/presentation/pages/log_in_page.dart';
// import 'package:tara_app/features/location/presentation/pages/gps_page.dart';
import 'package:flutter/material.dart';

// class AppRouter {
//   final RouteObserver<PageRoute> routeObserver;

//   AppRouter() : routeObserver = RouteObserver<PageRoute>();

//   Route<dynamic> getRoute(RouteSettings settings) {
//     switch (settings.name) {
//       // case Pages.logIn:
//       //   return _buildRoute(settings, LogInPage());
//       case Pages.home:
//       // return _buildRoute(settings, const HomePage());
//       // TODO Add other pages
//       default:
//         throw Exception('Route not found');
//     }
//   }

//   MaterialPageRoute _buildRoute<T>(RouteSettings settings, Widget builder) {
//     return MaterialPageRoute<T>(
//       settings: settings,
//       builder: (ctx) => builder,
//     );
//   }
// }

// final appRouterProvider = Provider<AppRouter>((ref) => AppRouter());

/// Source: https://stackoverflow.com/a/69299440/15088304
///
/// Used for a global context.
class NavigationService {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
}

BuildContext? globalContext() => NavigationService.navigatorKey.currentContext;
