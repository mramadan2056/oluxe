import 'dart:async';
import 'dart:developer';
import 'dart:io';

/*import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';*/
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../caching_key.dart';
import '../storage/shared_preferences.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
// If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.
  await Firebase.initializeApp();
  print("Handling a background message: ${message.data}");
}

@pragma('vm:entry-point')
Future? onSelectNotificationBackground(
    NotificationResponse? notificationResponse) async {
  print("onSelectNotification: ${notificationResponse?.payload.toString()}");

//  handlePathByRouteBackground(notificationResponse?.payload.toString());
}

@pragma('vm:entry-point')
Map<String, dynamic> jsonStringToMap(String data) {
  List<String> str = data
      .replaceAll("{", "")
      .replaceAll("}", "")
      .replaceAll("\"", "")
      .replaceAll("'", "")
      .split(",");
  Map<String, dynamic> result = {};
  for (int i = 0; i < str.length; i++) {
    List<String> s = str[i].split(":");
    result.putIfAbsent(s[0].trim(), () => s[1].trim());
  }
  return result;
}

/*@pragma('vm:entry-point')
Future<void> handlePathByRouteBackground(String? payload) async {
  print("handlePathByRoute Background: ${payload}");
  NotificationData notificationData =
      NotificationData.fromJson(jsonStringToMap(payload.toString()));
  final UserController userController = Get.find();
  switch (notificationData.type) {
    // case "general":
    //   if(userController.isLogged.value)
    //     navigatorKey.currentState?.push(MaterialPageRoute(builder: (context) => HomePage()));
    //   else
    //     navigatorKey.currentState?.push(MaterialPageRoute(builder: (context) => LoginPage()));
    //   break;
    case "new_comment":
      print("notification: clicked $notificationData");

      if (userController.isLogged.value) {
        navigatorKey.currentState?.push(MaterialPageRoute(
            builder: (context) => QuestionsAndAnswersPage(
                  courseId: notificationData.courseId.toString(),
                  lessonId: notificationData.lessonId.toString(),
                )));
      }
      break;
  }
}*/

final GlobalKey<NavigatorState> navigatorKey =
    new GlobalKey<NavigatorState>(); // To be used as navigator

class FirebaseNotifications {
  //final UserController userController = Get.find();

  FirebaseMessaging? _firebaseMessaging;

  FlutterLocalNotificationsPlugin? _notificationsPlugin;

  String channelName = "CHANNEL_SAMA";

  Future<void> setUpFirebase() async {
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    _firebaseMessaging = FirebaseMessaging.instance;
    _firebaseMessaging?.setAutoInitEnabled(true);
    FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
        alert: true, badge: true, sound: true);
    //checkLastMessage();
    firebaseCloudMessaging_Listeners();

    _notificationsPlugin = FlutterLocalNotificationsPlugin();

    _notificationsPlugin
        ?.resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
    var android = AndroidInitializationSettings('@mipmap/ic_launcher');
    var ios = DarwinInitializationSettings(
        requestSoundPermission: true,
        defaultPresentBadge: true,
        defaultPresentAlert: true,
        defaultPresentSound: true);
    var initSetting = InitializationSettings(android: android, iOS: ios);
    _notificationsPlugin?.initialize(initSetting,
        onDidReceiveNotificationResponse: onSelectNotificationForeground,
        onDidReceiveBackgroundNotificationResponse:
            onSelectNotificationBackground);

    _notificationsPlugin
        ?.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  Future? onSelectNotificationForeground(
      NotificationResponse? notificationResponse) async {
    try {
      print("onSelectNotificationForeground: ${notificationResponse?.payload}");

      /*   handlePathByRouteForeground(
          notificationResponse?.payload.toString() ?? "");*/
    } catch (e) {
      print(e.toString());
    }
  }

/*  Future<void> handlePathByRouteForeground(String payload) async {
    NotificationData notificationData =
        NotificationData.fromJson(jsonStringToMap(payload.toString() ?? ""));
    print("handlePathByRoute: ${notificationData.toString()}");
    final UserController userController = Get.find();
    switch (notificationData.type) {
      // case "general":
      //   if(userController.isLogged.value)
      //     navigatorKey.currentState?.push(MaterialPageRoute(builder: (context) => HomePage()));
      //   else
      //     navigatorKey.currentState?.push(MaterialPageRoute(builder: (context) => LoginPage()));
      //   break;
      case "new_comment":
        print("notification: clicked $notificationData");
        if (userController.isLogged.value) {
          navigatorKey.currentState?.push(MaterialPageRoute(
              builder: (context) => QuestionsAndAnswersPage(
                    courseId: notificationData.courseId.toString(),
                    lessonId: notificationData.lessonId.toString(),
                  )));
          // Get.toNamed(Routes.QUESTIONS_AND_ASNWERS,
          //   arguments: {
          //     "course_id": int.tryParse(notificationData.courseId),
          //     "lesson_id": int.tryParse(notificationData.lessonId),
          //   },);
        }
        break;
    }
  }*/

/*  Future<void> checkLastMessage() async {
    RemoteMessage? initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();

    print("initialMessage: ${initialMessage?.data.toString()}");
    if (initialMessage?.data != null) {
      Future.delayed(Duration(seconds: 3)).then(
        (value) {
          handlePathByRouteForeground(initialMessage?.data.toString() ?? "");
        },
      );
    }
  }*/

