import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:module_a_am/controllers/news_controller.dart';
import 'package:module_a_am/pages/news_details.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (NewsController.to.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          child: ListView.separated(
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final data = NewsController.to.news[index];
              return GestureDetector(
                onTap: () => Get.to(NewsDetails(newsModel: data)),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.0),
                  child: Container(
                    color: Theme.of(context).colorScheme.surface,
                    child: Row(
                      spacing: 8.0,
                      children: [
                        Image.asset(
                          data.image,
                          width: 100,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                        Expanded(
                            child: Padding(
                          padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                data.title,
                                style: TextStyle(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onPrimaryFixedVariant,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                data.summary,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w300,
                                ),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ],
                          ),
                        ))
                      ],
                    ),
                  ),
                ),
              );
            },
            itemCount: NewsController.to.news.length,
          ),
        );
      }),
    );
  }
}
