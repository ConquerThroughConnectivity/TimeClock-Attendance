import 'dart:async';
import 'dart:ui';

import 'package:attendance/State/location_provider.dart';

import 'package:animate_do/animate_do.dart';
import 'package:attendance/Controllers/time_clock.dart';
import 'package:attendance/Models/timeclock.dart';

import 'package:attendance/Utilities/SharedPref.dart';
// import 'package:background_fetch/background_fetch.dart';
// import 'package:background_fetch/background_fetch.dart';
// import 'package:awesome_notifications/awesome_notifications.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';

import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

import 'package:ripple_wave/ripple_wave.dart';
import 'package:wave/config.dart';
import 'package:wave/wave.dart';
import 'package:widget_and_text_animator/widget_and_text_animator.dart';
// import 'package:wave_blob/wave_blob.dart';

// import 'package:timezone/standalone.dart';
// import 'package:timezone/timezone.dart' as tz;
// import 'package:timezone/data/latest.dart' as tz;


int timer = 0;
int _secondsRemaining = 0;

Stream<String> getTimeStream() {
  return Stream.periodic(Duration(seconds: 1), (_) {
    final now = DateTime.now();
    return DateFormat('hh:mm:ss a').format(now); // 24-hour format
  });
}

Stream<String> messageStream() async* {
  // Simulate new data every 5 seconds
  while (true) {
    await Future.delayed(Duration(seconds: 0));
    yield "New data at ${DateTime.now()}";
  }
}

final ValueNotifier<String> _timeNotifier = ValueNotifier<String>('01:00');
late Timer _time;
int _seconds = 60;

Stream<int> setTimeStream(int secondsRemaining) {
  return Stream.periodic(Duration(seconds: 1), (_) {
    int timer = 0;
    timer = secondsRemaining;
    return timer; // 24-hour format
  });
}