  Future<void> firebaseCloudMessaging_Listeners() async {
    if (Platform.isIOS) iOS_Permission();

    _firebaseMessaging?.getToken().then((token) {
      log("TOOOKEN: $token");
      log("$token");

      //userController.sendFcmToken(token ?? "");
      SharedPreferencesHelper().saveString(CachingKey.FCM_TOKEN, token ?? "");
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage data) {
      print('on message ' + data.data.toString());
      print('on message ' + data.notification.toString());
      if (Platform.isAndroid) {
        showNotification(
            data.data["title"] ?? "", data.data["body"] ?? "", data.data);
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage data) {
      print('on Opened ' + data.data.toString());

      //  handlePathByRouteForeground(data.data.toString());
    });

//     _firebaseMessaging.configure(
//       onMessage: (Map<String, dynamic> message) async {
//
//         // _onMessageStreamController.add(message);
//         // FlutterRingtonePlayer.playNotification(
//         //   volume: 50,
//         //   asAlarm: true,
//         // );
//       },
//       onResume: (Map<String, dynamic> message) async {
//         print('on resume $message');
// //        navigatorKey.currentState.pushNamed("screen");
// //        _onMessageStreamController.add(message);
// //        FlutterRingtonePlayer.playNotification(
// //          volume: 50,
// //          asAlarm: true,
// //        );
//       },
//       onLaunch: (Map<String, dynamic> message) async {
//         print('on launch $message');
// //        _onMessageStreamController.add(message);
// //        FlutterRingtonePlayer.playNotification(
// //          volume: 50,
// //          asAlarm: true,
// //        );
//         handlePath(message);
//       },
//     );
  }

  showNotification(
      String title, String body, Map<String, dynamic> payload) async {
    print("showNotification : $payload");

    var androidt = AndroidNotificationDetails('12', channelName,
        priority: Priority.max,
        channelShowBadge: true,
        playSound: true,
        ticker: 'ticker',
        icon: "@mipmap/ic_launcher",
        enableVibration: true,
        enableLights: true,
        importance: Importance.max);
    var iost = DarwinNotificationDetails();
    var platform = NotificationDetails(android: androidt, iOS: iost);
    await _notificationsPlugin?.show(0, title, body, platform,
        payload: payload.toString());
  }

  payloadToJson(String payload) {
    return payload
        .replaceAll("{", "{\"")
        .replaceAll("}", "\"}")
        .replaceAll(":", "\":\"")
        .replaceAll(",", "\",\"");
  }

  Map<String, dynamic> jsonStringToMap(String data) {
    List<String> str = data
        .replaceAll("{", "")
        .replaceAll("}", "")
        .replaceAll("\"", "")
        .replaceAll("'", "")
        .split(",");
    Map<String, dynamic> result = {};
    for (int i = 0; i < str.length; i++) {
      List<String> s = str[i].split(":");
      result.putIfAbsent(s[0].trim(), () => s[1].trim());
    }
    return result;
  }

  void iOS_Permission() {
    _firebaseMessaging?.requestPermission(
        alert: true, announcement: true, badge: true, sound: true);
    // _firebaseMessaging.requestNotificationPermissions(
    //     IosNotificationSettings(sound: true, badge: true, alert: true));
    // _firebaseMessaging.onIosSettingsRegistered
    //     .listen((IosNotificationSettings settings) {
    //   print("Settings registered: $settings");
    // });
  }
}
