// import 'package:easy_localization/easy_localization.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:kochi/common_widgets/appbar_widget.dart';
// import 'package:kochi/common_widgets/button_widget.dart';
// import 'package:kochi/features/profile/presentation/widgets/profile_header.dart';
// import 'package:kochi/features/submit/presentation/pages/submit_page.dart';
// import 'package:kochi/theme/color_styles.dart';

// class ProfilePage extends ConsumerWidget {
//   const ProfilePage({
//     super.key,
//     required String label,
//     required String detailsPath,
//   });

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return WillPopScope(
//       onWillPop: () async => false,
//       child: Scaffold(
//         appBar: UcanAppBar(),
//         body: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               ProfileHeader(),
//               // const SizedBox(
//               //   height: 20,
//               // ),
//               // Padding(
//               //   padding: const EdgeInsets.symmetric(horizontal: 10),
//               //   child: Text(
//               //     'Please log in to use all the features',
//               //     style: TextStyle(fontSize: 25),
//               //   ),
//               // ),
//               // Padding(
//               //   padding: const EdgeInsets.symmetric(horizontal: 10),
//               //   child: ElevatedButton(
//               //     style: ElevatedButton.styleFrom(
//               //         shape: RoundedRectangleBorder(
//               //           borderRadius: BorderRadius.circular(10.0),
//               //         ),
//               //         elevation: 0,
//               //         minimumSize: const Size.fromHeight(50)),
//               //     onPressed: () {
//               //       context.push('/login');

//               //       // Navigator.push(
//               //       //   context,
//               //       //   PageRouteBuilder(
//               //       //     pageBuilder: (context, animation, secondaryAnimation) =>
//               //       //         LogInPage(
//               //       //       label: '',
//               //       //       detailsPath: '',
//               //       //     ),
//               //       //     transitionsBuilder:
//               //       //         (context, animation, secondaryAnimation, child) {
//               //       //       const begin = Offset(0.0, 1.0);
//               //       //       const end = Offset.zero;
//               //       //       const curve = Curves.ease;

//               //       //       var tween = Tween(begin: begin, end: end)
//               //       //           .chain(CurveTween(curve: curve));
//               //       //       var offsetAnimation = animation.drive(tween);

//               //       //       return SlideTransition(
//               //       //         position: offsetAnimation,
//               //       //         child: child,
//               //       //       );
//               //       //     },
//               //       //   ),
//               //       // );
//               //     },
//               //     child: Padding(
//               //       padding: const EdgeInsets.all(8.0),
//               //       child: const Text(
//               //         'Log in',
//               //         style: TextStyle(fontSize: 18.0),
//               //       ).tr(),
//               //     ),
//               //   ),
//               // ),
//               const SizedBox(height: 30),
//               const Divider(),
//               const SizedBox(height: 10),
//               // ButtonWidget(
//               //   title: 'My Applications',
//               //   icon: Icons.file_copy,
//               //   onPress: () {},
//               // ),
//               ButtonWidget(
//                 title: 'Upload files',
//                 icon: Icons.upload_file,
//                 onPress: () {
//                   Navigator.push(
//                     context,
//                     PageRouteBuilder(
//                       pageBuilder: (context, animation, secondaryAnimation) =>
//                           SubmitPage(),
//                       transitionsBuilder:
//                           (context, animation, secondaryAnimation, child) {
//                             const begin = Offset(1.0, 0.0);
//                             const end = Offset.zero;
//                             const curve = Curves.ease;

//                             var tween = Tween(
//                               begin: begin,
//                               end: end,
//                             ).chain(CurveTween(curve: curve));
//                             var offsetAnimation = animation.drive(tween);

//                             return SlideTransition(
//                               position: offsetAnimation,
//                               child: child,
//                             );
//                           },
//                     ),
//                   );
//                 },
//               ),
//               ButtonWidget(
//                 title: 'Settings',
//                 icon: Icons.settings,
//                 onPress: () {},
//               ),
//               const Divider(),
//               ButtonWidget(
//                 title: 'Information',
//                 icon: Icons.info_rounded,
//                 onPress: () {},
//               ),
//               ButtonWidget(
//                 title: 'Logout',
//                 icon: Icons.logout,
//                 onPress: () {
//                   FirebaseAuth.instance.signOut();
//                 },
//               ),
//             ],
//           ),
//         ),
//         // bottomNavigationBar: BottomNavigationWidget(),
//       ),
//     );
//   }
// }

// class ProfileWidget extends StatelessWidget {
//   const ProfileWidget({
//     Key? key,
//     required this.title,
//     required this.icon,
//     required this.onPress,
//     this.endIcon = true,
//     this.textColor,
//   }) : super(key: key);

//   final String title;
//   final IconData icon;
//   final VoidCallback onPress;
//   final bool endIcon;
//   final Color? textColor;

//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       onTap: onPress,
//       leading: Container(
//         width: 40,
//         height: 40,
//         decoration: BoxDecoration(borderRadius: BorderRadius.circular(100)),
//         child: Icon(icon),
//       ),
//       title: Text(title),
//       trailing: endIcon
//           ? Container(
//               width: 30,
//               height: 30,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(100),
//                 color: Colors.grey.withOpacity(0.1),
//               ),
//               child: const Icon(
//                 Icons.arrow_right,
//                 size: 18,
//                 color: Colors.grey,
//               ),
//             )
//           : null,
//     );
//   }
// }
