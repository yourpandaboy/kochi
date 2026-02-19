import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'fcm_service.dart';

part 'fcm_service_provider.g.dart';

@Riverpod(keepAlive: true)
FCMService fcmService(FcmServiceRef ref) {
  return FCMService();
}
