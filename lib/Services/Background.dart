// import 'dart:async';

// import 'package:attendance/Services/Notification.dart';
// import 'package:attendance/Services/Service.dart';
// import 'package:background_fetch/background_fetch.dart';

// @pragma('vm:entry-point')
// void backgroundFetchHeadlessTask(HeadlessTask task) async {
//   String taskId = task.taskId;
//   bool isTimeout = task.timeout;
//   if (isTimeout) {
//     // This task has exceeded its allowed running-time.
//     // You must stop what you're doing and immediately .finish(taskId)
//     print("[BackgroundFetch] Headless task timed-out: $taskId");
//     BackgroundFetch.finish(taskId);
//     return;
//   }
//   print('[BackgroundFetch] Headless event received.');
//   // Do your work here...
//   BackgroundFetch.finish(taskId);
// }

// Timer? timer;
// Future<void> initPlatformState() async {
//   int status = await BackgroundFetch.configure(
//     BackgroundFetchConfig(
//       minimumFetchInterval: 15,
//       stopOnTerminate: false,
//       enableHeadless: true,
//       requiresBatteryNotLow: false,
//       requiresCharging: false,
//       requiresStorageNotLow: false,
//       requiresDeviceIdle: false,
//       requiredNetworkType: NetworkType.NONE,
//     ),
//     (String taskId) async {
//       // <-- Event handler
//       // This is the fetch-event callback.
//       print("[BackgroundFetch] Event received $taskId");

//       // IMPORTANT:  You must signal completion of your task or the OS can punish your app
//       // for taking too long in the background.
//       BackgroundFetch.finish(taskId);
//     },
//     (String taskId) async {
//       // <-- Task timeout handler.
//       // This task has exceeded its allowed running-time.  You must stop what you're doing and immediately .finish(taskId)
//       print("[BackgroundFetch] TASK TIMEOUT taskId: $taskId");
//       BackgroundFetch.finish(taskId);
//     },
//   );

//   Duration _duration = Duration(hours: 7, minutes: 59, seconds: 59);
//   // bring to foreground
//   timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
//     if (_duration.inSeconds == 0) {
//       BackgroundFetch.stop().then((int status) {
//         print('[BackgroundFetch] stop success: $status');
//       });
//       return;
//     } else {
//       _duration -= Duration(seconds: 1);
//       showNotifTimer(formatTime(timer.tick));
//     }

//     /// you can see this log in logcat
//     // debugPrint('FLUTTER BACKGROUND SERVICE: ${DateTime.now()}');
//   });

//   // If the widget was removed from the tree while the asynchronous platform
//   // message was in flight, we want to discard the reply rather than calling
//   // setState to update our non-existent appearance.
// }

// String formatTime(int totalSeconds) {
//   final duration = Duration(seconds: totalSeconds);
//   final hours = duration.inHours.toString().padLeft(2, '0');
//   final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
//   final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
//   return "$hours:$minutes:$seconds";
// }
