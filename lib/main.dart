import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:module_a_am/controllers/economy_controller.dart';
import 'package:module_a_am/controllers/history_controller.dart';
import 'package:module_a_am/controllers/news_controller.dart';
import 'package:module_a_am/controllers/theme_controller.dart';
import 'package:module_a_am/pages/home_page.dart';
import 'package:module_a_am/theme/app_theme.dart';

void main() {
  Get.put(NewsController());
  Get.put(ThemeController());
  Get.put(HistoryController());
  Get.put(EconomyController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'ASEAN Summit News Hub',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      darkTheme: AppTheme.dark,
      theme: AppTheme.light,
      home: const HomePage(),
    );
  }
}
