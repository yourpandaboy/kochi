import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kochi/common_widgets/appbar_widget.dart';
import 'package:kochi/features/authentication/data/auth_repository.dart';
import 'package:kochi/notifications/data/notifications_repository.dart';
import 'package:kochi/notifications/domain/notification.dart';
import 'package:kochi/theme/color_styles.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:go_router/go_router.dart';
import 'package:collection/collection.dart' show IterableExtension;

class NotificationsPage extends ConsumerWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notificationsStream = ref.watch(notificationsProvider);

    return Scaffold(
      appBar: const KochiAppBar(showSwitchBtn: false),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Notifications',
                  style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    ref.read(notificationsRepositoryProvider).markAllAsRead();
                  },
                  child: const Text('Mark all as read'),
                ),
              ],
            ),
          ),
          Expanded(
            child: notificationsStream.when(
              data: (notifications) {
                if (notifications.isEmpty) {
                  return const Center(child: Text('No notifications'));
                }

                return ListView.builder(
                  itemCount: notifications.length,
                  itemBuilder: (context, index) {
                    final notification = notifications[index];
                    return NotificationTile(notification: notification);
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(child: Text('Error: $error')),
            ),
          ),
        ],
      ),
    );
  }
}

class NotificationTile extends ConsumerWidget {
  const NotificationTile({super.key, required this.notification});

  final NotificationItem notification;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: notification.isRead
            ? Colors.grey.shade200
            : ColorStyles.kochiBlue.withOpacity(0.1),
        child: Icon(
          _getNotificationIcon(),
          color: notification.isRead ? Colors.grey : ColorStyles.kochiBlue,
        ),
      ),
      title: Text(
        notification.title,
        style: TextStyle(
          fontWeight: notification.isRead ? FontWeight.normal : FontWeight.bold,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(notification.message),
          const SizedBox(height: 4),
          Text(
            timeago.format(notification.timestamp),
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
      onTap: () {
        if (!notification.isRead) {
          ref.read(notificationsRepositoryProvider).markAsRead(notification.id);
        }
        _handleNotificationTap(context, notification, ref);
        // Handle navigation based on notification type
        _handleNotificationTypeTap(context, notification, ref);
      },
    );
  }

  IconData _getNotificationIcon() {
    switch (notification.type) {
      case 'job_application':
        return Icons.work;
      case 'application_status':
        return Icons.assignment;
      default:
        return Icons.notifications;
    }
  }

  void _handleNotificationTap(
    BuildContext context,
    NotificationItem notification,
    WidgetRef ref,
  ) {
    if (notification.type == 'job_approval' &&
        notification.data['data']['jobId'] != null) {
      // Get the job from the existing jobs stream
      // final jobs2 = ref.read(appliedJobsListProvider);
      // final job2 = jobs2.firstWhereOrNull(
      //   (job) => job.id == notification.data['data']['jobId'],
      // );
      // final jobs = ref.read(jobsListProvider);
      // final job = jobs.firstWhereOrNull(
      //   (job) => job.id == notification.data['data']['jobId'],
      // );

      // if (job != null) {
      //   context.goNamed(AppRoute.job.name, extra: job2);
      // }
    }
  }

  void _handleNotificationTypeTap(
    BuildContext context,
    NotificationItem notification,
    WidgetRef ref,
  ) async {
    final isAdminUser = ref.watch(isCurrentUserAdminProvider).value ?? false;
    // final jobsList = ref.watch(jobsListProvider);
    // Job? targetJob = jobsList.firstWhereOrNull(
    //   (job) => job.id == notification.data['jobId'],
    // );
    // switch (notification.type) {
    //   case 'new_application':
    //     // Navigate to specific applicant page if admin, job details if applicant
    //     if (isAdminUser) {
    //       final applicantId = notification.data['data']['applicantId'];
    //       final jobId = notification.data['jobId'];
    //       if (applicantId != null && jobId != null) {
    //         context.push(
    //           '/applicant/$applicantId',
    //           extra: {'applicantId': applicantId, 'jobId': jobId},
    //         );
    //       }
    //     } else {
    //       context.go('/home/job', extra: targetJob);
    //     }
    //     break;
    //   case 'application_status':
    //     // Navigate to job details
    //     context.go('/home/job', extra: notification.data['job']);
    //     break;
    // }
  }
}