class Home extends ConsumerWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    DateTime now = DateTime.now();
    final onlyDate = now.toString().split(' ')[0];
    String? id = SharedPrefService.getString("id");
    final getclockin = ref.watch(getClockinByDateProvider(onlyDate, id!));
    final profileOverview = ref.watch(getProfileViewProvider(id));
    final timeFormat = DateFormat('hh:mm a').format(now);
    final timer = ref.read(clockInProvider.notifier);
    // final getConversation =ref.read()
    final getripple = ref.watch(changedRippleProvider);
    return Scaffold(
      body: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              fit: BoxFit.cover,
              opacity: 0.3,
              image: AssetImage('lib/Assets/Image/background.jpeg'),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: Column(
              spacing: 30,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),
                profileOverview.when(
                  data: (ProfileOverView data) {
                    return ListView.builder(
                      shrinkWrap: true,
                      itemCount: data.userData!.length,
                      itemBuilder: (context, index) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Expanded(
                              flex: 1,
                              child: CircleAvatar(
                                radius: 30, // Size of the circle
                                // backgroundColor: Colors.deepPurpleAccent,
                                backgroundImage: NetworkImage(
                                  data.userData![index].profile_url.toString(),
                                ),
                                // child: Text(
                                //   data.userData![index].email.toString()[0],
                                // ), // Only visible if no backgroundImage is set
                              ).fadeInUp(from: 80),
                            ),
                            Expanded(
                              flex: 3,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${data.userData![index].email}",
                                    style: TextStyle(color: Colors.black),
                                  ).fadeInUp(from: 80),
                                  Text(getGreeting()).fadeInUp(from: 80),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  error: (Object error, StackTrace stackTrace) {
                    return Center(child: Text("No Data"));
                  },
                  loading: () {
                    return Center(child: Container());
                  },
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height / 2.7,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: StreamBuilder<String>(
                          stream: getTimeStream(),
                          builder: (context, snapshot) {
                            if (snapshot.hasData) {
                              return Center(
                                child: Text(
                                  snapshot.data!,
                                  style: TextStyle(
                                    fontSize: 35,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              );
                            } else {
                              return Center(
                                child: CircularProgressIndicator(
                                  color: Colors.blueAccent,
                                ),
                              );
                            }
                          },
                        )..fadeInUp(from: 90),
                      ),

                      Expanded(
                        child: Center(
                          child: Text(
                            DateFormat('MMMM d, y').format(DateTime.now()),
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                          ),
                        ).fadeInUp(from: 100),
                      ),

                      SizedBox(height: 15),
                      ValueListenableBuilder<String>(
                        valueListenable: _timeNotifier,
                        builder: (context, time, child) {
                          return Center(
                            child: RippleWave(
                              color: Colors.deepPurpleAccent,
                              repeat: false,
                              child: InkWell(
                                splashColor: const Color.fromARGB(
                                  255,
                                  200,
                                  208,
                                  253,
                                ),
                                borderRadius: BorderRadius.circular(70),
                                onTap: () async {
                                  try {
                                    final locationInfo =
                                        await ref
                                            .read(locationProvider)
                                            .getCurrentLocationWithAddress();
                                    final location =
                                        "${locationInfo.position.latitude},${locationInfo.position.longitude}";
                                    ref
                                        .read(changedRippleProvider.notifier)
                                        .changedRipple();

                                    if (getripple == true) {
                                      timer.startClockIn();
                                      ref.read(
                                        clockinProvider(
                                          id,
                                          timeFormat,
                                          locationInfo.address,
                                          "Clocked in from: ${locationInfo.address}",
                                          onlyDate,
                                        ),
                                      );
                                    } else if (getripple == false) {
                                      ref.read(
                                        clockOutProvider(
                                          timeFormat,
                                          locationInfo.address,
                                          "Clocked out from: ${locationInfo.address}",
                                          onlyDate,
                                        ),
                                      );
                                      timer.stopClockIn();
                                    }
                                  } catch (e) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Error getting location: ${e.toString()}',
                                        ),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                  }
                                },
                                child: Container(
                                  height: 200,
                                  width: 200,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 24,
                                    vertical: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.lightBlue,
                                        Colors.purple,
                                        Colors.pink,
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                  child: Icon(
                                    getripple ? Icons.touch_app : Icons.stop,
                                    size: 50,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ).fadeInUp(from: 150),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                getclockin.when(
                  data: (data) {
                    if (data.data.isEmpty) {
                      return Center(
                        child: Container(
                          color: Colors.transparent,
                          child: Lottie.asset(
                            'lib/Assets/Lottie/nodata3.json',
                            height: MediaQuery.of(context).size.height / 4,
                            repeat: true,
                            reverse: false,
                            animate: true,
                          ),
                        ),
                      );
                    } else {
                      return Expanded(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final screenWidth = constraints.maxWidth;
                            final screenHeight = constraints.maxHeight;
                            final isSmallScreen = screenWidth < 600;

                            return SizedBox(
                              height: screenHeight / 3.5,
                              child: ListView.builder(
                                shrinkWrap: true,
                                itemCount: data.data.length,
                                itemBuilder: (context, index) {
                                  final itemHeight =
                                      isSmallScreen ? 70.0 : 90.0;
                                  final fontSize = isSmallScreen ? 14.0 : 18.0;
                                  final iconSize = isSmallScreen ? 20.0 : 26.0;

                                  return Container(
                                    height: itemHeight,
                                    margin: EdgeInsets.symmetric(
                                      horizontal: screenWidth * 0.03,
                                      vertical: screenHeight * 0.05,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Colors.deepPurpleAccent,
                                          blurRadius: 2,
                                        ),
                                        BoxShadow(
                                          color: Colors.white,
                                          blurRadius: 2,
                                        ),
                                      ],
                                      gradient: const LinearGradient(
                                        colors: [
                                          Colors.indigoAccent,
                                          Colors.deepPurpleAccent,
                                          Colors.indigoAccent,
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Container(
                                          width: screenWidth * 0.02,
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(10),
                                              bottomLeft: Radius.circular(10),
                                            ),
                                            color: Colors.deepPurple,
                                          ),
                                        ),
                                        SizedBox(width: screenWidth * 0.02),
                                        Expanded(
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Center(
                                                child: TextAnimator(
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                  incomingEffect:
                                                      WidgetTransitionEffects.incomingScaleDown(),
                                                  atRestEffect:
                                                      WidgetRestingEffects.pulse(),
                                                  outgoingEffect:
                                                      WidgetTransitionEffects.outgoingScaleUp(),
                                                  DateFormat(
                                                    'EEEE MMMM yyyy',
                                                  ).format(DateTime.now()),
                                                ),
                                              ),
                                              SizedBox(
                                                height: screenHeight * 0.005,
                                              ),
                                              Expanded(
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Expanded(
                                                      child: Row(
                                                        children: [
                                                          Icon(
                                                            Icons.check_circle,
                                                            color: Colors.green,
                                                            size: iconSize,
                                                          ),
                                                          SizedBox(width: 4),
                                                          Text(
                                                            "Time-In ${data.data[index].time_in}",
                                                            style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize:
                                                                  fontSize,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: screenWidth * 0.05,
                                                    ),
                                                    Expanded(
                                                      child: Row(
                                                        children: [
                                                          Icon(
                                                            Icons.exit_to_app,
                                                            color: Colors.red,
                                                            size: iconSize,
                                                          ),
                                                          SizedBox(width: 4),
                                                          Text(
                                                            "Time-Out ${data.data[index].time_out}",
                                                            style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize:
                                                                  fontSize,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(
                                                height: screenHeight * 0.005,
                                              ),
                                              Expanded(
                                                flex: 1,
                                                child: Align(
                                                  child: Container(
                                                    height: 3,
                                                    width: screenWidth * 0.7,
                                                    decoration:
                                                        const BoxDecoration(
                                                          boxShadow: [
                                                            BoxShadow(
                                                              color: Color(
                                                                0xFF9B5DE5,
                                                              ),
                                                              blurRadius: 2.0,
                                                              spreadRadius:
                                                                  -5.0,
                                                              offset: Offset(
                                                                0.0,
                                                                8.0,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                    child: WaveWidget(
                                                      config: CustomConfig(
                                                        colors: [
                                                          Colors.orangeAccent,
                                                          Colors
                                                              .lightBlueAccent,
                                                        ],
                                                        durations: [5000, 4000],
                                                        heightPercentages: [
                                                          0.65,
                                                          0.66,
                                                        ],
                                                      ),
                                                      backgroundColor: Color(
                                                        0xFFF15BB5,
                                                      ),
                                                      size: const Size(
                                                        double.infinity,
                                                        double.infinity,
                                                      ),
                                                      waveAmplitude: -1,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ).fadeInUp(from: 250);
                                },
                              ),
                            );
                          },
                        ),
                      );
                    }
                  },
                  error: (Object error, StackTrace stackTrace) {
                    return Center(
                      child: Container(
                        color: Colors.transparent,
                        child: Lottie.asset(
                          'lib/Assets/Lottie/nodata3.json',
                          height: MediaQuery.of(context).size.height / 4,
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
      ),
    );
  }
}

String getGreeting() {
  final hour = DateTime.now().hour;

  if (hour < 12) {
    return 'Good Morning 🌅';
  } else if (hour < 17) {
    return 'Good Afternoon ☀️';
  } else if (hour < 20) {
    return 'Good Evening 🌇';
  } else {
    return 'Good Night 🌙';
  }
}
