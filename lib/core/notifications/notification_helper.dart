import 'dart:developer';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class NotificationHelper {
  static final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  static const String _notificationCountKey = 'unseen_notifications';

  // Initialize notifications for Android and iOS
  static Future<void> initialize() async {
    const AndroidInitializationSettings androidInitSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iosInitSettings = DarwinInitializationSettings(
      requestSoundPermission: false,
      requestBadgePermission: false,
      requestAlertPermission: true,
    );

    final InitializationSettings initSettings = InitializationSettings(
      android: androidInitSettings,
      iOS: iosInitSettings,
    );

    await _flutterLocalNotificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        if (response.payload != null) {
          log('Notification clicked with payload: ${response.payload}');
          handleNotificationClick(response.payload!);
        }
      },
    );
  }

  static Future<void> showNotification(
    int id, 
    String? title, 
    String? body, 
    String? payload
  ) async {
    // Android Notification Details
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'high_importance_channel',
      'High Importance Notifications',
      importance: Importance.high,
      priority: Priority.high,
    );

    // iOS Notification Details
    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    final NotificationDetails platformDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _flutterLocalNotificationsPlugin.show(
      id,
      title,
      body,
      platformDetails,
      payload: payload,
    );

    // Increment unseen notification count
    await _incrementNotificationCount();
  }

  static Future<void> _incrementNotificationCount() async {
    String? countString = await _secureStorage.read(key: _notificationCountKey);
    int count = (countString != null) ? int.parse(countString) : 0;
    count++;
    await _secureStorage.write(key: _notificationCountKey, value: count.toString());
    log('Unseen notifications count updated: $count');
  }

  static Future<int> getUnseenNotificationCount() async {
    String? countString = await _secureStorage.read(key: _notificationCountKey);
    return (countString != null) ? int.parse(countString) : 0;
  }

  static Future<void> resetNotificationCount() async {
    await _secureStorage.write(key: _notificationCountKey, value: '0');
    log('Unseen notifications count reset to 0');
  }

  static void handleNotificationClick(String payload) async {
    log('Redirecting to route: $payload');

    // Reset unseen notification count when the user interacts with a notification
    await resetNotificationCount();
    
    // Example: Navigator.pushNamed(context, payload); (if needed)
  }
}
