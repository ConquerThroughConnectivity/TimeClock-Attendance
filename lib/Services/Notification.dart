import 'dart:async';

import 'dart:ui';

// import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';

Timer?
timer;
final service =
    FlutterBackgroundService();
Future<
  void
>
initializeService() async {
  DartPluginRegistrant.ensureInitialized();
  WidgetsFlutterBinding.ensureInitialized();

  final service =
      FlutterBackgroundService();
  await service.configure(
    androidConfiguration: AndroidConfiguration(
      onStart:
          onStart,
      autoStart:
          true,
      isForegroundMode:
          true,
      notificationChannelId:
          'my_foreground',
      initialNotificationTitle:
          'AWESOME SERVICE',
      initialNotificationContent:
          'Initializing',
      foregroundServiceNotificationId:
          888,
      foregroundServiceTypes: [
        AndroidForegroundType.dataSync,
      ],
    ),
    iosConfiguration: IosConfiguration(
      autoStart:
          true,
      onForeground:
          onStart,
      onBackground:
          onIosBackground,
    ),
  );
}

@pragma(
  'vm:entry-point',
)
Future<
  bool
>
onIosBackground(
  ServiceInstance service,
) async {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();
  return true;
}

@pragma(
  'vm:entry-point',
)
void
onStart(
  ServiceInstance service,
) async {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();

  if (service
      is AndroidServiceInstance) {
    service
        .on(
          'setAsForeground',
        )
        .listen(
          (
            event,
          ) {
            service.setAsForegroundService();
          },
        );
    service
        .on(
          'setAsBackground',
        )
        .listen(
          (
            event,
          ) {
            service.setAsBackgroundService();
          },
        );
  }

  service
      .on(
        'stopService',
      )
      .listen(
        (
          event,
        ) {
          service.stopSelf();
        },
      );

  Duration _duration = Duration(
    hours:
        7,
    minutes:
        59,
    seconds:
        59,
  );
  // bring to foreground
  timer = Timer.periodic(
    const Duration(
      seconds:
          1,
    ),
    (
      timer,
    ) async {
      if (service
          is AndroidServiceInstance) {
        if (await service.isForegroundService()) {
          if (_duration.inSeconds ==
              0) {
            return;
          } else {
            _duration -= Duration(
              seconds:
                  1,
            );
            // shownotif(
            //   formatTime(
            //     timer.tick,
            //   ),
            // );
          }

          service.setForegroundNotificationInfo(
            title:
                "My App Service",
            content:
                "Updated at ${DateTime.now()}",
          );
        }
      }

      /// you can see this log in logcat
      // debugPrint('FLUTTER BACKGROUND SERVICE: ${DateTime.now()}');
    },
  );
}

// shownotif(
//   String time,
// ) {
//   AwesomeNotifications().createNotification(
//     content: NotificationContent(
//       locked:
//           true,
//       id:
//           0,
//       autoDismissible:
//           true,
//       displayOnForeground:
//           true,
//       displayOnBackground:
//           true,
//       // category: NotificationCategory.Reminder,
//       // notificationLayout: NotificationLayout.Inbox,
//       channelKey:
//           'basic_channel',
//       body:
//           "$time  Time-Elapse",
//       // actionType: ActionType.SilentBackgroundAction,
//       title:
//           "Time-In",
//     ),
//     actionButtons: [
//       // NotificationActionButton(
//       //   key: 'PAUSE',
//       //   label: 'Pause',

//       //   autoDismissible: false,
//       // ),
//       NotificationActionButton(
//         enabled:
//             true,
//         key:
//             'STOP',
//         label:
//             'Stop',
//         autoDismissible:
//             true,
//         icon:
//             'resource://drawable/ic_launcher.png', // Custom icon
//       ),
//     ],
//   );
// }

String
formatTime(
  int totalSeconds,
) {
  final duration = Duration(
    seconds:
        totalSeconds,
  );
  final hours = duration.inHours.toString().padLeft(
    2,
    '0',
  );
  final minutes = duration.inMinutes
      .remainder(
        60,
      )
      .toString()
      .padLeft(
        2,
        '0',
      );
  final seconds = duration.inSeconds
      .remainder(
        60,
      )
      .toString()
      .padLeft(
        2,
        '0',
      );
  return "$hours:$minutes:$seconds";
}

String
formatDuration(
  Duration duration,
) {
  String
  twoDigits(
    int n,
  ) => n.toString().padLeft(
    2,
    '0',
  );
  String hours = twoDigits(
    duration.inHours,
  );
  String minutes = twoDigits(
    duration.inMinutes.remainder(
      60,
    ),
  );
  String seconds = twoDigits(
    duration.inSeconds.remainder(
      60,
    ),
  );
  return "$hours:$minutes:$seconds";
}

// Future<
//   void
// >
// onNotificationActionReceived(
//   ReceivedAction action,
// ) async {
//   String buttonKey =
//       action.buttonKeyPressed;

//   if (buttonKey ==
//       'PAUSE') {
//     print(
//       'Pause button pressed',
//     );

//     // Do something like pause a timer
//   } else if (buttonKey ==
//       'STOP') {
//     print(
//       "WAWAWAWAW",
//     );
//     FlutterBackgroundService().invoke(
//       "stopService",
//     );
//     // AwesomeNotifications().cancelAll();
//   } else {
//     // Notification body tapped
//     print(
//       'Notification body tapped',
//     );
//     // Optional: Navigate to a screen or trigger logic
//   }
// }
