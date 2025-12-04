// import 'dart:async';
// import 'dart:isolate';

// import 'package:flutter_foreground_task/flutter_foreground_task.dart';

// @pragma('vm:entry-point')
// void startCallback() {
// FlutterForegroundTask.setTaskHandler(FirstTaskHandler());
// }

// class FirstTaskHandler extends TaskHandler {
//   SendPort? _sendPort;


//   // Called when the notification button on the Android platform is pressed.
//   @override
//   void onNotificationButtonPressed(String id) {
//     _sendPort?.send("killTask");  
// }
  
//   // Called when the notification itself on the Android platform is pressed.
//   //
//   // "android.permission.SYSTEM_ALERT_WINDOW" permission must be granted for
//   // this function to be called.
//   @override
//   void onNotificationPressed() {
   
//     _sendPort?.send('onNotificationPressed');
//     FlutterForegroundTask.stopService();
//   }
  
//   @override
//   Future<void> onDestroy(DateTime timestamp, bool isTimeout) {

//     throw UnimplementedError();
//   }
  
//   @override
//   void onRepeatEvent(DateTime timestamp) {
//     // TODO: implement onRepeatEvent
//   }
  
//   @override
//   Future<void> onStart(DateTime timestamp, TaskStarter starter) {
//     // TODO: implement onStart
//     throw UnimplementedError();
//   }
// }


// class SomeTask{
// Timer? _timer;
// void performTask(){

//   // Do some task
   
//   }
// void killTask(){
//       _timer?.cancel();
//   }
// }