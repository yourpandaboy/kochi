import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kochi/common_widgets/error_screen.dart';
import 'package:kochi/common_widgets/splash_screen.dart';
import 'package:kochi/features/authentication/data/auth_repository.dart';
import 'package:kochi/features/authentication/data/auth_service.dart';
import 'package:kochi/features/authentication/presentation/sign_in/email_password_sign_in_form_type.dart';
import 'package:kochi/features/authentication/presentation/sign_in/email_password_sign_in_screen.dart';
import 'package:kochi/features/consumer/presentation/consumer_shell_scaffold.dart';
import 'package:kochi/features/consumer/presentation/pages/consumer_favorites_page.dart';
import 'package:kochi/features/consumer/presentation/pages/consumer_home_page.dart';
import 'package:kochi/features/consumer/presentation/pages/consumer_profile_page.dart';
import 'package:kochi/features/consumer/presentation/pages/consumer_search_page.dart';
import 'package:kochi/features/consumer/presentation/pages/consumer_stamp_page.dart';
import 'package:kochi/features/onboarding/presentation/onboarding_screen.dart';
import 'package:kochi/features/vendor_profile/presentation/pages/vendor_home_page.dart';
import 'package:kochi/features/vendor_profile/presentation/pages/vendor_menu_item_editor_page.dart';
import 'package:kochi/features/vendor_profile/presentation/pages/vendor_menu_page.dart';
import 'package:kochi/features/vendor_profile/presentation/pages/vendor_more_page.dart';
import 'package:kochi/features/vendor_profile/presentation/pages/vendor_profile_page.dart';
import 'package:kochi/features/vendor_profile/presentation/pages/vendor_profile_setup_page.dart';
import 'package:kochi/features/vendor_profile/presentation/vendor_shell_scaffold.dart';
import 'package:kochi/routing/app_startup.dart';
import 'package:kochi/routing/go_router_refresh_stream.dart';
import 'package:kochi/routing/not_found_screen.dart';

enum AppRoute { onboarding, signIn, home, profile, favorites, notifications }

final rootNavigatorKey = GlobalKey<NavigatorState>();
// Consumer shell nav keys
final consumerHomeNavKey = GlobalKey<NavigatorState>(
  debugLabel: 'consumerHome',
);
final consumerFavoritesNavKey = GlobalKey<NavigatorState>(
  debugLabel: 'consumerFavorites',
);
final consumerSearchNavKey = GlobalKey<NavigatorState>(
  debugLabel: 'consumerSearch',
);
final consumerStampNavKey = GlobalKey<NavigatorState>(
  debugLabel: 'consumerStamp',
);
final consumerProfileNavKey = GlobalKey<NavigatorState>(
  debugLabel: 'consumerProfile',
);
// Vendor shell nav keys
final vendorHomeNavKey = GlobalKey<NavigatorState>(debugLabel: 'vendorHome');
final vendorMenuNavKey = GlobalKey<NavigatorState>(debugLabel: 'vendorMenu');
final vendorProfileNavKey = GlobalKey<NavigatorState>(
  debugLabel: 'vendorProfile',
);
final vendorMoreNavKey = GlobalKey<NavigatorState>(debugLabel: 'vendorMore');

// class GoRouter {}

