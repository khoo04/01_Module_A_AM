import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:module_a_am/controllers/economy_controller.dart';
import 'package:module_a_am/models/news_model.dart';

class EconomyDetails extends StatefulWidget {
  const EconomyDetails({super.key});

  @override
  State<EconomyDetails> createState() => _EconomyDetailsState();
}

class _EconomyDetailsState extends State<EconomyDetails> {
  final EconomyController controller = EconomyController.to;

  int _currentPage = 0;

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
                "Countries",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.surface,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        body: Obx(() {
          return SingleChildScrollView(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 8, 0, 8),
                    child: Row(
                      spacing: 24.0,
                      children: [
                        Image.asset(
                          controller.selected.value!.flag,
                          width: 150,
                        ),
                        Text(
                          controller.selected.value!.country.toUpperCase(),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 24,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(
                    color: Theme.of(context).colorScheme.surface,
                  ),
                  Text(
                    "Key Figures",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    height: 200,
                    child: GridView.count(
                      physics: const NeverScrollableScrollPhysics(),
                      childAspectRatio: 2 / 1,
                      mainAxisSpacing: 8.0,
                      crossAxisSpacing: 8.0,
                      crossAxisCount: 2,
                      children: [
                        Container(
                          color: Colors.red,
                        ),
                        Container(
                          color: Colors.red,
                        ),
                        Container(
                          color: Colors.red,
                        ),
                        Container(
                          color: Colors.red,
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Economic Chart",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  SizedBox(
                    height: 200,
                    width: double.infinity,
                    child: PageView.builder(
                      itemBuilder: (context, index) {
                        return Placeholder();
                      },
                      itemCount: 3,
                      onPageChanged: (value) {
                        setState(() {
                          _currentPage = value;
                        });
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 8, 0, 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 4.0,
                      children: List.generate(3, (index) {
                        if (_currentPage == index) {
                          return const CircleAvatar(
                            radius: 5,
                          );
                        }
                        return const CircleAvatar(
                          radius: 5,
                          child: CircleAvatar(
                            radius: 4,
                            backgroundColor: Colors.white,
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Key Figures",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                        color: Colors.yellow,
                        borderRadius: BorderRadius.circular(16.0)),
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "Placeholder",
                      style: TextStyle(
                        fontWeight: FontWeight.normal,
                        fontSize: 12,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }));
  }
}
