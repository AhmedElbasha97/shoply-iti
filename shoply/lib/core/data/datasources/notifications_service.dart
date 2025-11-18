// lib/core/services/notifications_service.dart
import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationsService {
  static final FlutterLocalNotificationsPlugin _local =
  FlutterLocalNotificationsPlugin();

  static Future<void> initialize(GlobalKey<NavigatorState> navigatorKey) async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);

    await _local.initialize(settings, onDidReceiveBackgroundNotificationResponse: (payload) async {
      if (payload != null) {
        // handle payload navigation (payload format decided by your server)
        // Example: navigatorKey.currentState?.pushNamed('/product', arguments: payload);
      }
    });

    // Request iOS permissions if necessary
    await FirebaseMessaging.instance.requestPermission();
// FirebaseMessaging.onMessage.listen((RemoteMessage message) {}
//     //used when the app is in fore ground "استلمت رساله والاب شغال"
    // Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final n = message.notification;
      if (n != null && n.title != null) {
        _showLocalNotification(n.title!, n.body ?? '', message.data);
      }
    });

    // When the user taps a notification and the app is opened from background"استلمت رساله الاب مقفول اليور طغض عليها"
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      final data = message.data;
      // Example: if server sends productId in data
      final productId = data['productId'];
      if (productId != null) {
        navigatorKey.currentState?.pushNamed('/product', arguments: int.tryParse(productId.toString()));
      }
    });
// FirebaseMessaging.onBackgroundMessage()
//     //"استلمت رساله  والاب مقفول"
    // Optionally handle initialMessage when app opened from terminated state
    final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      final data = initialMessage.data;
      final productId = data['productId'];
      if (productId != null) {
        navigatorKey.currentState?.pushNamed('/product', arguments: int.tryParse(productId.toString()));
      }
    }
  }

  static Future<void> _showLocalNotification(String title, String body, Map<String, dynamic> data) async {
    const androidDetails = AndroidNotificationDetails(
      'default_channel',
      'Default',
      channelDescription: 'General notifications',
      importance: Importance.max,
      priority: Priority.high,
    );
    const details = NotificationDetails(android: androidDetails);
    await _local.show(title.hashCode, title, body, details, payload: data['payload']?.toString() ?? '');
  }
}
