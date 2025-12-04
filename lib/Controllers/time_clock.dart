import 'dart:async';
import 'dart:convert';

import 'package:attendance/Api/rest_client.dart';
// import 'package:attendance/Models/chat.dart';
import 'package:attendance/Models/login.dart';
import 'package:attendance/Models/timeclock.dart';
import 'package:attendance/Models/users.dart';
import 'package:attendance/Utilities/SharedPref.dart';
import 'package:attendance/Views/Auth/View/Auth.dart';
import 'package:attendance/Views/pages.dart';
import 'package:attendance/widgets/popup.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/material.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:emailjs/emailjs.dart' as emailjs;
part 'time_clock.g.dart';

// Configure Dio with sane timeouts and permissive certs in debug to avoid
// HandshakeException during local testing
Dio _createDio() {
  final dio = Dio();
  dio.options
    ..connectTimeout = const Duration(minutes: 5)
    ..receiveTimeout = const Duration(minutes: 5)
    ..sendTimeout = const Duration(minutes: 5);
  if (kDebugMode) {
    try {
      final adapter = dio.httpClientAdapter as IOHttpClientAdapter;
      adapter.onHttpClientCreate = (client) {
        client.badCertificateCallback = (cert, host, port) => true;
        return null;
      };
    } catch (_) {}
  }
  return dio;
}

@riverpod
class GetClock extends _$GetClock {
  Future<List<UserClockInOut>> build(String id) async {
    final dio = _createDio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = SharedPrefService.getString("access_token");
          if (token != null && token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }
          return handler.next(options);
        },
        onError: (e, handler) async {
          // optional: handle 401 -> refresh token flow
          if (e.response?.statusCode == 401) {
            // try refresh here
          }
          return handler.next(e);
        },
      ),
    );
    final userService = RestClient(dio);
    Timer.periodic(const Duration(seconds: 1), (_) async {
      try {
        final data = await userService.getuserclockinout(id);
        state = AsyncData(data);
      } catch (e) {
        // Keep previous state on periodic failures
        // Optionally, you can log or set error state temporarily
      }
    });
    try {
      return await userService.getuserclockinout(id);
    } catch (e) {
      return <UserClockInOut>[];
    }
  }
}

@riverpod
class Clockin extends _$Clockin {
  Future<UserClockInOut> build(
    String userID,
    String time_in,
    String time_in_location,
    String time_in_description,
    String date,
  ) async {
    final dio = _createDio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = SharedPrefService.getString("access_token");
          if (token != null && token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }
          return handler.next(options);
        },
        onError: (e, handler) async {
          // optional: handle 401 -> refresh token flow
          if (e.response?.statusCode == 401) {
            // try refresh here
          }
          return handler.next(e);
        },
      ),
    );
    final body = {
      'userID': userID,
      'time_in': time_in,
      'time_in_description': time_in_description,
      'time_in_location': time_in_location,
      'date': date,
    };

    final response = await dio.post(
      'https://timeclock-attendance.onrender.com/clockIn',
      data: body,
    );
    final data = response.data;
    sendEmail(to_email: data['email'], time_in_id: data['id'], name: data['name'], id: data['id'], time_in: time_in, time_out: "", date: date, location: time_in_location);
    SharedPrefService.setString("time_in_id", data['id']);
    return response.data;
  }
}

@riverpod
class Register extends _$Register {
  Future<Response> build(
    String username,
    String email,
    String password,
    String date_joined,
    String fullname,
    String job_title,
    String bio,
    BuildContext context,
  ) async {
    final dio = _createDio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = SharedPrefService.getString("access_token");
          if (token != null && token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }
          return handler.next(options);
        },
        onError: (e, handler) async {
          // optional: handle 401 -> refresh token flow
          if (e.response?.statusCode == 401) {
            // try refresh here
          }
          return handler.next(e);
        },
      ),
    );

    final body = {
      'username': username,
      'email': email,
      'password': password,
      'job_title': job_title,
      'bio': bio,
      'name': fullname,
    };

    final response = await dio.post(
      'https://timeclock-attendance.onrender.com/register',
      data: body,
    );
    final data = response.data;
    if (response.statusCode == 201) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Registration successful!'),
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } else {
      showInvalidCredentialsPopup(context, "Error on Saving Data");
    }
    return data;
  }
}

