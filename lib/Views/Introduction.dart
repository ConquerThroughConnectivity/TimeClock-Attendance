import 'package:attendance/Utilities/SharedPref.dart';
import 'package:attendance/Views/Auth/View/Auth.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

class Introduction
    extends
        StatelessWidget {
  const Introduction({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return IntroductionScreen(
      pages: [
        PageViewModel(
          title:
              'Prioritize Daily Tasks',
          image: Padding(
            padding: EdgeInsets.only(
              top:
                  30,
            ),
            child: Image.asset(
              "lib/Assets/Image/time_management1.png",
            ),
          ),
          bodyWidget: Column(
            children: [
              SizedBox(
                height:
                    50,
              ),
              Text(
                "Identify and complete your top 3 priorities each day.",
                style: TextStyle(
                  color:
                      Colors.black,
                  fontSize:
                      18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
              SizedBox(
                height:
                    20,
              ),
              Text(
                "Spend 10 minutes each evening planning the next day.",
                style: TextStyle(
                  color:
                      Colors.black,
                  fontSize:
                      18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
              SizedBox(
                height:
                    20,
              ),
              Text(
                "Spend 15 minutes every Sunday reviewing how you used your time and adjust for the next week.",
                style: TextStyle(
                  color:
                      Colors.black,
                  fontSize:
                      18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        PageViewModel(
          title:
              'Track Time Spent',
          image: Padding(
            padding: EdgeInsets.only(
              top:
                  30,
            ),
            child: Image.asset(
              "lib/Assets/Image/time_management2.png",
            ),
          ),
          bodyWidget: Column(
            children: [
              SizedBox(
                height:
                    50,
              ),
              Text(
                "Decline at least one low-priority request this week to protect your time.",
                style: TextStyle(
                  color:
                      Colors.black,
                  fontSize:
                      18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
              SizedBox(
                height:
                    20,
              ),
              Text(
                "Set a specific time to stop working each day and stick to it.",
                style: TextStyle(
                  color:
                      Colors.black,
                  fontSize:
                      18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
              SizedBox(
                height:
                    20,
              ),
              Text(
                "Leave 10–15 minute breaks between major tasks to rest and reset.",
                style: TextStyle(
                  color:
                      Colors.black,
                  fontSize:
                      18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        PageViewModel(
          title:
              'Stick to a Daily Schedule',
          image: Padding(
            padding: EdgeInsets.only(
              top:
                  30,
            ),
            child: Image.asset(
              "lib/Assets/Image/time_management3.png",
            ),
          ),
          bodyWidget: Column(
            children: [
              SizedBox(
                height:
                    50,
              ),
              Text(
                "Follow a set morning and work routine for at least 5 days a week.",
                style: TextStyle(
                  color:
                      Colors.black,
                  fontSize:
                      18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
              SizedBox(
                height:
                    20,
              ),
              Text(
                "Log your time for one full week to identify where it’s being wasted.",
                style: TextStyle(
                  color:
                      Colors.black,
                  fontSize:
                      18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
              SizedBox(
                height:
                    20,
              ),
              Text(
                "Assign a time limit to each task (e.g., 30 minutes) and complete it within the limit.",
                style: TextStyle(
                  color:
                      Colors.black,
                  fontSize:
                      18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        PageViewModel(
          title:
              'Set Time Limits for Tasks',
          image: Padding(
            padding: EdgeInsets.only(
              top:
                  30,
            ),
            child: Image.asset(
              "lib/Assets/Image/time_management4.png",
            ),
          ),
          bodyWidget: Column(
            children: [
              SizedBox(
                height:
                    50,
              ),
              Text(
                "Assign specific durations for tasks to avoid perfectionism and procrastination.",
                style: TextStyle(
                  color:
                      Colors.black,
                  fontSize:
                      18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
              SizedBox(
                height:
                    20,
              ),
              Text(
                "Schedule short breaks between work sessions to recharge and maintain focus.",
                style: TextStyle(
                  color:
                      Colors.black,
                  fontSize:
                      18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
              SizedBox(
                height:
                    20,
              ),
              Text(
                "Learn to decline or delegate tasks that don’t align with your top priorities.",
                style: TextStyle(
                  color:
                      Colors.black,
                  fontSize:
                      18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],

      showSkipButton:
          true,
      skip: const Text(
        "Skip",
      ),
      next: const Text(
        "Next",
      ),
      done: const Text(
        "Done",
      ),

      onDone: () {
        SharedPrefService.setBool(
          "isLogin",
          false,
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder:
                (
                  context,
                ) =>
                    Auth(),
          ),
        );
      },

      baseBtnStyle: TextButton.styleFrom(
        backgroundColor:
            Colors.grey.shade200,
      ),
      skipStyle: TextButton.styleFrom(
        foregroundColor:
            Colors.red,
      ),
      doneStyle: TextButton.styleFrom(
        foregroundColor:
            Colors.green,
      ),
      nextStyle: TextButton.styleFrom(
        foregroundColor:
            Colors.blue,
      ),
    );
  }
}
