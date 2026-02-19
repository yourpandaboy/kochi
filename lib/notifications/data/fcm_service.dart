import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class FCMService {
  final _messaging = FirebaseMessaging.instance;
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  Future<void> initialize() async {
    try {
      // Request permission for notifications
      final settings = await _messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
        provisional: true,
      );

      debugPrint('FCM Authorization status: ${settings.authorizationStatus}');

      // Configure foreground message handling regardless of permission status
      await FirebaseMessaging.instance
          .setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional) {
        // For iOS, try to get APNS token but don't block if it's null
        if (Platform.isIOS) {
          try {
            final apnsToken = await _messaging.getAPNSToken();
            debugPrint('APNS Token: $apnsToken');
          } catch (e) {
            // Just log the error but continue with FCM initialization
            debugPrint('Error getting APNS token: $e');
          }
        }

        // Try to get FCM token directly
        try {
          String? token = await _messaging.getToken();
          debugPrint('FCM Token: $token');

          if (token != null) {
            await _saveTokenToDatabase(token);
          } else {
            debugPrint('FCM Token is null, will rely on onTokenRefresh');
          }

          // Listen for token refreshes
          _messaging.onTokenRefresh.listen((String token) {
            debugPrint('FCM Token refreshed: $token');
            _saveTokenToDatabase(token);
          });
        } catch (e) {
          debugPrint('Error getting FCM token: $e');
        }
      }
    } catch (e) {
      debugPrint('Error initializing FCM service: $e');
    }
  }

  Future<void> _saveTokenToDatabase(String token) async {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('users').doc(user.uid).update({
          'fcmToken': token,
          'lastTokenUpdate': FieldValue.serverTimestamp(),
          'platform': Platform.isIOS ? 'iOS' : 'Android',
        });
        debugPrint('FCM token saved to database');
      } else {
        debugPrint('Cannot save FCM token: User is not logged in');
      }
    } catch (e) {
      debugPrint('Error saving FCM token to database: $e');
    }
  }

  // Call this when user logs out
  Future<void> deleteToken() async {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('users').doc(user.uid).update({
          'fcmToken': FieldValue.delete(),
        });
      }
      await _messaging.deleteToken();
      debugPrint('FCM token deleted');
    } catch (e) {
      debugPrint('Error deleting FCM token: $e');
    }
  }
}
