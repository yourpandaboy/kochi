import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationItem {
  final String id;
  final String title;
  final String message;
  final DateTime timestamp;
  final bool isRead;
  final String type;
  final String? jobId;
  final Map<String, dynamic> data;

  NotificationItem({
    this.jobId,
    required this.id,
    required this.title,
    required this.message,
    required this.timestamp,
    required this.isRead,
    required this.type,
    required this.data,
  });

  factory NotificationItem.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    // final timestamp = (data['timestamp'] as Timestamp).toDate();
    final timestamp = data['timestamp'] != null
        ? (data['timestamp'] as Timestamp).toDate()
        : DateTime.now();

    String title = 'New Notification';
    String message = '';

    switch (data['type']) {
      case 'job_application':
        title = 'New Job Application';
        message =
            '${data['applicantName'] ?? 'Someone'} applied for ${data['jobTitle'] ?? 'your job posting'}';
        break;
      case 'application_status':
        title = 'Application Update';
        message =
            'Your application for ${data['jobTitle']} has been ${data['status']}';
        break;
      default:
        message = data['message'] ?? '';
    }
    print('$message');
    return NotificationItem(
      id: doc.id,
      title: title,
      message: message,
      timestamp: timestamp,
      jobId: data['jobId'],
      isRead: data['isRead'] ?? false,
      type: data['type'] ?? 'unknown',
      data: data,
    );
  }
}
