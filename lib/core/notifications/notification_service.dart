import 'dart:developer';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/core/network/network_dio.dart';
import 'notification_helper.dart';

class NotificationService {
  static Future<void> initialize() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    // Request permissions
    NotificationSettings settings = await messaging.requestPermission();
    log('User granted permission: ${settings.authorizationStatus}');

    // Background message handler
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // Foreground message listener
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      log('Message received in foreground: ${message.notification?.title}');
      NotificationHelper.showNotification(
        message.hashCode,
        message.notification?.title,
        message.notification?.body,
        message.data['route'], // Optional payload for redirection
      );
    });

    // Notification click redirection
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      log('Notification clicked: ${message.data}');
      // Handle redirection
      NotificationHelper.handleNotificationClick(message.data['route'] ?? '');
    });
  }

  static Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    log('Handling background message: ${message.notification?.title}');
  }

  final DioClient dioClient = DioClient(ApiEndpoints.baseUrl);

  Future<void> setFCMToken() async {
    try{
      await dioClient.post(ApiEndpoints.fcmToken, data: {
      "fcm_token": await FirebaseMessaging.instance.getToken(),
    });
    }catch(e){
      log('error occured while saving fcm token ${e.toString()}');
    }
  }
}