@riverpod
class SendChatMessage extends _$SendChatMessage {
  Future<ConversationUsersData> build(
    String fromuserid,
    String touserid,
    String usermessage,
    String date_send,
  ) async {
    final dio = _createDio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = SharedPrefService.getString("access_token");
          if (token != null && token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }
          return handler.next(options);
        },
        onError: (e, handler) async {
          // optional: handle 401 -> refresh token flow
          if (e.response?.statusCode == 401) {
            // try refresh here
          }
          return handler.next(e);
        },
      ),
    );
    final userService = RestClient(dio);
    final req = SendMessage(
      fromuserid: fromuserid,
      touserid: touserid,
      usermessage: usermessage,
      date_send: date_send,
    );
    return userService.chat(req);
  }
}

@riverpod
class ClockOut extends _$ClockOut {
  Future<List<UserClockInOut>> build(
    String time_out,
    String time_out_location,
    String time_out_description,
    String date,
  ) async {
    final dio = _createDio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = SharedPrefService.getString("access_token");
          if (token != null && token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }
          return handler.next(options);
        },
        onError: (e, handler) async {
          // optional: handle 401 -> refresh token flow
          if (e.response?.statusCode == 401) {
            // try refresh here
          }
          return handler.next(e);
        },
      ),
    );
    final userService = RestClient(dio);
    final req = TimeOut(
      time_out: time_out,
      time_out_description: time_out_description,
      time_out_location: time_out_location,
      date: date,
    );
    String? time_in = SharedPrefService.getString("time_in_id");
        // sendCustomEmail(data['name'], data['email'], "", time_out, data['id'], date, time_in_location);
    return userService.clockOut(time_in!, req);
  }
}

@riverpod
class UpdateUserProfile extends _$UpdateUserProfile {
  Future<Response> build(
    String full_name,
    String job_title,
    String bio,
    String email,
    BuildContext context,
    String id,
  ) async {
    final dio = _createDio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = SharedPrefService.getString("access_token");
          if (token != null && token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }
          return handler.next(options);
        },
        onError: (e, handler) async {
          // optional: handle 401 -> refresh token flow
          if (e.response?.statusCode == 401) {
            // try refresh here
          }
          return handler.next(e);
        },
      ),
    );
    final body = {
      'name': full_name,
      'job_title': job_title,
      'bio': bio,
      'email': email,
    };

    try {
      final response = await dio.post(
        'https://timeclock-attendance.onrender.com/updateUser/${id}',
        data: body,
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profile updated successfully!'),
            duration: Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to update profile'),
            duration: Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.red,
          ),
        );
      }
      return response.data;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      rethrow;
    }
  }
}

@riverpod
class UserLogin extends _$UserLogin {
  Future<Login> build(
    String email,
    String password,
    BuildContext context,
  ) async {
    final dio = _createDio();
    final userService = RestClient(dio);
    final req = LoginRequest(email: email, password: password);
    final data = await userService.login(req);
    final prefs = await SharedPreferences.getInstance();
    if (data.tokens.access.isNotEmpty) {
      prefs.setString("id", data.user.id);
      prefs.setString("access_token", data.tokens.access);
      prefs.setString("email", data.user.email);
      Navigator.push(
        // ignore: use_build_context_synchronousl
        context,
        MaterialPageRoute(builder: (context) => Pages()),
      );
      prefs.setBool("isLogin", true);
    } else if (data.tokens.access.isEmpty) {
      showInvalidCredentialsPopup(context, "Invalid Credentials");
      prefs.setBool("isLogin", false);
    }
    return userService.login(req);
  }
}

