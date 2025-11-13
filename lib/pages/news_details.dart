import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:module_a_am/models/news_model.dart';

class NewsDetails extends StatefulWidget {
  final NewsModel newsModel;
  const NewsDetails({super.key, required this.newsModel});

  @override
  State<NewsDetails> createState() => _NewsDetailsState();
}

class _NewsDetailsState extends State<NewsDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Builder(builder: (context) {
          return IconButton(
              onPressed: () => Get.back(),
              icon: Icon(
                Icons.arrow_back,
                color: Theme.of(context).colorScheme.onPrimary,
              ));
        }),
        backgroundColor: Theme.of(context).colorScheme.onPrimaryFixedVariant,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Text(
              "News",
              style: TextStyle(
                color: Theme.of(context).colorScheme.surface,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16)),
            child: Image.asset(
              widget.newsModel.image,
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.newsModel.title,
                    style: TextStyle(
                      color:
                          Theme.of(context).colorScheme.onPrimaryFixedVariant,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.newsModel.summary,
                    style: TextStyle(
                      color:
                          Theme.of(context).colorScheme.onPrimaryFixedVariant,
                      fontWeight: FontWeight.w300,
                      fontSize: 12,
                    ),
                  ),
                  ...List.generate(widget.newsModel.contents.length, (index) {
                    return Text(
                      widget.newsModel.contents[index],
                      style: TextStyle(
                        color:
                            Theme.of(context).colorScheme.onPrimaryFixedVariant,
                        fontWeight: FontWeight.w300,
                        fontSize: 12,
                      ),
                    );
                  })
                ],
              ),
            ),
          ),
          const Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Icon(
                Icons.thumb_up,
                size: 36,
                color: Colors.grey,
              ),
            ),
          )
        ],
      ),
    );
  }
}
