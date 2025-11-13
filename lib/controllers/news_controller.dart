import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:module_a_am/models/news_model.dart';

class NewsController extends GetxController {
  static NewsController get to => Get.find();

  final isLoading = true.obs;
  final news = <NewsModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadNews();
  }

  Future<void> loadNews() async {
    final source = await rootBundle.loadString("assets/data/news.json");

    final json = jsonDecode(source);

    final data = json['articles'] as List;

    final loadedNews = data.map((e) => NewsModel.fromJson(e)).toList();

    news.assignAll(loadedNews);
    isLoading.value = false;
  }
}
