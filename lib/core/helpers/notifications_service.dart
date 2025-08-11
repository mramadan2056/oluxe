/*import 'dart:developer';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    // Step 1: Initialize Firebase
    await Firebase.initializeApp();

    // Step 2: iOS permission
    if (Platform.isIOS) {
      final settings = await _messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      print('iOS permission: ${settings.authorizationStatus}');

      final apnsToken = await _messaging.getAPNSToken();
      if (apnsToken == null) {
        print('⚠️ APNS token not yet available.');
        return;
      }
    }

    // Step 3: Initialize local notifications
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        print('🟢 Local notification clicked');
      },
    );

    // Step 4: Register notification channel for Android (Optional but recommended)
    await _localNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(
          const AndroidNotificationChannel(
            'default_channel', // same as used below
            'Default',
            importance: Importance.high,
          ),
        );

    // Step 5: Listen for token refresh
    _messaging.onTokenRefresh.listen((newToken) {
      print('🔄 Token refreshed: $newToken');
    });

    // Step 6: Get FCM token
    await safeGetToken();

    // Step 7: Setup message listeners
    FirebaseMessaging.onMessage.listen(_onForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_onNotificationClick);
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  Future<String?> safeGetToken() async {
    try {
      final token = await _messaging.getToken();
      if (token != null) {
        log('✅ FCM Token: $token');
        return token;
      } else {
        log('⚠️ FCM Token is not yet available.');
      }
    } catch (e) {
      log('❌ Error getting FCM Token: $e');
    }
    return null;
  }

  void _onForegroundMessage(RemoteMessage message) async {
    print('📲 Foreground Notification: ${message.notification?.title}');
    print('📝 Data: ${message.data}');

    RemoteNotification? notification = message.notification;

    if (notification != null) {
      const androidDetails = AndroidNotificationDetails(
        'default_channel',
        'Default',
        importance: Importance.max,
        priority: Priority.high,
      );
      const iosDetails = DarwinNotificationDetails();
      const notificationDetails = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      await _localNotificationsPlugin.show(
        notification.hashCode,
        notification.title,
        notification.body,
        notificationDetails,
        payload: 'default_payload', // optional
      );
    }
  }

  void _onNotificationClick(RemoteMessage message) {
    print('👉 FCM Notification clicked');
  }

  static Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    await Firebase.initializeApp();
    print('🌙 Background Notification: ${message.messageId}');
  }
}*/