@riverpod
class GetAppRipple extends _$GetAppRipple {
  Future<bool> build() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.setBool("ripple", true);
  }

  void changedRipple() async {
    final prefs = await SharedPreferences.getInstance();
    bool? ripple = SharedPrefService.getBool("ripple");
    if (ripple == true) {
      state = prefs.setBool("ripple", false) as AsyncValue<bool>;
    } else {
      state = prefs.setBool("ripple", true) as AsyncValue<bool>;
    }
  }
}

@riverpod
class GetProfileView extends _$GetProfileView {
  Future<ProfileOverView> build(String id) async {
    final dio = _createDio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = SharedPrefService.getString("access_token");
          if (token != null && token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }
          return handler.next(options);
        },
        onError: (e, handler) async {
          // optional: handle 401 -> refresh token flow
          if (e.response?.statusCode == 401) {
            // try refresh here
          }
          return handler.next(e);
        },
      ),
    );
    final userService = RestClient(dio);
    Timer.periodic(const Duration(seconds: 1), (_) async {
      try {
        final data = await userService.profileOverview(id);
        state = AsyncData(data);
      } catch (e) {
        // Keep previous state; avoid crashing on transient server errors
      }
    });
    try {
      return await userService.profileOverview(id);
    } catch (e) {
      return ProfileOverView(userData: const [], timeclockData: const []);
    }
  }
}

@riverpod
class GetClockinByDate extends _$GetClockinByDate {
  Future<UserClockInOut> build(String date, String id) async {
    final dio = _createDio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = SharedPrefService.getString("access_token");
          if (token != null && token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }
          return handler.next(options);
        },
        onError: (e, handler) async {
          // optional: handle 401 -> refresh token flow
          if (e.response?.statusCode == 404) {
            // try refresh here
          }
          return handler.next(e);
        },
      ),
    );

    final userService = RestClient(dio);
    Timer.periodic(const Duration(seconds: 1), (_) async {
      try {
        final data = await userService.getclockinbydate(id, date);
        state = AsyncData(data);
      } catch (e) {
        // ignore periodic failures
      }
    });
    try {
      return await userService.getclockinbydate(id, date);
    } catch (e) {
      return UserClockInOut(data: const []);
    }
  }
}

@riverpod
class TimerTicker extends _$TimerTicker {
  Timer? timer;
  Timer build() {
    return timer!;
  }

  String formatTime(int totalSeconds) {
    final duration = Duration(seconds: totalSeconds);
    final hours = duration.inHours.toString().padLeft(2, '0');
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$hours:$minutes:$seconds";
  }

  void clockIn() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      FlutterForegroundTask.updateService(
        notificationTitle: 'Clock In',
        notificationText: 'Time Elapse: ${formatTime(timer.tick)}',
      );
    });
    FlutterForegroundTask.sendDataToMain(formatTime(timer!.tick));
  }
}

@riverpod
class ChangedRipple extends _$ChangedRipple {
  bool? val = SharedPrefService.getBool("ripple") ?? true;
  bool build() {
    return val!;
  }

  void changedRipple() async {
    if (state == true) {
      await SharedPrefService.setBool("ripple", false);
      state = false;
    } else {
      await SharedPrefService.setBool("ripple", true);
      state = true;
    }
  }
}

@riverpod
class ChangedDate extends _$ChangedDate {
  DateTime selectedDate = DateTime.now();
  String build() {
    return "";
  }

  void changedDate(DateTime date) {
    selectedDate = date;
    final formatted = DateFormat('yyyy-MM-dd').format(selectedDate);
    state = formatted.toString();
  }
}

final clockInProvider = StateNotifierProvider<ClockInController, String>(
  (ref) => ClockInController(),
);

class ClockInController extends StateNotifier<String> {
  ClockInController() : super("00:00:00");

