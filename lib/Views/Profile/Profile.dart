// import 'dart:async';

// import 'package:attendance/Controllers/pages.dart';
import 'package:animate_do/animate_do.dart';
import 'package:attendance/Controllers/pages.dart';
import 'package:attendance/Controllers/time_clock.dart';
import 'package:attendance/State/auth_controller.dart';
// import 'package:attendance/Models/timeclock.dart';
import 'package:attendance/Utilities/SharedPref.dart';
import 'package:attendance/Views/Auth/View/Auth.dart';
import 'package:attendance/Views/Profile/Edit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Profile extends ConsumerWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String? id = SharedPrefService.getString("id");
    final String uid = id ?? "";
    final getUser = ref.watch(getProfileViewProvider(uid));

    // ref.watch(pagesControllerProvider.notifier).setPage(0);
    DateTime now = DateTime.now();
    final onlyDate = now.toString().split(' ')[0];
    // ignore: unused_local_variable
    final getclock = ref.watch(getClockinByDateProvider(onlyDate, uid));
    final time = ref.watch(clockInProvider);
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Container(
        height: 70,
        width: MediaQuery.of(context).size.width / 1.2,
        child: Padding(
          padding: EdgeInsetsGeometry.all(10),
          child: ElevatedButton(
            onPressed: () async {
              final shouldLogout = await showDialog<bool>(
                context: context,
                builder: (dialogContext) {
                  return AlertDialog(
                    title: Text("Logout"),
                    content: Text("Are you sure you want to log out?"),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(dialogContext).pop(false);
                        },
                        child: Text("Cancel"),
                      ),
                      TextButton(
                        onPressed: () async {
                          await ref
                              .read(authControllerProvider.notifier)
                              .signOut();
                          Navigator.of(dialogContext).pop(true);
                        },
                        child: Text("Yes"),
                      ),
                    ],
                  );
                },
              );

              if (shouldLogout == true) {
                final prefs = await SharedPreferences.getInstance();
                await prefs.clear();
                SharedPrefService.setBool("isLogin", false);
                Navigator.pushReplacement(
                  // ignore: use_build_context_synchronasdmou sly
                  context,
                  MaterialPageRoute(builder: (context) => Auth()),
                );
              }
            },
            child: Container(
              color: Colors.transparent,
              child: Center(child: Text("Logout")),
            ),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,

            opacity: 0.3,
            image: AssetImage('lib/Assets/Image/background.jpeg'),
          ),
        ),
        child: SingleChildScrollView(
          child: Center(
            child: getUser.when(
              data: (data) {
                return Column(
                  children: [
                    SizedBox(height: 20),
                    Container(
                      height: 185,
                      width: double.infinity,
                      padding: EdgeInsets.all(10),
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: BoxBorder.all(
                          color: Colors.white70,
                          style: BorderStyle.solid,
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 30, // Size of the circle
                                    // backgroundColor: Colors.deepPurpleAccent,
                                    backgroundImage: NetworkImage(
                                      data.userData![0].profile_url!,
                                    ),
                                  ),
                                  SizedBox(width: 15),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width /
                                            3.5,
                                        child: Text(
                                          "${data.userData![0].username}",
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Colors.black45,

                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        data.userData![0].job_title.toString(),
                                        style: TextStyle(
                                          fontSize: 15,
                                          color: Colors.black45,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width /
                                            3.5,
                                        child: Text(
                                          "Employee ID: ${data.userData![0].id}",
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Colors.black45,

                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              Container(
                                height: 45,
                                width: 85,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  border: BoxBorder.all(
                                    color: Colors.black87,
                                    style: BorderStyle.solid,
                                  ),
                                ),
                                child: Row(
                                  // mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                            builder:
                                                (context) => Edit(
                                                  email:
                                                      data.userData![0].email
                                                          .toString(),
                                                  bio:
                                                      data.userData![0].bio
                                                          .toString(),
                                                  job_title:
                                                      data
                                                          .userData![0]
                                                          .job_title
                                                          .toString(),
                                                  name:
                                                      data.userData![0].name
                                                          .toString(),
                                                ),
                                          ),
                                        );
                                      },
                                      icon: Icon(Icons.edit, size: 20),
                                    ),
                                    Text(
                                      "Edit",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.location_pin, color: Colors.black),
                                  Text(
                                    data.userData![0].date_joined.toString(),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Icon(Icons.call, color: Colors.black),
                                  Text(
                                    data.userData![0].mobile_number.toString(),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.email, color: Colors.black),
                                  Text(data.userData![0].email.toString()),
                                ],
                              ),
                              Row(
                                children: [
                                  Icon(
                                    Icons.calendar_month,
                                    color: Colors.black,
                                  ),
                                  Text(
                                    "Joined: ${data.userData![0].date_joined}",
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 150,
                      width: double.infinity,
                      padding: EdgeInsets.all(10),
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: BoxBorder.all(
                          color: Colors.white70,
                          style: BorderStyle.solid,
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Icon(Icons.timelapse),
                              SizedBox(width: 10),
                              Text(
                                "Time Tracking",
                                style: TextStyle(fontSize: 18),
                              ),
                            ],
                          ),
                          SizedBox(height: 30),
                          Center(
                            child: Text(
                              time,
                              style: TextStyle(
                                fontSize: 20,
                                fontStyle: FontStyle.normal,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 150,
                      width: double.infinity,
                      padding: EdgeInsets.all(15),
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: BoxBorder.all(
                          color: Colors.white70,
                          style: BorderStyle.solid,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Total", style: TextStyle(fontSize: 18)),
                          SizedBox(height: 25),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Builder(
                                builder: (context) {
                                  // compute total hours from hrs fields
                                  List<int> totalval = [];
                                  int? totalhr;
                                  for (
                                    int z = 0;
                                    z < data.timeclockData!.length;
                                    z++
                                  ) {
                                    if (data
                                        .timeclockData![z]
                                        .hrs!
                                        .isNotEmpty) {
                                      final parts = data.timeclockData![z].hrs!
                                          .split(":");
                                      if (parts.isNotEmpty) {
                                        final hours =
                                            int.tryParse(parts[0]) ?? 0;
                                        final minutes =
                                            int.tryParse(parts[1]) ?? 0;
                                        totalval.add(hours);
                                      }
                                      totalhr = totalval.reduce(
                                        (a, b) => a + b,
                                      );
                                    }
                                  }
                                  return Column(
                                    children: [
                                      Text(
                                        totalhr.toString(),
                                        style: TextStyle(
                                          color: const Color.fromARGB(
                                            255,
                                            114,
                                            74,
                                            74,
                                          ),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20,
                                        ),
                                      ),
                                      Text("Total Hours"),
                                    ],
                                  );
                                },
                              ),
                              Builder(
                                builder: (context) {
                                  List<String> time = [];
                                  int total = 0;
                                  int present = 0;

                                  for (
                                    int z = 0;
                                    z < data.timeclockData!.length;
                                    z++
                                  ) {
                                    time.add(
                                      data.timeclockData![z].time_in.toString(),
                                    );
                                  }
                                  for (int c = 0; c < time.length; c++) {
                                    total = int.parse(
                                      time[c]
                                          .split(":")[1]
                                          .replaceAll(" ", "")
                                          .substring(0, 2),
                                    );
                                    if (total == 0) {
                                      present++;
                                    }
                                  }
                                  return Column(
                                    children: [
                                      Text(
                                        present.toString(),
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20,
                                        ),
                                      ),
                                      Text("Days Present"),
                                    ],
                                  );
                                },
                              ),
                              Builder(
                                builder: (context) {
                                  int late = 0;
                                  final DateFormat fmt12 = DateFormat(
                                    'hh:mm a',
                                  );
                                  final DateFormat fmt24 = DateFormat('HH:mm');
                                  final DateTime anchor = DateTime(
                                    2000,
                                    1,
                                    1,
                                    8,
                                    0,
                                  ); // 08:00 AM
                                  for (final rec in data.timeclockData!) {
                                    final raw = (rec.time_in ?? '').trim();
                                    if (raw.isEmpty) continue;

                                    DateTime? parsed;
                                    try {
                                      parsed = fmt12.parseStrict(raw);
                                    } catch (_) {
                                      try {
                                        parsed = fmt24.parseStrict(raw);
                                      } catch (_) {
                                        parsed = null;
                                      }
                                    }
                                    if (parsed == null) continue;
                                    final normalized = DateTime(
                                      2000,
                                      1,
                                      1,
                                      parsed.hour,
                                      parsed.minute,
                                      parsed.second,
                                    );
                                    if (normalized.isAfter(anchor)) {
                                      late++;
                                    }
                                  }
                                  return Column(
                                    children: [
                                      Text(
                                        late.toString(),
                                        style: TextStyle(
                                          color: const Color.fromARGB(
                                            255,
                                            44,
                                            42,
                                            42,
                                          ),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20,
                                        ),
                                      ),
                                      Text("Days late"),
                                    ],
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: MediaQuery.of(context).size.height,
                      width: double.infinity,
                      padding: EdgeInsets.all(15),
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: BoxBorder.all(
                          color: Colors.white70,
                          style: BorderStyle.solid,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Recent Time Entries",
                            style: TextStyle(fontSize: 18),
                          ),
                          Expanded(
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: data.timeclockData!.length,
                              itemBuilder: (context, index) {
                                return Container(
                                  padding: EdgeInsets.all(10),
                                  margin: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    border: BoxBorder.all(
                                      color: Colors.white70,
                                      style: BorderStyle.solid,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                DateFormat('EEEE').format(
                                                  DateTime.parse(
                                                    data
                                                        .timeclockData![index]
                                                        .date
                                                        .toString(),
                                                  ),
                                                ),
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              SizedBox(width: 10),
                                              Builder(
                                                builder: (context) {
                                                  String status = "";
                                                  Color? color;

                                                  if (data
                                                          .timeclockData![index]
                                                          .hrs !=
                                                      "") {
                                                    if (int.parse(
                                                          data
                                                              .timeclockData![index]
                                                              .hrs!
                                                              .split(":")[1],
                                                        ) >
                                                        0) {
                                                      color = Colors.red;
                                                      status = "Late";
                                                    } else if (int.parse(
                                                          data
                                                              .timeclockData![index]
                                                              .hrs!
                                                              .split(":")[1],
                                                        ) ==
                                                        0) {
                                                      color = Colors.green;
                                                      status = "Present";
                                                    } else if (int.parse(
                                                          data
                                                              .timeclockData![index]
                                                              .time_in!
                                                              .split(":")[0],
                                                        ) <
                                                        8) {
                                                      color =
                                                          Colors.yellowAccent;
                                                      status = "Early";
                                                    }
                                                  } else {
                                                    color = Colors.blueAccent;
                                                    status = "On Going";
                                                  }
                                                  // if(data.timeclockData![index].hrs!=""){
                                                  //   int val =int.parse(data.timeclockData![index].hrs!.split(":")[2]);
                                                  // if(val ==0){
                                                  //   status = "On Time";
                                                  // }else if(val > 0){
                                                  //   status ="Late";
                                                  // }else {
                                                  //   status ="On Progress";
                                                  // }
                                                  // }else{
                                                  // }
                                                  return Container(
                                                    padding: EdgeInsets.all(5),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            15,
                                                          ),
                                                      color: Color.fromRGBO(
                                                        222,
                                                        234,
                                                        252,
                                                        5.0,
                                                      ),
                                                      border: BoxBorder.all(
                                                        color: color!,
                                                        style:
                                                            BorderStyle.solid,
                                                      ),
                                                    ),
                                                    child: Text(
                                                      status,
                                                      style: TextStyle(
                                                        color: color,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  );
                                                },
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 10),
                                          Row(
                                            spacing: 5,
                                            children: [
                                              Text(
                                                data
                                                    .timeclockData![index]
                                                    .time_in
                                                    .toString(),
                                                style: TextStyle(
                                                  color: Colors.lightBlue,
                                                ),
                                              ),

                                              Text(
                                                data
                                                            .timeclockData![index]
                                                            .time_out! ==
                                                        ""
                                                    ? "In Progress"
                                                    : data
                                                        .timeclockData![index]
                                                        .time_out!,
                                                style: TextStyle(
                                                  color: Colors.lightBlue,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Text(
                                        data.timeclockData![index].hrs
                                            .toString(),
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
              error: (Object error, StackTrace stackTrace) {
                return Center(
                  child: Container(
                    color: Colors.transparent,
                    child: Lottie.asset(
                      'lib/Assets/Lottie/nodata3.json',
                      height: MediaQuery.of(context).size.height / 2,
                      repeat: true,
                      reverse: false,
                      animate: true,
                    ),
                  ),
                );
              },
              loading: () {
                return Center(
                  child: Container(
                    child: Lottie.asset(
                      'lib/Assets/Lottie/loading1.json',
                      height: MediaQuery.of(context).size.height / 1,
                      repeat: true,
                      reverse: false,
                      animate: true,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
