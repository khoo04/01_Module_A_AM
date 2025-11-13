import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:module_a_am/controllers/economy_controller.dart';
import 'package:module_a_am/pages/economy_details.dart';

class EconomyPage extends StatefulWidget {
  const EconomyPage({super.key});

  @override
  State<EconomyPage> createState() => _EconomyPageState();
}

class _EconomyPageState extends State<EconomyPage> {
  late final EconomyController controller = EconomyController.to;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Column(
          children: [
            Row(
              spacing: 8.0,
              children: [
                Expanded(
                  child: Text(
                    "Country",
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).colorScheme.onSurface),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  width: 60,
                  child: Text.rich(
                    const TextSpan(text: "GDP\n", children: [
                      TextSpan(
                          text: "(USBD Bin)", style: TextStyle(fontSize: 8))
                    ]),
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).colorScheme.onSurface),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  width: 60,
                  child: Text.rich(
                    const TextSpan(text: "Growth\n", children: [
                      TextSpan(text: "(%)", style: TextStyle(fontSize: 8))
                    ]),
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).colorScheme.onSurface),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  width: 60,
                  child: Text.rich(
                    const TextSpan(text: "Trade Balance\n", children: [
                      TextSpan(text: "(USD)", style: TextStyle(fontSize: 8))
                    ]),
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).colorScheme.onSurface),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...List.generate(controller.economies.length, (index) {
              final data = controller.economies[index];
              return GestureDetector(
                onTap: () {
                  controller.setSelectedCountry(index);
                  Get.to(const EconomyDetails());
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 8.0),
                  padding: const EdgeInsets.fromLTRB(16, 16, 0, 16),
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.0),
                    color: Theme.of(context).colorScheme.surface,
                  ),
                  child: Row(spacing: 8.0, children: [
                    Expanded(
                      child: Row(
                        spacing: 16.0,
                        children: [
                          Image.asset(
                            data.flag,
                            width: 60,
                            height: 35,
                            fit: BoxFit.fitWidth,
                          ),
                          Expanded(
                            child: Text(
                              data.country,
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w300,
                                  color:
                                      Theme.of(context).colorScheme.onSurface),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 60,
                      child: Text(
                        data.gdpUSDBN.toString(),
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w300,
                            color: Theme.of(context).colorScheme.onSurface),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(
                      width: 60,
                      child: Text(
                        data.growthPCT.toString(),
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w300,
                            color: Theme.of(context).colorScheme.onSurface),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(
                      width: 60,
                      child: Text(
                        data.tradeBalanceUSDBn.toString(),
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w300,
                            color: Theme.of(context).colorScheme.onSurface),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ]),
                ),
              );
            })
          ],
        ),
      ),
    );
  }
}