  Timer? _timer;
  int _elapsedSeconds = 0;

  /// Initialize Foreground Service
  void initService() {
    FlutterForegroundTask.init(
      androidNotificationOptions: AndroidNotificationOptions(
        channelId: 'foreground_service',
        channelName: 'Foreground Service Notification',
        channelDescription:
            'This notification appears when the foreground service is running.',
        onlyAlertOnce: true,
      ),
      iosNotificationOptions: const IOSNotificationOptions(
        showNotification: false,
        playSound: false,
      ),
      foregroundTaskOptions: ForegroundTaskOptions(
        eventAction: ForegroundTaskEventAction.repeat(5000),
        autoRunOnBoot: true,
        autoRunOnMyPackageReplaced: true,
        allowWakeLock: true,
        allowWifiLock: true,
      ),
    );
  }

  /// Start Foreground Service + Timer
  Future<void> startClockIn() async {
    // Start or restart the foreground service
    if (await FlutterForegroundTask.isRunningService) {
      await FlutterForegroundTask.restartService();
    } else {
      await FlutterForegroundTask.startService(
        serviceId: 256,
        notificationTitle: 'Clock In Running',
        notificationText: 'Elapsed: 00:00:00',
        callback: _startCallback,
      );
    }

    _startTimer();
  }

  /// Stop Foreground Service + Timer
  Future<void> stopClockIn() async {
    _timer?.cancel();
    _elapsedSeconds = 0;
    state = "00:00:00";
    await FlutterForegroundTask.stopService();
  }

  /// Start the timer and update state every second
  void _startTimer() {
    _timer?.cancel();
    _elapsedSeconds = 0;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _elapsedSeconds++;
      state = _formatTime(_elapsedSeconds);
      // Update the foreground notification text
      FlutterForegroundTask.updateService(
        notificationTitle: 'Clock In',
        notificationText: 'Elapsed: ${_formatTime(_elapsedSeconds)}',
      );
    });
  }

  /// Format seconds into HH:mm:ss
  String _formatTime(int totalSeconds) {
    final duration = Duration(seconds: totalSeconds);
    final hours = duration.inHours.toString().padLeft(2, '0');
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$hours:$minutes:$seconds";
  }
}

/// Foreground service entry point
@pragma('vm:entry-point')
void _startCallback() {
  FlutterForegroundTask.setTaskHandler(_ClockInTaskHandler());
}

class _ClockInTaskHandler extends TaskHandler {
  @override
  Future<void> onStart(DateTime timestamp, TaskStarter starter) async {
    print("Foreground Task Started: ${starter.name}");
  }

  @override
  void onRepeatEvent(DateTime timestamp) {}

  @override
  Future<void> onDestroy(DateTime timestamp, bool isTimeout) async {
    print("Foreground Task Destroyed. Timeout: $isTimeout");
  }

  @override
  void onReceiveData(Object data) {
    print("Foreground Task Received: $data");
  }
}

Future<bool> sendEmail({String? to_email, String? time_in_id, String? name, String? id, String? time_in, String? time_out, String? date, String? location}) async {
  try {
    await emailjs.send(
      'service_6suf8ii',
      'template_ts2jg4u',
      { 'to_email': to_email!, 
      'time_in_id': time_in_id!,
      'name':name!,
      'id':id!,
      'time_in':time_in!,
      'time_out':time_out!,
      'date':date!,
      'location':location!
      },
      const emailjs.Options(
        publicKey: 'cD27rcS_TNjx-IfjT',
        privateKey: 'vtbwUz2yFXM-2HPiN33pU', // optional depending on settings
      ),
    );
    print('SUCCESS!');
    return true;
  } catch (error) {
    if (error is emailjs.EmailJSResponseStatus) {
      print('ERROR... ${error.status}: ${error.text}');
    }
    print(error.toString());
    return false;
  }
}
