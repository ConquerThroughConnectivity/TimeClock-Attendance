import 'dart:async';
import 'dart:core';

import 'package:attendance/Services/Service.dart';

// import 'package:background_fetch/background_fetch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeController extends ChangeNotifier {
  final ValueNotifier<String> _timeNotifier = ValueNotifier<String>('01:00');
  late Timer _timer;
  int _seconds = 60;

  List<String> items = [];

  PageController pageController1 = PageController(
    initialPage: 0,
    keepPage: true,
  );

  setList() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList('list', items);
  }

  getList() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.getStringList('list');
  }

  int time = 28800;
  int get total => time;
  var bool = true;
  var ripple = true;
  var isIntro = false;

  isLogin() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isLogin') ?? false;
  }

  login() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.setBool('isLogin', true);
  }

  getIntro() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('introduction') ?? false;
  }

  introductionFalse() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setBool("introduction", false);
  }

  introductionTrue(BuildContext context) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setBool("introduction", true);
  }

  changeRipple() {
    if (ripple) {
      ripple = false;
      notifyListeners();
    } else {
      ripple = true;
      notifyListeners();
    }
  }

  theService() {
    if (bool) {
      startService();
      items.addAll(['6:00']);
      bool = false;
      notifyListeners();
    } else {
      FlutterForegroundTask.stopService();
      bool = true;
      notifyListeners();
    }
  }

  changedBool() {
    bool = true;
    notifyListeners();
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (time > 0) {
        time--;
        notifyListeners();
      } else {
        _timer.cancel();
      }
    });
    notifyListeners();
  }
}
