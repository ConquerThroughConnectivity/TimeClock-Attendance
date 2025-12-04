import 'dart:math';
import 'dart:ui';

import 'package:animate_do/animate_do.dart';
import 'package:attendance/Controllers/time_clock.dart';
import 'package:attendance/Models/timeclock.dart';
import 'package:attendance/Utilities/SharedPref.dart';
import 'package:flutter/material.dart';
import 'package:flutter_linear_calendar/flutter_linear_calendar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

class Attendance extends ConsumerWidget {
  const Attendance({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final getdate = ref.watch(changedDateProvider);
    String? id = SharedPrefService.getString("id");
    final timenow = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final getclockin = ref.watch(
      getClockinByDateProvider(getdate.isEmpty ? timenow : getdate, id!),
    );
    DateTime now = DateTime.now();
    final onlyDate = now.toString().split(' ')[0];
    final getclock = ref.watch(getClockinByDateProvider(onlyDate, id));

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            opacity: 0.3,
            image: AssetImage('lib/Assets/Image/background4.jpg'),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30),
              LinearCalendar(
                startDate: DateTime(2025, 5, 15),
                selectedColor: Colors.deepPurpleAccent,
                unselectedColor: Colors.black,
                foregroundColor: Colors.white,
                onDateChanged: (date) {
                  ref.watch(changedDateProvider.notifier).changedDate(date);
                },
              ).fadeInUp(from: 150),
              SizedBox(height: 20),
              getclockin.when(
                data: (data) {
                  if (data.data.isEmpty) {
                    return Center(
                      child: Container(
                        color: Colors.transparent,
                        child: Lottie.asset(
                          'lib/Assets/Lottie/nodata3.json',
                          height: 200,
                          repeat: true,
                          reverse: false,
                          animate: true,
                        ),
                      ),
                    );
                  } else {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 15),
                          child: Text(
                            "Overview",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 30,
                            ),
                          ).fadeInUp(from: 140),
                        ),

                        Padding(
                          padding: EdgeInsets.only(
                            left: 13,
                            top: 20,
                            right: 13,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            spacing: 25,
                            children: [
                              Expanded(
                                child: Container(
                                  height:
                                      MediaQuery.of(context).size.height / 5.5,
                                  padding: EdgeInsets.all(13),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                color: Colors.grey[200],
                                              ),
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                  color:
                                                      Colors.deepPurpleAccent,
                                                ),
                                                child: Icon(
                                                  Icons.call_received,
                                                  size: 20,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                            Text("Check-In"),
                                            InkWell(
                                              child: Icon(Icons.menu_open),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 20),
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          color: Colors.grey[200],
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Padding(
                                                padding: EdgeInsets.only(
                                                  left: 10,
                                                ),
                                                child: FittedBox(
                                                  fit: BoxFit.scaleDown,
                                                  child: Text(
                                                    data.data.last.time_in
                                                        .toString()
                                                        .split(" ")[0],
                                                    style: TextStyle(
                                                      fontSize: 30,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Padding(
                                                padding: EdgeInsets.only(top: 5),
                                                child: FittedBox(
                                                  fit: BoxFit.scaleDown,
                                                  child: Text(
                                                    data.data.last.time_in
                                                        .toString()
                                                        .substring(5),
                                                    style: TextStyle(
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 20),
                                      Text(
                                        "Checked in Succesfully",
                                        style: TextStyle(fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ).fadeInUp(from: 130),
                              ),
                              Expanded(
                                child: Container(
                                  height:
                                      MediaQuery.of(context).size.height / 5.5,

                                  padding: EdgeInsets.all(13),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                color: Colors.grey[200],
                                              ),
                                              child: Icon(
                                                Icons.outbond_sharp,
                                                color: Colors.deepPurpleAccent,
                                              ),
                                            ),
                                            Text("Check-Out"),
                                            InkWell(child: Icon(Icons.menu)),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 20),
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          color: Colors.grey[200],
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.only(
                                                left: 10,
                                              ),
                                              child: Text(
                                                data.data.last.time_out.isEmpty
                                                    ? "--:--"
                                                    : data.data.last.time_out
                                                        .toString()
                                                        .split(" ")[0],
                                                style: TextStyle(
                                                  fontSize: 30,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: 10),
                                            Padding(
                                              padding: EdgeInsets.only(top: 5),
                                              child: Text(
                                                data.data.last.time_out.isEmpty
                                                    ? "None"
                                                    : data.data.last.time_out
                                                        .toString()
                                                        .substring(5),
                                                style: TextStyle(
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 20),
                                      Text(
                                        "Checked out Succesfully",
                                        style: TextStyle(fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ).fadeInUp(from: 130),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                        Padding(
                          padding: EdgeInsets.only(left: 15),
                          child: Text(
                            "Recent Activity",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 30,
                            ),
                          ),
                        ).fadeInUp(from: 120),
                        SizedBox(height: 20),
                        Padding(
                          padding: EdgeInsets.only(left: 12, right: 12),
                          child: Container(
                            height: MediaQuery.of(context).size.height / 5.3,
                            padding: EdgeInsets.all(13),
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                fit: BoxFit.cover,
                                opacity: 0.4,
                                image: AssetImage(
                                  'lib/Assets/Image/backgroundlocation.jpg',
                                ),
                              ),
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              15,
                                            ),

                                            color: Colors.deepPurpleAccent,
                                          ),
                                          child: Icon(
                                            Icons.call_received,
                                            size: 20,
                                            color: Colors.white,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Column(
                                          children: [
                                            Text(
                                              "Check In",
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black,
                                              ),
                                            ),
                                            Text(
                                              "${DateFormat('EEEE').format(data.data.last.date)} ${DateFormat('yyyy-MM-dd').format(data.data.last.date)}",
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 10,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    Container(
                                      height: 30,
                                      width: 100,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Colors.deepOrangeAccent,
                                      ),
                                      child: Center(
                                        child: Text(
                                          "Location",
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: BackdropFilter(
                                    filter: ImageFilter.blur(
                                      sigmaX: 10,
                                      sigmaY: 10,
                                    ),
                                    child: Container(
                                      padding: EdgeInsets.all(10),
                                      height: 50,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withAlpha(0),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "${data.data.last.time_in.isEmpty ? "--:--" : data.data.last.time_in.toString().split(" ")[0]} ${data.data.last.time_in.toString().substring(5)}",
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 15,
                                            ),
                                          ),
                                          VerticalDivider(
                                            color: Colors.black26,
                                            thickness: 2.5,
                                            indent: 5.5,
                                            endIndent: 5.0,
                                          ),
                                          Expanded(
                                            child: Text(
                                              data.data.last.time_in_location,
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 10,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.location_on_rounded,
                                      color: Colors.deepPurpleAccent,
                                    ),
                                    SizedBox(width: 13),
                                    Expanded(
                                      child: Text(
                                        data.data.last.time_in_location.toString(),
                                        style: TextStyle(color: Colors.black),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ).fadeInUp(from: 110),
                        ),
                        SizedBox(height: 20),
                        Padding(
                          padding: EdgeInsets.all(12),
                          child: SizedBox(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: ExpansionTile(
                                initiallyExpanded: true,
                                dense: true,
                                backgroundColor: Colors.white,
                                collapsedBackgroundColor: Colors.white,
                                title: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Text(
                                      DateFormat(
                                        'EEEE',
                                      ).format(data.data.last.date),
                                      style: TextStyle(fontSize: 15),
                                    ),
                                    Text(
                                      "${data.data.last.time_in.isEmpty ? "--:--" : data.data.last.time_in.toString().split(" ")[0]} ${data.data.last.time_in.toString().substring(5)}",
                                      style: TextStyle(fontSize: 15),
                                    ),
                                    Text(
                                      "${data.data.last.time_out.isEmpty ? "--:--" : data.data.last.time_out.toString().split(" ")[0]} ${data.data.last.time_out.isEmpty ? "--:--" : data.data.last.time_out.toString().substring(5)}",
                                      style: TextStyle(fontSize: 15),
                                    ),
                                    Builder(
                                      builder: (context) {
                                        // final format = DateFormat("hh:mm");
                                        // DateTime timeIn = format.parse(
                                        //   data.data.last.time_in.toString(),
                                        // );

                                        // DateTime timeOut = format.parse(
                                        //   data.data.last.time_out.toString(),
                                        // );

                                        // DateTime result = timeIn.add(
                                        //   Duration(
                                        //     hours: timeOut.hour,
                                        //     minutes: timeOut.minute,
                                        //   ),
                                        // );

                                        return Text(
                                          // "Hour: ${format.format(result)}",
                                          "",
                                          style: TextStyle(fontSize: 15),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                trailing: Text(
                                  "",
                                  style: TextStyle(fontSize: 12),
                                ),
                                maintainState: true,
                                expansionAnimationStyle: AnimationStyle(
                                  curve: Curves.easeInCirc,
                                ),
                                expandedAlignment: Alignment(-1, -1),
                                children: [
                                  ListView.builder(
                                    shrinkWrap: true,
                                    itemCount: data.data.length,
                                    itemBuilder: (context, index) {
                                      return Padding(
                                        padding: EdgeInsets.only(
                                          left: 20,
                                          right: 20,
                                        ),
                                        child: Container(
                                          width: double.infinity,
                                          padding: EdgeInsets.all(10),
                                          margin: EdgeInsets.only(
                                            top: 10,
                                            bottom: 10,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.orangeAccent,
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                "Updated Clock-In:  ${data.data.last.time_in == "" ? "--:--" : data.data.last.time_in.toString().split(" ")[0]} ${data.data.last.time_in.toString().substring(5)}",
                                                style: TextStyle(fontSize: 10),
                                              ),
                                              Text(
                                                "Updated Clock-Out: ${data.data.last.time_out == "" ? "--:--" : {data.data.last.time_out.toString().split(" ")[0]}} ${data.data.last.time_out == "" ? "" : data.data.last.time_out.toString().substring(5)}",
                                                style: TextStyle(fontSize: 10),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ).fadeInUp(from: 130),
                          ),
                        ),
                      ],
                    );
                  }
                },
                error: (Object error, StackTrace stackTrace) {
                  return Center(
                    child: Container(
                      color: Colors.transparent,
                      child: Lottie.asset(
                        'lib/Assets/Lottie/nodata3.json',
                        height: 200,
                        repeat: true,
                        reverse: false,
                        animate: true,
                      ),
                    ),
                  );
                },
                loading: () {
                  return Center(child: Container());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}




// class Attendance extends StatefulWidget {
//   const Attendance({super.key});

//   @override
//   State<Attendance> createState() => _AttendanceState();
// }

// class _AttendanceState extends State<Attendance> {
//   @override
//   Widget build(BuildContext context) {
//     DateTime _selectedDate = DateTime.now();

//     void _handleDateSelected(DateTime date) {
//       setState(() => _selectedDate = date);
//     }

  
//   }
// }
