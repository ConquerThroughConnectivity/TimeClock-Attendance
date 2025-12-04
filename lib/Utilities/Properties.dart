import 'package:flutter/cupertino.dart';

class Properties {
  TextStyle textFont(Color color, double fontsize) {
    return TextStyle(
      fontSize: fontsize,
      fontWeight: FontWeight.w200,
      fontStyle: FontStyle.normal,
      color: color
    );
  }
}
