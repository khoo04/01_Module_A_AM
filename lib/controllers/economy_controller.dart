import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:module_a_am/models/economy_model.dart';

class EconomyController extends GetxController {
  static EconomyController get to => Get.find();

  final isLoading = true.obs;
  final economies = <EconomyModel>[].obs;

  final selected = Rx<EconomyModel?>(null);

  @override
  void onInit() {
    super.onInit();
    loadEconomy();
  }

  Future<void> loadEconomy() async {
    final source = await rootBundle.loadString("assets/data/economy.json");

    final json = jsonDecode(source);

    final data = json['rows'] as List;

    final loadedEconomy = data.map((e) => EconomyModel.fromJson(e)).toList();

    economies.assignAll(loadedEconomy);
    isLoading.value = false;
  }

  Future<void> loadEconomyDetails() async {
    
  }

  void setSelectedCountry(int index) {
    selected.value = economies[index];
  }
}
