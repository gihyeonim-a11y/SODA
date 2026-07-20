import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

void main() {
  runApp(const SodaBoilerPlate5());
}

class SodaBoilerPlate5 extends StatefulWidget {
  const SodaBoilerPlate5({super.key});

  @override
  State<SodaBoilerPlate5> createState() => _SodaBoilerPlate5State();
}

class _SodaBoilerPlate5State extends State<SodaBoilerPlate5>
    with TickerProviderStateMixin {
  late TabController tabController;
  late PageController controller;
  int currentPageIndex = 0;

  @override
  void initState() {
    super.initState();
    controller = PageController();
    tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    controller.dispose();
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            PageView(
              controller: controller,
              onPageChanged: (value) {
                setState(() {
                  currentPageIndex = value;
                  tabController.index = value;
                });
              },
              children: [
                Container(
                  color: Colors.white,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/sodalogo.jpg',
                        width: 254,
                        height: 270,
                      ),
                      const SizedBox(height: 30),
                      const Text(
                        'Copyright 2023 SODA. All rights reserved.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color.fromRGBO(0, 0, 0, 0.6),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  color: Colors.white,
                  child: Center(
                    child: Image.asset(
                      'assets/soda 1.jpg',
                      width: 276,
                      height: 86,
                    ),
                  ),
                ),
                Container(
                  color: Colors.white,
                  child: Center(
                    child: Image.asset(
                      'assets/soda 2.jpg',
                      width: 276,
                      height: 86,
                    ),
                  ),
                ),
              ],
            ),
            PageIndicator(
              tabController: tabController,
              currentPageIndex: currentPageIndex,
              onUpdateCurrentPageIndex: _updateCurrentPageIndex,
            ),
          ],
        ),
      ),
    );
  }

  void _updateCurrentPageIndex(int index) {
    setState(() {
      currentPageIndex = index;
      tabController.index = index;
    });
    controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }
}

class PageIndicator extends StatelessWidget {
  const PageIndicator({
    super.key,
    required this.tabController,
    required this.currentPageIndex,
    required this.onUpdateCurrentPageIndex,
  });

  final int currentPageIndex;
  final TabController tabController;
  final void Function(int) onUpdateCurrentPageIndex;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          TabPageSelector(
            borderStyle: BorderStyle.none,
            indicatorSize: 7,
            controller: tabController,
            color: Color.fromRGBO(216, 216, 216, 1),
            selectedColor: Color.fromRGBO(24, 41, 73, 1),
          ),
        ],
      ),
    );
  }
}
