import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

enum theme { light, dark }

class AppColors extends GetxController {
  Rx<bool> isDarkTheme = false.obs;
  final backGroundColor = Colors.white.obs;
  final foregroundColor = Colors.black.obs;

  void makeDarkTheme() {
    backGroundColor.value = Colors.black;
    foregroundColor.value = Colors.white;
  }

  void makeLightTheme() {
    backGroundColor.value = Colors.white;
    foregroundColor.value = Colors.black;
  }
}
