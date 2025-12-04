import 'dart:async';
import 'dart:convert';

import 'package:attendance/Api/rest_client.dart';
import 'package:attendance/Models/chat.dart';
import 'package:attendance/Models/login.dart';
import 'package:attendance/Models/timeclock.dart' hide Users;
import 'package:attendance/Models/users.dart';
import 'package:attendance/Utilities/SharedPref.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:http/http.dart' as http;
part 'chat.g.dart';

// Local Dio factory to harden requests and avoid TLS handshake issues in debug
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
class SentMessage extends _$SentMessage {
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
    return userService.chat(
      SendMessage(
        fromuserid: fromuserid,
        touserid: touserid,
        usermessage: usermessage,
        date_send: date_send,
      ),
    );
  }
}

@riverpod
class UserChat extends _$UserChat {
  Future<List<ChatMessage>> build(String fromuserid, String touserid) {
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
        final data = await userService.getUserchat(fromuserid, touserid);
        state = AsyncData(data);
      } catch (e) {
        // ignore periodic errors
      }
    });
    try {
      return userService.getUserchat(fromuserid, touserid);
    } catch (e) {
      return Future.value(<ChatMessage>[]);
    }
  }
}

@riverpod
class GetConversation extends _$GetConversation {
  Future<List<ChatConvo>> build(String id) {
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
            // try refesh here
          }
          return handler.next(e);
        },
      ),
    );
    final userService = RestClient(dio);
    Timer.periodic(const Duration(seconds: 1), (_) async {
      final data = await userService.getConversation(id);
      state = AsyncData(data);
    });
    return userService.getConversation(id);
  }
}

@riverpod
class SearchUser extends _$SearchUser {
  Future<List<Users>> build(String email) {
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
            // try refesh here
          }
          return handler.next(e);
        },
      ),
    );
    final userService = RestClient(dio);
    Timer.periodic(const Duration(seconds: 1), (_) async {
      try {
        final data = await userService.searchUser(email);
        state = AsyncData(data);
      } catch (e) {
        // ignore periodic errors
      }
    });
    return userService.searchUser(email);
  }
}

@riverpod
class AddConversation extends _$AddConversation {
  Future<ConversationUsersData> build(
    String fromuserid,
    String touserid,
    String message,
    String date,
  ) async {
    final body = {
      "fromuserid": fromuserid,
      "touserid": touserid,
      "usermessage": message,
      "date_send": date,
    };

    final token = SharedPrefService.getString("access_token");
    final url = Uri.parse(
      'https://timeclock-attendance.onrender.com/addconversation',
    );

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode(body),
    );

    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      print("✅ Success: $data");
    } else {
      print("❌ Error ${response.statusCode}: ${response.body}");
    }

    return ConversationUsersData.fromJson(jsonDecode(response.body));
    // final dio = _createDio();
    // dio.interceptors.add(
    //   InterceptorsWrapper(
    //     onRequest: (options, handler) async {
    //       final token = SharedPrefService.getString("access_token");
    //       if (token != null && token.isNotEmpty) {
    //         options.headers['Accept'] = 'application/json';
    //         options.headers["Authorization"] = "Bearer $token";
    //       }
    //       return handler.next(options);
    //     },
    //     onError: (e, handler) async {
    //       // optional: handle 401 -> refresh token flow
    //       if (e.response?.statusCode == 401) {
    //         // try refesh here
    //       }
    //       return handler.next(e);
    //     },
    //   ),
    // );
    // final userService = RestClient(dio);
    // try{
    // final convo =BodyAddConversation(fromuserid: fromuserid, touserid: touserid, usermessage: message, date_send:  date);
    //  return userService.addconversation(convo);
    // }catch(e){
    //   print(e);
    // }
    // final convo =BodyAddConversation(fromuserid: fromuserid, touserid: touserid, usermessage: message, date_send:  date);
    // return userService.addconversation(convo);
  }
}
