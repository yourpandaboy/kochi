import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:kochi/features/authentication/data/auth_repository.dart';
import 'package:kochi/notifications/domain/notification.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notifications_repository.g.dart';

class NotificationsRepository {
  NotificationsRepository(this._firestore, this._auth);
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  Stream<List<NotificationItem>> getAdminNotifications() {
    final user = _auth.currentUser;
    if (user == null) return Stream.value([]);

    try {
      return _firestore
          .collection('notifications')
          .where('userId', isEqualTo: user.uid)
          .orderBy('timestamp', descending: true)
          .snapshots()
          .map(
            (snapshot) => snapshot.docs
                .map((doc) => NotificationItem.fromFirestore(doc))
                .toList(),
          )
          .handleError((error) {
            print('Error in getAdminNotifications: $error');
            return <NotificationItem>[];
          });
    } catch (e) {
      print('Exception in getAdminNotifications: $e');
      return Stream.value([]);
    }
  }

  Stream<List<NotificationItem>> getApplicantNotifications() {
    final user = _auth.currentUser;
    if (user == null) return Stream.value([]);

    try {
      return _firestore
          .collection('notifications')
          .where('userId', isEqualTo: user.uid)
          .orderBy('timestamp', descending: true)
          .snapshots()
          .map(
            (snapshot) => snapshot.docs
                .map((doc) => NotificationItem.fromFirestore(doc))
                .toList(),
          )
          .handleError((error) {
            print('Error in getApplicantNotifications: $error');
            return <NotificationItem>[];
          });
    } catch (e) {
      print('Exception in getApplicantNotifications: $e');
      return Stream.value([]);
    }
  }

  Future<void> markAsRead(String notificationId) async {
    await _firestore.collection('notifications').doc(notificationId).update({
      'isRead': true,
    });
  }

  Future<void> markAllAsRead() async {
    final user = _auth.currentUser;
    if (user == null) return;

    final batch = _firestore.batch();
    final notifications = await _firestore
        .collection('notifications')
        .where('userId', isEqualTo: user.uid)
        .where('isRead', isEqualTo: false)
        .get();

    for (var doc in notifications.docs) {
      batch.update(doc.reference, {'isRead': true});
    }

    await batch.commit();
  }
}

@Riverpod(keepAlive: true)
NotificationsRepository notificationsRepository(
  NotificationsRepositoryRef ref,
) {
  return NotificationsRepository(
    FirebaseFirestore.instance,
    FirebaseAuth.instance,
  );
}

@riverpod
Stream<List<NotificationItem>> notifications(NotificationsRef ref) async* {
  final isAdmin = await ref.watch(isCurrentUserAdminProvider.future);
  final repository = ref.watch(notificationsRepositoryProvider);

  if (isAdmin) {
    yield* repository.getAdminNotifications();
  } else {
    yield* repository.getApplicantNotifications();
  }
}
