

import 'package:flutter/foundation.dart';

class PagesController extends ChangeNotifier{
  int num = 0;
  int get index => num;
  

  void changeIndex(int ind){
    num = ind;
    notifyListeners();
  }


}