final goRouterProvider = Provider<GoRouter>((ref) {
  // final rootNavigatorKey = GlobalKey<NavigatorState>();
  // private navigators
  final appStartupState = ref.watch(appStartupProvider);
  final authRepository = ref.watch(authRepositoryProvider);
  final authState = ref.watch(authStateProvider);
  return GoRouter(
    // Set initial location
    initialLocation: '/',
    navigatorKey: rootNavigatorKey,
    debugLogDiagnostics: true,

    redirect: (context, state) async {
      try {
        // Wait for startup / auth initialization
        if (appStartupState.isLoading || authState == AuthState.initializing) {
          return null;
        }

        final user = authRepository.currentUser;
        final isLoggedIn = user != null;
        final path = state.uri.path;

        // Consumer shell and sign-in are always accessible (guest-friendly)
        if (path.startsWith('/consumer') || path == '/sign-in') {
          // If a logged-in vendor somehow lands on /consumer, keep them there —
          // they can switch back via the profile tab.
          return null;
        }

        // Root → consumer shell for everyone
        if (path == '/') {
          return '/consumer';
        }

        // Vendor shell requires authentication
        if (path.startsWith('/vendor')) {
          if (!isLoggedIn) return '/sign-in';
        }

        // Admin routes
        if (isLoggedIn) {
          final isAdmin = await user.isAdmin();
          final isSuperAdmin = await user.isSuperAdmin();
          if (!isAdmin && path.startsWith('/admin')) return '/consumer';
          if (!isSuperAdmin && path.startsWith('/super-admin'))
            return '/consumer';
        } else {
          if (path.startsWith('/admin') || path.startsWith('/super-admin')) {
            return '/sign-in';
          }
        }

        return null;
      } catch (e) {
        debugPrint('Router error: $e');
        return '/error';
      }
    },
    refreshListenable: GoRouterRefreshStream(authRepository.authStateChanges()),

    // Define routes for each page
    routes: [
      // ── Utility routes ──────────────────────────────────────────────────────
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: '/',
        redirect: (_, __) => '/consumer',
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: '/sign-in',
        name: AppRoute.signIn.name,
        pageBuilder: (context, state) => const MaterialPage(
          fullscreenDialog: true,
          child: EmailPasswordSignInScreen(
            formType: EmailPasswordSignInFormType.signIn,
          ),
        ),
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: '/error',
        builder: (context, state) {
          final message =
              state.uri.queryParameters['message'] ?? 'An error occurred';
          return ErrorScreen(message: message);
        },
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: '/startup',
        pageBuilder: (context, state) => NoTransitionPage(
          child: AppStartupWidget(onLoaded: (_) => const SizedBox.shrink()),
        ),
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: '/onboarding',
        name: AppRoute.onboarding.name,
        pageBuilder: (context, state) =>
            const NoTransitionPage(child: OnboardingScreen()),
      ),
      // ── Consumer shell (guest-accessible) ───────────────────────────────────
      StatefulShellRoute.indexedStack(
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state, navigationShell) =>
            ConsumerShellScaffold(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            navigatorKey: consumerHomeNavKey,
            routes: [
              GoRoute(
                path: '/consumer',
                name: AppRoute.home.name,
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: ConsumerHomePage()),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: consumerFavoritesNavKey,
            routes: [
              GoRoute(
                path: '/consumer/favorites',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: ConsumerFavoritesPage()),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: consumerSearchNavKey,
            routes: [
              GoRoute(
                path: '/consumer/search',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: ConsumerSearchPage()),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: consumerStampNavKey,
            routes: [
              GoRoute(
                path: '/consumer/stamps',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: ConsumerStampPage()),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: consumerProfileNavKey,
            routes: [
              GoRoute(
                path: '/consumer/profile',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: ConsumerProfilePage()),
              ),
            ],
          ),
        ],
      ),
      // StatefulShellRoute.indexedStack(
      //   parentNavigatorKey: rootNavigatorKey,
      //   builder: (context, state, navigationShell) {
      //     // the UI shell
      //     return ScaffoldWithNestedNavigation(
      //       navigationShell: navigationShell,
      //     );
      //   },
      //   branches: [
      //     StatefulShellBranch(
      //       navigatorKey: homeNavigatorKey,
      //       routes: [
      //         // top route inside branch
      //         GoRoute(
      //           name: 'home',
      //           path: 'home',
      //           pageBuilder: (context, state) {
      //             final isAdminUser =
      //                 ref.read(isCurrentUserAdminProvider).value ?? false;
      //             if (isAdminUser) {
      //               return NoTransitionPage(
      //                 child: AdminDashboard(
      //                   detailsPath: 'home',
      //                   label: 'job',
      //                 ),
      //               );
      //             }

      //             return const NoTransitionPage(
      //               child: HomePage(
      //                 'home',
      //                 'home/job',
      //                 jobsNearMePath: 'home/jobsNearMe',
      //                 partnersPagePath: 'home/partnersPage',
      //               ),
      //             );
      //           },
      //           routes: [
      //             GoRoute(
      //               parentNavigatorKey: rootNavigatorKey,
      //               path: 'jobInfo',
      //               name: 'jobInfo',
      //               pageBuilder: (context, state) {
      //                 final job = state.extra as Job?;
      //                 return CustomTransitionPage(
      //                   key: state.pageKey,
      //                   child: AdminJobInfo(label: 'job', job: job!),
      //                   transitionsBuilder:
      //                       (
      //                         context,
      //                         animation,
      //                         secondaryAnimation,
      //                         child,
      //                       ) {
      //                         // Fade transition for the background
      //                         return FadeTransition(
      //                           opacity: CurvedAnimation(
      //                             parent: animation,
      //                             curve: Curves.easeInOut,
      //                           ),
      //                           // Slide transition for the modal
      //                           child: SlideTransition(
      //                             position:
      //                                 Tween<Offset>(
      //                                   begin: const Offset(0, 0.3),
      //                                   end: Offset.zero,
      //                                 ).animate(
      //                                   CurvedAnimation(
      //                                     parent: animation,
      //                                     curve: Curves.easeOut,
      //                                   ),
      //                                 ),
      //                             child: child,
      //                           ),
      //                         );
      //                       },
      //                   transitionDuration: const Duration(
      //                     milliseconds: 500,
      //                   ),
      //                   opaque: false,
      //                   barrierDismissible: true,
      //                   barrierColor: Colors.black54,
      //                 );
      //               },
      //             ),
      //             GoRoute(
      //               parentNavigatorKey: homeNavigatorKey,
      //               path: 'totalApplicants',
      //               name: 'totalApplicants',
      //               builder: (context, state) {
      //                 // final job = state.extra as Job?;
      //                 return NewApplicantsListPage(
      //                   // label: 'job',
      //                   // job: job,
      //                 );
      //               },
      //             ),
      //             GoRoute(
      //               parentNavigatorKey: homeNavigatorKey,
      //               path: 'activeJobs',
      //               name: 'activeJobs',
      //               builder: (context, state) {
      //                 return AdminPostedJobsPage(
      //                   label: 'activeJobs',
      //                   detailsPath: 'activeJobs',
      //                 );
      //               },
      //             ),
      //             GoRoute(
      //               path: 'notifications',
      //               name: AppRoute.notifications.name,
      //               pageBuilder: (context, state) =>
      //                   const NoTransitionPage(child: NotificationsPage()),
      //             ),
      //             // child route
      //             GoRoute(
      //               parentNavigatorKey: homeNavigatorKey,
      //               path: 'applicantJob',
      //               name: 'applicantJob',
      //               builder: (context, state) {
      //                 final job = state.extra as Job?;
      //                 return JobPage(label: 'job', job: job);
      //               },
      //             ),
      //             GoRoute(
      //               parentNavigatorKey: homeNavigatorKey,
      //               path: 'jobsNearMe',
      //               builder: (context, state) {
      //                 return JobsNearMePage(label: 'jobsNearMe');
      //               },
      //             ),
      //             GoRoute(
      //               parentNavigatorKey: homeNavigatorKey,
      //               path: 'partnersPage',
      //               builder: (context, state) {
      //                 var data = state.extra! as Map<String, Partner>;

      //                 return PartnersPage(
      //                   label: 'partnersPage',
      //                   detailsPath: 'partnersPage',
      //                   // partner: data["partner"],
      //                 );
      //               },
      //             ),
      //           ],
      //         ),
      //       ],
      //     ),
      //     StatefulShellBranch(
      //       navigatorKey: myJobsNavigatorKey,
      //       routes: [
      //         // top route inside branch
      //         GoRoute(
      //           path: 'myJobs',
      //           name: 'myJobs',
      //           pageBuilder: (context, state) =>
      //               const NoTransitionPage(child: MyJobsPage()),
      //           routes: [
      //             // child route
      //             GoRoute(
      //               path: 'favoriteJob',
      //               name: 'favoriteJob',
      //               builder: (context, state) {
      //                 final job = state.extra as Job?;
      //                 return JobPage(label: 'job', job: job);
      //               },
      //             ),
      //             GoRoute(
      //               path: 'appliedJob',
      //               name: 'appliedJob',
      //               builder: (context, state) {
      //                 final job = state.extra as Job?;
      //                 return JobPage(label: 'job', job: job);
      //               },
      //             ),
      //           ],
      //         ),
      //       ],
      //     ),
      //     StatefulShellBranch(
      //       navigatorKey: addNavigatorKey,
      //       routes: [
      //         // top route inside branch
      //         GoRoute(
      //           path: 'add',
      //           pageBuilder: (context, state) =>
      //               const NoTransitionPage(child: NewEditJobScreen()),
      //           routes: [
      //             // child route
      //           ],
      //         ),
      //       ],
      //     ),
      //     StatefulShellBranch(
      //       navigatorKey: profileNavigatorKey,
      //       routes: [
      //         // top route inside branch
      //         GoRoute(
      //           path: 'profile',
      //           pageBuilder: (context, state) => const NoTransitionPage(
      //             child: ProfilePage(
      //               label: 'profile',
      //               detailsPath: 'profile/edit',
      //             ),
      //           ),
      //           routes: [
      //             // child route
      //             GoRoute(
      //               parentNavigatorKey: profileNavigatorKey,
      //               path: 'edit',
      //               builder: (context, state) => EditProfilePage(
      //                 // label: 'edit',
      //               ),
      //             ),
      //           ],
      //         ),
      //       ],
      //     ),
      //   ],
      // ),
      // GoRoute(
      //   parentNavigatorKey: rootNavigatorKey,
      //   path: 'filter',
      //   pageBuilder: (context, state) {
      //     return const NoTransitionPage(
      //       child: FilterPage(
      //         label: 'filter',
      //         detailsPath: 'filter/industry',
      //       ),
      //     );
      //   },
      //   routes: [
      //     // child route
      //     GoRoute(
      //       // parentNavigatorKey: rootNavigatorKey,
      //       // path: '/filter/industry',
      //       // builder: (context, state) {
      //       //   return const FilterByIndustryPage();
      //       // },
      //       name: 'filterIndustry',
      //       path: 'filterIndustry',
      //       pageBuilder: (context, state) => MaterialPage(
      //         key: state.pageKey,
      //         child: const FilterByIndustryPage(),
      //       ),
      //     ),
      //   ],
      // ),
      // GoRoute(
      //   path: 'applicants',
      //   pageBuilder: (context, state) =>
      //       NoTransitionPage(child: ApplicantsPage()),
      //   routes: [
      //     // child route
      //     GoRoute(
      //       path: 'details',
      //       builder: (context, state) => JobPage(label: 'job', job: null),
      //     ),
      //   ],
      // ),
      // GoRoute(
      //   parentNavigatorKey: rootNavigatorKey,
      //   path: 'applicant/:id',
      //   name: AppRoute.applicant.name,
      //   pageBuilder: (context, state) {
      //     final applicantId = state.pathParameters['id']!;
      //     // final extra = state.extra as Map<String, dynamic>;
      //     // final jobId = extra['jobId'] as String;
      //     return MaterialPage(
      //       child: NewApplicantPage(
      //         applicantId: applicantId,
      //         // jobId: jobId,
      //       ),
      //     );
      //   },
      // ),
      StatefulShellRoute.indexedStack(
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state, navigationShell) {
          return VendorShellScaffold(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            navigatorKey: vendorHomeNavKey,
            routes: [
              GoRoute(
                path: '/vendor',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: VendorHomePage()),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: vendorMenuNavKey,
            routes: [
              GoRoute(
                path: '/vendor/menu',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: VendorMenuPage()),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: vendorProfileNavKey,
            routes: [
              GoRoute(
                path: '/vendor/profile',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: VendorProfilePage()),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: vendorMoreNavKey,
            routes: [
              GoRoute(
                path: '/vendor/more',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: VendorMorePage()),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: '/vendor/profile-setup',
        builder: (context, state) => const VendorProfileSetupPage(),
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: '/vendor/menu-item/new',
        builder: (context, state) => const VendorMenuItemEditorPage(),
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: '/vendor/menu-item/:id',
        builder: (context, state) =>
            VendorMenuItemEditorPage(itemId: state.pathParameters['id']),
      ),
    ],
    errorPageBuilder: (context, state) =>
        const NoTransitionPage(child: NotFoundScreen()),
  );
});

// class Profile {
//   const Profile({required String label});
// }

// 3. Define helper methods for navigation (optional)
// extension AppRouteExtension on AppRoute {
//   String get path {
//     switch (this) {
//       case AppRoute.home:
//         return '/';
//       case AppRoute.profile:
//         return '/profile';
//       case AppRoute.schedules:
//         return '/schedules';
//       case AppRoute.favorites:
//         return '/favorites';
//       case AppRoute.job:
//         return '/job';
//     }
//   }

//   String get name {
//     return toString().split('.').last;
//   }
// }
