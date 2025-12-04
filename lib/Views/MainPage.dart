import 'package:attendance/State/Home.dart';
import 'package:attendance/Views/pages.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MainPage
    extends
        StatefulWidget {
  const MainPage({
    super.key,
  });

  @override
  State<
    MainPage
  >
  createState() =>
      _MainPageState();
}

class _MainPageState
    extends
        State<
          MainPage
        > {
  @override
  Widget build(
    BuildContext context,
  ) {
    final home = Provider.of<
      HomeController
    >(
      context,
    );
    home.getIntro();
    return MaterialApp(
      home:
          Pages(),
    );
  }
}
