import 'dart:ui';

import 'package:attendance/Services/Service.dart';
import 'package:attendance/Utilities/SharedPref.dart';
import 'package:attendance/Views/Auth/View/Auth.dart';
import 'package:attendance/Views/Introduction.dart';
import 'package:attendance/Views/pages.dart';
import 'package:attendance/firebase_options.dart';
import 'package:attendance/test.dart';

// import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:firebase_core/firebase_core.dart';
// import 'package:background_fetch/background_fetch.dart';
// import 'package:background_fetch/background_fetch.dart';

import 'package:flutter/material.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:flutter_native_timezone/flutter_native_timezone.dart';
// import 'package:timezone/timezone.dart' as tz;
// import 'package:timezone/data/latest.dart' as tz;

void main() async {
  DartPluginRegistrant.ensureInitialized();
  WidgetsFlutterBinding.ensureInitialized();
  FlutterForegroundTask.initCommunicationPort();
  await SharedPrefService.init();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
  WidgetsBinding.instance.addPostFrameCallback((_) {
    // Request permissions and initialize the service.
    requestPermissions();
    initService();
  });

  // BackgroundFetch.registerHeadlessTask(backgroundFetchHeadlessTask);
  // AwesomeNotifications().initialize(
  //   // set the icon to null if you want to use the default app icon
  //   'resource://drawable/ic_launcher',
  //   [
  //     NotificationChannel(
  //       channelGroupKey: 'basic_channel_group',
  //       channelKey: 'basic_channel',
  //       channelName: 'Basic notifications',
  //       channelDescription: 'Notification channel for basic tests',
  //       defaultColor: Color(0xFF9D50DD),
  //       playSound: false,
  //       ledColor: Colors.white,
  //       importance: NotificationImportance.High,
  //     ),
  //   ],
  //   // Channel groups are only visual and are not required
  //   channelGroups: [
  //     NotificationChannelGroup(
  //       channelGroupKey: 'basic_channel_group',
  //       channelGroupName: 'Basic group',
  //     ),
  //   ],
  // );
  // AwesomeNotifications().isNotificationAllowed().then((isAllowed) {
  //   if (!isAllowed) {
  //     AwesomeNotifications().requestPermissionToSendNotifications();
  //   } else {
  //     AwesomeNotifications().requestPermissionToSendNotifications();
  //   }
  // });

  // await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightBlue),
      ),
      // home: TestView(),
      home: Builder(
        builder: (context) {
          var isLogin = SharedPrefService.getBool("isLogin");
          if (isLogin == null) {
            return Introduction();
          } else if (isLogin == true) {
            return Pages();
          } else {
            return Auth();
          }
        },
      ),
    );
  }
}
