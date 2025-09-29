import 'package:counter_app/colors.dart';
import 'package:counter_app/controller.dart';
import 'package:counter_app/home_page.dart';
import 'package:counter_app/splashpage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AppColors());
    Get.put(CounterController());
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Splashpage(),
    );
  }
}
