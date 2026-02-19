// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:tara_app/features/favorites/data/new_favorites_provider.dart';
// import 'package:tara_app/features/job/domain/models/job.model.dart';
// import 'package:tara_app/features/job/presentation/pages/favorites_controller.dart';
// import 'package:tara_app/features/job/presentation/pages/homepage_controller.dart';
// import 'package:tara_app/theme/color_styles.dart';

// class JobCard extends ConsumerWidget {
//   final Job job;
//   final VoidCallback onTap;

//   const JobCard({
//     Key? key,
//     required this.job,
//     required this.onTap,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final listFav = ref.watch(listFavProvider);
//     final listApplied = ref.watch(appliedJobsListProvider);

//     return GestureDetector(
//       onTap: onTap,
//       child: Column(
//         children: [
//           Card(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Stack(
//                   children: [
//                     Align(
//                       alignment: Alignment.center,
//                       child: SizedBox(
//                         child: job.photos!.isNotEmpty
//                             ? Image.network(
//                                 job.photos![0],
//                                 height: 100,
//                                 width: double.infinity,
//                                 fit: BoxFit.contain,
//                               )
//                             : Container(
//                                 color: Colors.grey,
//                               ),
//                         // job.photo!,
//                         height: 110,
//                         width: double.infinity,
//                         // fit: BoxFit.fitHeight,
//                       ),
//                     ),
//                     Column(
//                       // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         Align(
//                           alignment: Alignment.topRight,
//                           child: IconButton(
//                             onPressed: () {
//                               if (job.isFavorite == true) {
//                                 ref
//                                     .read(favoritesListProvider.notifier)
//                                     .removeFromFavorites(job.id!);
//                               } else {
//                                 ref
//                                     .read(favoritesListProvider.notifier)
//                                     .addToFavorites(job);
//                               }
//                             },
//                             icon: job.isFavorite == true
//                                 ? Icon(
//                                     Icons.favorite,
//                                     size: 30,
//                                     color: Colors.red[200],
//                                   )
//                                 : Icon(
//                                     Icons.favorite_border,
//                                     size: 30,
//                                     color: Colors.grey.shade300,
//                                   ),
//                           ),
//                         ),
//                         const SizedBox(
//                           height: 30,
//                         ),
//                         Align(
//                           alignment: Alignment.bottomRight,
//                           child: job.isApplied == true
//                               ? const Icon(
//                                   Icons.check_circle,
//                                   size: 30,
//                                   color: ColorStyles.ucanBlueLight,
//                                 )
//                               : const SizedBox.shrink(),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//                 // const SizedBox(
//                 //   height: 10,
//                 // ),
//                 // Expanded(
//                 //     child: Padding(
//                 //   padding: const EdgeInsets.all(0.0),
//                 //   child: Center(
//                 //     child: Column(
//                 //       children: [
//                 //         Text('${job.title}'),
//                 //         Text('${job.duration}'),
//                 //         Text('${job.rate}'),
//                 //         // Text('${job.location}'),
//                 //       ],
//                 //     ),
//                 //   ),
//                 // )),

//                 // Image.file(
//                 //   job.photo!,
//                 //   fit: BoxFit.cover,
//                 //   height: 100.0,
//                 //   width: double.infinity,
//                 // ),
//                 // Padding(
//                 //   padding: const EdgeInsets.all(8.0),
//                 //   child: Text(
//                 //     job.title!,
//                 //     style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
//                 //   ),
//                 // ),
//                 // Padding(
//                 //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                 //   child: Text(
//                 //     job.company!,
//                 //     style: TextStyle(fontSize: 16.0, color: Colors.grey[600]),
//                 //   ),
//                 // ),
//                 // Padding(
//                 //   padding: const EdgeInsets.all(8.0),
//                 //   child: Text(
//                 //     job.description!,
//                 //     maxLines: 2,
//                 //     overflow: TextOverflow.ellipsis,
//                 //     style: TextStyle(fontSize: 14.0),
//                 //   ),
//                 // ),
//               ],
//             ),
//           ),
//           Expanded(
//               child: Padding(
//             padding: const EdgeInsets.all(0.0),
//             child: Center(
//               child: Column(
//                 children: [
//                   FittedBox(
//                     fit: BoxFit.scaleDown,
//                     child: Text(
//                       '${job.title}',
//                       maxLines: 1,
//                       style: TextStyle(
//                         fontSize: 20,
//                       ),
//                     ),
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       Container(
//                         child: Column(
//                           children: [
//                             Text('${job.locationString}'),
//                           ],
//                         ),
//                       ),
//                       Container(
//                           child: Text(
//                         '${job.rate}',
//                         style: TextStyle(
//                             color: Colors.black,
//                             fontSize: 22,
//                             fontWeight: FontWeight.bold),
//                       )),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           )),
//         ],
//       ),
//     );
//   }
// }
