import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  static ThemeController get to => Get.find();

  final mode = ThemeMode.light.obs;

  @override
  void onInit() {
    loadTheme();
    super.onInit();
  }

  @override
  void onClose() {
    saveTheme();
    super.onClose();
  }

  Future<void> loadTheme() async {
    final instance = await SharedPreferences.getInstance();

    final value = instance.getString('theme');

    if (value != null) {
      mode.value =
          value == ThemeMode.light.name ? ThemeMode.light : ThemeMode.dark;
    }
  }

  Future<void> saveTheme() async {
    final instance = await SharedPreferences.getInstance();

    await instance.setString('theme', mode.value.name);
  }

  Future<ThemeMode> switchTheme() async {
    if (mode.value == ThemeMode.light) {
      mode.value = ThemeMode.dark;
    } else {
      mode.value = ThemeMode.light;
    }
    return mode.value;
  }
}
