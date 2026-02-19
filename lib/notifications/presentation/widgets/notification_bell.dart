import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kochi/notifications/data/notifications_repository.dart';
import 'package:badges/badges.dart' as badges;

class NotificationBell extends ConsumerWidget {
  const NotificationBell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notificationsStream = ref.watch(notificationsProvider);

    return notificationsStream.when(
      data: (notifications) {
        final hasUnread = notifications.any(
          (notification) => !notification.isRead,
        );

        return badges.Badge(
          position: badges.BadgePosition.topEnd(top: -2, end: -2),
          showBadge: hasUnread,
          badgeContent: const Text(
            '',
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
          badgeStyle: const badges.BadgeStyle(
            badgeColor: Colors.red,
            padding: EdgeInsets.all(4),
          ),
          child: IconButton(
            icon: Icon(Icons.notifications_outlined, color: Colors.white),
            onPressed: () {
              context.go('/consumer');
            },
          ),
        );
      },
      loading: () => const IconButton(
        icon: Icon(Icons.notifications_outlined, color: Colors.white),
        onPressed: null,
      ),
      error: (_, __) => const IconButton(
        icon: Icon(Icons.notifications_outlined, color: Colors.white),
        onPressed: null,
      ),
    );
  }
}
