import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  Stream<RemoteMessage> get foregroundMessages => FirebaseMessaging.onMessage;

  Future<void> initialize() async {
    await _messaging.requestPermission();
  }

  Future<void> subscribeToAreaTopics({required String barangay, required String municipality}) async {
    await _messaging.subscribeToTopic('barangay_${barangay.toLowerCase().replaceAll(' ', '_')}');
    await _messaging.subscribeToTopic('municipality_${municipality.toLowerCase().replaceAll(' ', '_')}');
  }
}
