import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:module_a_am/controllers/theme_controller.dart';
import 'package:module_a_am/pages/economy_page.dart';
import 'package:module_a_am/pages/history_page.dart';
import 'package:module_a_am/pages/news_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late final _tabController = TabController(length: 3, vsync: this);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Stack(
              children: [
                Image.asset("assets/media/bg2.png"),
                Positioned.fill(
                  child: Center(
                    child: Image.asset(
                      "assets/media/as logo.png",
                      width: 200,
                      height: 200,
                      color: Colors.white,
                      colorBlendMode: BlendMode.srcIn,
                    ),
                  ),
                ),
                Positioned(
                  right: 8,
                  top: 8,
                  child: IconButton(
                    onPressed: () {
                      Get.bottomSheet(Builder(builder: (context) {
                        return ClipRRect(
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(
                                12.0,
                              ),
                              topRight: Radius.circular(12.0)),
                          child: Obx(
                            () => Container(
                              width: double.infinity,
                              height: 150,
                              padding: const EdgeInsets.all(16.0),
                              color: ThemeController.to.mode.value ==
                                      ThemeMode.dark
                                  ? Colors.black
                                  : Colors.white,
                              child: Column(
                                spacing: 16.0,
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Settings",
                                    style: TextStyle(
                                      color: ThemeController.to.mode.value ==
                                              ThemeMode.dark
                                          ? Colors.white
                                          : Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Dark Mode",
                                        style: TextStyle(
                                          color:
                                              ThemeController.to.mode.value ==
                                                      ThemeMode.dark
                                                  ? Colors.white
                                                  : Colors.black,
                                          fontWeight: FontWeight.w300,
                                          fontSize: 14,
                                        ),
                                      ),
                                      Obx(
                                        () => Switch(
                                          activeTrackColor: Colors.green,
                                          value:
                                              ThemeController.to.mode.value ==
                                                  ThemeMode.dark,
                                          onChanged: (value) async {
                                            final currentTheme =
                                                await ThemeController.to
                                                    .switchTheme();
                                            Get.changeThemeMode(currentTheme);
                                          },
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        );
                      }));
                    },
                    icon: const Icon(
                      Icons.settings,
                      color: Colors.white,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: TabBar(
                    dividerColor: Colors.transparent,
                    controller: _tabController,
                    labelPadding: const EdgeInsets.all(16.0),
                    unselectedLabelColor:
                        Theme.of(context).colorScheme.onPrimary,
                    labelColor: Theme.of(context).colorScheme.onPrimary,
                    indicatorColor: Theme.of(context).colorScheme.onPrimary,
                    tabs: const [
                      Text("News"),
                      Text("Countries"),
                      Text("History"),
                    ],
                  ),
                ),
              ],
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: const [
                  NewsPage(),
                  EconomyPage(),
                  HistoryPage(),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
