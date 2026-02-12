import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

class SessionPulseController extends ChangeNotifier {
  Stream<String> get therapistMessages =>
      Stream.periodic(Duration(seconds: 20), (i) {
        if (status == 'in-progress') {
          countdownTimer();
        }

        return "Therapist: Remember your breathing exercises! (#${i + 1})";
      }).asBroadcastStream();

  var status = 'in-progress';

  var statusList = ['in-progress', 'completed', 'upcoming'];

  String timeRemaining = "0";

  void countdownTimer() {
    int seconds = 20;
    Timer.periodic(Duration(seconds: 1), (timer) {
      if (seconds == 0) {
        status = statusList[Random().nextInt(statusList.length)];

        timer.cancel();
      } else {
        seconds--;
        timeRemaining = seconds.toString();
      }

      notifyListeners();
    });
  }
}

final sessionPulseProvider = ChangeNotifierProvider(
  (ref) => SessionPulseController(),
);
