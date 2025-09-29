import 'package:counter_app/colors.dart';
import 'package:counter_app/controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CounterController>();
    controller.limitController.text = controller.restrat.value.toString();
    final theme = Get.find<AppColors>();
    return Obx(
      () => Scaffold(
        backgroundColor: theme.backGroundColor.value,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Counter App",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: theme.foregroundColor.value,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          theme.isDarkTheme.value = !theme.isDarkTheme.value;
                          if (theme.isDarkTheme.value) {
                            theme.makeDarkTheme();
                          } else {
                            theme.makeLightTheme();
                          }
                        },
                        icon: Icon(
                          theme.isDarkTheme.value
                              ? Icons.light_mode
                              : Icons.dark_mode,
                          color: theme.foregroundColor.value,
                        ),
                      ),
                    ],
                  ),
                  ListTile(
                    title: Text(
                      "Limit",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: theme.foregroundColor.value,
                      ),
                    ),
                    subtitle: Text(
                      "Set a limit for the counter",
                      style: TextStyle(
                        fontSize: 12,
                        color: theme.foregroundColor.value,
                      ),
                    ),

                    trailing: SizedBox(
                      width: 100,
                      child: TextField(
                        textAlign: TextAlign.center,
                        controller: controller.limitController,
                        keyboardType: TextInputType.number,

                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                        ),
                        onSubmitted: (value) {
                          if (value.isNotEmpty) {
                            controller.restrat.value = int.parse(value);
                          }
                        },
                      ),
                    ),
                  ),

                  ListTile(
                    leading: Obx(
                      () => Switch(
                        value: controller.autoIncrement.value,
                        onChanged: (value) {
                          controller.autoIncrement.value = value;
                          if (value) {
                            controller.startTimer();
                          } else {
                            controller.stopTimer();
                          }
                        },
                        activeThumbColor: Colors.green,
                        inactiveThumbColor: Colors.red,
                      ),
                    ),
                    title: Text(
                      "Auto Increase",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: theme.foregroundColor.value,
                      ),
                    ),
                    subtitle: Text(
                      "set time for auto increase (seconds)",
                      style: TextStyle(
                        fontSize: 12,
                        color: theme.foregroundColor.value,
                      ),
                    ),

                    trailing: SizedBox(
                      width: 100,
                      child: TextField(
                        textAlign: TextAlign.center,
                        controller: controller.timerController,
                        keyboardType: TextInputType.number,

                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                        ),
                        onSubmitted: (value) {
                          if (value.isNotEmpty) {
                            controller.timerValue.value = int.parse(value);
                          }
                        },
                      ),
                    ),
                  ),

                  GestureDetector(
                    onTap: () => controller.increment(),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 30.0),
                      child: Center(
                        child: Obx(
                          () => Text(
                            controller.count.value.toString(),
                            style: TextStyle(
                              fontSize: 150,
                              fontWeight: FontWeight.bold,
                              color: theme.foregroundColor.value,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Tap on the number to increment",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  SizedBox(height: 50),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Button(
                            theme: theme,
                            onPressed: () {
                              controller.decrement();
                            },
                            child: Icon(
                              Icons.minimize,
                              color: theme.foregroundColor.value,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 5,
                          child: Button(
                            theme: theme,
                            onPressed: () {
                              controller.reset();
                            },
                            child: Text(
                              "Reset",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: theme.foregroundColor.value,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class Button extends StatelessWidget {
  const Button({
    super.key,
    required this.theme,
    required this.onPressed,
    required this.child,
  });

  final AppColors theme;
  final VoidCallback onPressed;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: InkWell(
        onTap: onPressed,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: theme.backGroundColor.value,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: theme.foregroundColor.value),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}
