import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class CounterController extends GetxController {
  TextEditingController limitController = TextEditingController();
  TextEditingController timerController = TextEditingController();
  Rx<int> restrat = 100.obs;
  Rx<int> timerValue = 1.obs;
  Rx<int> count = 0.obs;
  Rx<bool> autoIncrement = false.obs;
  Timer? timer;

  void startTimer() {
    timer = Timer.periodic(Duration(seconds: timerValue.value), (timer) {
      if (autoIncrement.value) {
        increment();
      }
    });
  }

  void stopTimer() {
    timer?.cancel();
  }

  void increment() {
    if (count.value < restrat.value) {
      count.value++;
      HapticFeedback.mediumImpact();
    } else {
      count.value = 0;
    }
  }

  void decrement() {
    if (count.value > 0) {
      count.value--;
    }
  }

  void reset() {
    count.value = 0;
  }
}
