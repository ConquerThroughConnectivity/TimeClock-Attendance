import 'package:attendance/Api/rest_client.dart';
import 'package:attendance/Models/login.dart';
import 'package:attendance/Utilities/SharedPref.dart';
import 'package:attendance/Views/pages.dart';
import 'package:attendance/widgets/popup.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthManagement {
  late Dio dio;
  late RestClient userService;
  AuthManagement() {
    dio = Dio();
    dio.options
      ..connectTimeout = const Duration(minutes: 5)
      ..receiveTimeout = const Duration(minutes: 5)
      ..sendTimeout = const Duration(minutes: 5);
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
    userService = RestClient(dio);
  }

  bool isLogin = false;
  bool get log => isLogin;

  // Future<void> displayUsers() async {
  //   final user = await userService.users();
  //   user.map((u) => u.toJson()).toList();
  // }

  Future<void> login({
    String? email,
    String? password,
    Login? auth,
    bool? isSign,
    BuildContext? context,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final req = LoginRequest(email: email!, password: password!);
    try {
      final dio =
          Dio()
            ..options.connectTimeout = const Duration(minutes: 5)
            ..options.receiveTimeout = const Duration(minutes: 5)
            ..options.sendTimeout = const Duration(minutes: 5);
      final userService = RestClient(dio);
      final login = await userService.login(req);
      if (login.tokens.access != "") {
        print("login");
      } else {
        print("not login");
      }
      prefs.setString("id", login.user.id);
      prefs.setString("access_token", login.tokens.access);
      prefs.setString("email", login.user.email);
      SharedPrefService.setBool("isLogin", true);
      Navigator.pushReplacement(
        // ignore: use_build_context_synchronously
        context!,
        MaterialPageRoute(builder: (context) => Pages()),
      );
    } catch (e) {
      // ignore: use_build_context_synchronously
      print(e.toString());
      showInvalidCredentialsPopup(context!, "Invalid Credentials");
    }
  }

  Future<void> timeIn({
    required String id,
    required String time_in,
    required String time_in_location,
    required String time_in_description,
    required String date,
  }) async {
    try {
      final url = "https://timeclock-attendance.onrender.com/clockIn";
      final token = SharedPrefService.getString("access_token");
      final response = await dio.post(
        url,
        data: {
          "userID": id,
          "time_in": time_in,
          "time_in_description": time_in_description,
          "time_in_location": time_in_location,
          "date": date,
        },
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      print("✅ Success: ${response.data}");
    } on DioException catch (e) {
      if (e.response != null) {
        print("❌ Error ${e.response?.statusCode}: ${e.response?.data}");
      } else {
        print("❌ Network Error: ${e.message}");
      }
    } catch (e) {
      print("❌ Unexpected Error: $e");
    }
  }
}

Future<bool?> getislogin() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getBool("isLogin");
}
