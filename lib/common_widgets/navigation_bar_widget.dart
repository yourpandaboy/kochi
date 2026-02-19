// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:tara_app/features/job/presentation/pages/homepage_controller.dart';
// import 'package:tara_app/routing/go_router.dart';

// class BottomNavigationWidget extends ConsumerStatefulWidget {
//   const BottomNavigationWidget({Key? key}) : super(key: key);
//   @override
//   ConsumerState<BottomNavigationWidget> createState() =>
//       _BottomNavigationWidgetState();
// }

// class _BottomNavigationWidgetState
//     extends ConsumerState<BottomNavigationWidget> {
//   int _currentIndex = 0;

//   static const List<String> _paths = [
//     '/',
//     '/favorites',
//     // '/schedules',
//     '/schedules',
//     '/profile',
//   ];
//   @override
//   Widget build(BuildContext context) {
//     // final indexBottomNavbar = ref.watch(indexBottomNavbarProvider);
//     // final goRouter = ref.watch(goRouterProvider);
//     // goRouter.getProperty(property)

//     return BottomNavigationBar(
//         currentIndex: _currentIndex,
//         onTap: (index) {
//           setState(() => _currentIndex = index);
//           ref.read(goRouterProvider).go(_paths[index]);
//         },
//         items: const [
//           BottomNavigationBarItem(
//               icon: Icon(
//                 Icons.home,
//                 color: Colors.blueGrey,
//                 size: 30,
//               ),
//               label: 'Home'),
//           BottomNavigationBarItem(
//               icon: Icon(
//                 Icons.favorite,
//                 color: Colors.blueGrey,
//                 size: 30,
//               ),
//               label: 'Favorites'),
//           BottomNavigationBarItem(
//               icon: Icon(
//                 Icons.task,
//                 color: Colors.blueGrey,
//                 size: 30,
//               ),
//               label: 'Schedules'),
//           BottomNavigationBarItem(
//               icon: Icon(
//                 Icons.person,
//                 color: Colors.blueGrey,
//                 size: 30,
//               ),
//               label: 'Profile'),
//         ]);
//   }
// }
