// import 'package:easy_localization/easy_localization.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
//
// class NotificationsManager {
//
//   FirebaseMessaging _firebaseMessaging=FirebaseMessaging.instance;
//   FlutterLocalNotificationsPlugin notificationsPlugin =FlutterLocalNotificationsPlugin();
//   static NotificationsManager? _notificationsManager;
//   NotificationsManager._();
//   static NotificationsManager get getInstance{
//     if(_notificationsManager==null)
//       _notificationsManager=NotificationsManager._();
//     return _notificationsManager!;
//   }
//
//   //دالة لتفعيل الصلاحيات الاشعارات للاندرويد 13 ومافوق و الايفون
//   getPermission()async{
//     await _firebaseMessaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//   }
//
//    Future<String?>getFcmToken()async{
//     String? fcmToken=await _firebaseMessaging.getToken();
//     print(fcmToken);
//     return fcmToken;
//    }
//    setupFirebaseMessaging(){
//     getPermission();
//     getFcmToken();
//     localNotificationSettings();
//    }
//
//   listenForNotification(){
//   FirebaseMessaging.onMessage.listen((x){
//     showLocalNotification(x);
//   });
//   }
//   localNotificationSettings(){
//     AndroidInitializationSettings androidSettings=AndroidInitializationSettings('@mipmap/ic_launcher');
//     DarwinInitializationSettings iosSettings=DarwinInitializationSettings(
//       requestAlertPermission: true,
//       requestBadgePermission: true,
//       requestSoundPermission: true,
//     );
//     InitializationSettings initializationSettings=InitializationSettings(
//       android: androidSettings,
//       iOS: iosSettings
//     );
//     notificationsPlugin.initialize(initializationSettings);
//   }
//
//   showLocalNotification(RemoteMessage message)async{
//     AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
//       'channel_Id', 'channel_Name',
//       channelDescription: 'وصف القناه',
//       importance: Importance.max,
//       priority: Priority.high,
//       enableVibration: true,
//       ongoing: true,
//
//     );
//     NotificationDetails platformDetails =NotificationDetails(
//       android: androidDetails);
//     await notificationsPlugin.show(
//       0,
//       message.notification?.title,
//       'this is a test',
//       platformDetails,
//       payload: 'Custom_Sayload',
//
//     );
//
//   }
//
// }