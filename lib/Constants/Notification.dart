// import 'dart:async';

// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// class CountdownNotificationManager {
//   static final FlutterLocalNotificationsPlugin _notifications =
//       FlutterLocalNotificationsPlugin();

//   Timer? _timer;
//   int _remainingTime = 10;
//   final int _notificationId = 101;

//   Future<void> startCountdown({int seconds = 10}) async {
//     _remainingTime = seconds;

//     const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
//       'countdown_channel',
//       'Countdown Notifications',
//       channelDescription: 'Displays a countdown timer in the notification',
//       importance: Importance.low,
//       priority: Priority.low,
//       ongoing: true,
//       onlyAlertOnce: true,
//       showWhen: false,
//     );

//     const NotificationDetails platformDetails = NotificationDetails(
//       android: androidDetails,
//     );

//     _timer = Timer.periodic(Duration(seconds: 1), (timer) async {
//       if (_remainingTime <= 0) {
//         timer.cancel();
//         await _notifications.cancel(_notificationId);
//         return;
//       }

//       await _notifications.show(
//         _notificationId,
//         'Countdown Running',
//         'Time left: $_remainingTime seconds',
//         platformDetails,
//       );

//       _remainingTime--;
//     });
//   }

//   void stopCountdown() {
//     _timer?.cancel();
//     _notifications.cancel(_notificationId);
//   }
// }