import 'dart:async';

import 'package:flutter/material.dart';

class TimeCounter extends ChangeNotifier {
  Timer? timer;
  dynamic time = 0;
  bool playing = false;
  dynamic workedTime = 1800;
  
 void startTimer(
  ) {
    debugPrint("time start");
    playing = true;
    // time = time + 1;
    timer?.cancel();
    notifyListeners();
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      // time = time + 1;
      workedTime = workedTime - 1;
      notifyListeners();
    });
  }

}