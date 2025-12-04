import 'dart:async';
import 'dart:convert';

import 'package:attendance/Controllers/chat.dart';
import 'package:attendance/Controllers/time_clock.dart';
import 'package:attendance/Services/Data.dart';
import 'package:attendance/Utilities/SharedPref.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:emailjs/emailjs.dart' as emailjs;

class MyView extends StatefulWidget {
  const MyView({super.key});

  @override
  State<MyView> createState() => _MyViewState();
}

class _MyViewState extends State<MyView> {
  Timer? _timer;
  List<dynamic> users = [];
  Future<void> display() async {
    AuthManagement().login(
      email: "jaycemico@gmail.com",
      password: "@Mirku12345",
    );
  }

  @override
  void initState() {
    super.initState();
    Timer.periodic(Duration(seconds: 1), (_) {
      display();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        color: Colors.white,
        child: Container(),
        //  child: ListView.builder(
        //     itemCount: users.length,
        //     itemBuilder: (context, index) {
        //       return Container(color: Colors.white, child: Text(users[index].toString()));
        //     },
        //   ),
      ),
    );
  }
}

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

class TestView extends ConsumerStatefulWidget {
  const TestView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _TestViewState();
}

class _TestViewState extends ConsumerState<TestView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
          
            // ref.read(addConversationProvider("32826cab-54ce-44fe-9e15-95fcc77e8b70","bd7c470b-6f54-4885-907a-b03b79838f04","try try", DateFormat('yyyy-MM-dd').format(DateTime.now())));
            // final body = {
            //   "fromuserid": "32826cab-54ce-44fe-9e15-95fcc77e8b70",
            //   "touserid": "bd7c470b-6f54-4885-907a-b03b79838f04",
            //   "usermessage": "wowowowo",
            //   "date_send": "2025-09-25",
            // };

            // final token = SharedPrefService.getString("access_token");
            // final url = Uri.parse(
            //   'https://timeclock-attendance.onrender.com/addconversation',
            // );
            // try {
            //   final response = await http.post(
            //     url,
            //     headers: {
            //       "Content-Type": "application/json",
            //       "Authorization":
            //           "Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0b2tlbl90eXBlIjoiYWNjZXNzIiwiZXhwIjoxNzYyNjc1NjE0LCJpYXQiOjE3NjIwNzA4MTQsImp0aSI6IjBmNjczOWJhYjg3NzRkM2FhMTI3NTFhNDFjM2Y2N2I5IiwidXNlcl9pZCI6IjcwYzk1MmJhLTE4OWYtNGY1NS04MzZhLTIxYjg5MzIyMmNjMSJ9.vlw7az57vVuv2pqxDuOIcqdO2SN-F8cs8fQgw2wnAoU",
            //     },
            //     body: jsonEncode(body),
            //   );

            //   if (response.statusCode == 201) {
            //     final data = jsonDecode(response.body);
            //     print("✅ Success: $data");
            //   } else {
            //     print("❌ Error ${response.statusCode}: ${response.body}");
            //   }
            // } catch (e) {
            //   print("⚠️ Exception: $e");
            // }
          sendEmail(
            to_email: "jaycemico@gmail.com",
            time_in_id: "09:30 AM",
            name: "jayce",
            id: "dsdsfds03459kgf",
            time_in: "09:30 AM",
            time_out: "09:30 PM",
            date: "09-20-25",
            location: "tagum tagum",
          );
            //
          },
          child: Text("test"),
        ),
      ),
    );
  }
}

Future<bool> sendEmail({String? to_email, String? time_in_id, String? name, String? id, String? time_in, String? time_out, String? date, String? location}) async {
  try {
    await emailjs.send(
      'service_6suf8ii',
      'template_ts2jg4u',
      { 'to_email': to_email!, // must match {{to_email}}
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
