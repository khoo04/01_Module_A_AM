import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'package:module_a_am/models/history_model.dart';

class HistoryController extends GetxController {
  static HistoryController get to => Get.find();

  final isLoading = true.obs;
  final histories = <HistoryModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadHistories();
  }

  Future<void> loadHistories() async {
    final source = await rootBundle.loadString("assets/data/history.json");

    final json = jsonDecode(source);

    final data = json['timeline'] as List;

    final loadedHistory = data.map((e) => HistoryModel.fromJson(e)).toList();

    histories.assignAll(loadedHistory);
    isLoading.value = false;
  }
}
