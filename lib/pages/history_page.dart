import 'dart:math';

import 'package:flutter/material.dart';
import 'package:module_a_am/controllers/history_controller.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  late final HistoryController controller = HistoryController.to;
  final itemCount = 10;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView.builder(
        itemBuilder: (context, index) {
          final data = controller.histories[index];
          return IntrinsicHeight(
            child: Row(
              spacing: 8.0,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 11,
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      child: CircleAvatar(
                        radius: 10,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          backgroundColor:
                              Theme.of(context).colorScheme.primary,
                          radius: 7,
                        ),
                      ),
                    ),
                    index != (itemCount - 1)
                        ? Container(
                            width: 3,
                            height: 80,
                            color: Theme.of(context).colorScheme.primary,
                          )
                        : const SizedBox.shrink(),
                  ],
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${data.title} (${data.year}):",
                        style: TextStyle(
                          color: Theme.of(context)
                              .colorScheme
                              .onPrimaryFixedVariant,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        data.description,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                          fontWeight: FontWeight.w300,
                          fontSize: 14,
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          );
        },
        itemCount: 10,
      ),
    ));
  }
}
