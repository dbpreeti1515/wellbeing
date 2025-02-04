import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:showcaseview/showcaseview.dart';

import '../../../../core/constant/app_colors.dart';
import '../../../home_screen/views/screen/home_screen.dart';
import '../../controller/navigation_menu_controller.dart';
import 'bottom_nav_bar_item.dart';

final deviceStorage = GetStorage();
bool hasShowcaseStarted = false;

// Global Keys for Bottom Navigation Showcase
final GlobalKey bottomNavKey1 = GlobalKey(debugLabel: "BottomNav_Home");
final GlobalKey bottomNavKey2 = GlobalKey(debugLabel: "BottomNav_Products");
final GlobalKey bottomNavKey3 = GlobalKey(debugLabel: "BottomNav_Equity");


//
// class NavigationMenu extends StatefulWidget {
//
//   const NavigationMenu({super.key, this.initialTabIndex});
//   final int? initialTabIndex;
//   @override
//   State<NavigationMenu> createState() => _NavigationMenuState();
// }
//
//
// class _NavigationMenuState extends State<NavigationMenu> {
//
//  // final controller = NavigationMenuController.instance;
//
//   int _currentIndex = 0;
//   bool isShowcaseStarted = false; // Prevent multiple showcase triggers
//
//   @override
//   void initState() {
//     super.initState();
//
//     // ✅ Wait until widget is built before starting showcase
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (!isShowcaseStarted) {
//         ShowCaseWidget.of(context).startShowCase([
//           homeKey1,
//           homeKey2,
//         ]);
//
//         // ✅ Start Bottom Navigation Showcase **AFTER** Home showcase is completed
//         Future.delayed(Duration(seconds: 4), () {
//           ShowCaseWidget.of(context)?.startShowCase([
//             bottomNavKey2,
//             bottomNavKey3,
//           ]);
//         });
//
//         isShowcaseStarted = true; // Mark showcase as started
//       }
//     });
//   }
//
//   void _onTabTapped(int index) {
//     setState(() {
//       _currentIndex = index;
//     });
//
//     log("Tab $index clicked!");
//   }
//
//   @override
//   Widget build(BuildContext context) {
// final controller = Get.put(NavigationMenuController(preferredIndex: widget.initialTabIndex));
// controller.updateTabIndex(widget.initialTabIndex ?? 0);
//     return Scaffold(
//       body: PageView(
//         physics: const NeverScrollableScrollPhysics(), // Disable swiping
//         controller: controller.pageController,
//         onPageChanged: controller.onPageChanged,
//         children: controller.pages,
//       ), // ✅ Show only active screen
//       bottomNavigationBar: ShowCaseWidget(builder: (context) => Container(
//         color: Colors.black,
//         padding: EdgeInsets.symmetric(vertical: 10),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: [
//             BottomNavBarItem(index: 0, onTap: _onTabTapped),
//             BottomNavBarItem(index: 1, showcaseKey: bottomNavKey2,  onTap: _onTabTapped),
//             BottomNavBarItem(index: 2, showcaseKey: bottomNavKey3, onTap: _onTabTapped),
//             BottomNavBarItem(index: 3,  onTap: _onTabTapped),
//           ],
//         ),
//       ),),
//     );
//   }
// }
class NavigationMenu extends StatefulWidget {
  const NavigationMenu({super.key, this.initialTabIndex});
  final int? initialTabIndex;

  @override
  State<NavigationMenu> createState() => _NavigationMenuState();
}

class _NavigationMenuState extends State<NavigationMenu> {
  int _currentIndex = 0;
  bool isShowcaseStarted = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!isShowcaseStarted) {
        ShowCaseWidget.of(context).startShowCase([
          homeKey1,
          homeKey2,
          homeKey3
        ]);

        // Future.delayed(const Duration(seconds: 4), () {
        //   ShowCaseWidget.of(context).startShowCase([
        //     bottomNavKey2,
        //     bottomNavKey3,
        //   ]);
        // });

        isShowcaseStarted = true;
      }
    });
  }








  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });

    log("Tab $index clicked!");
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationMenuController(preferredIndex: widget.initialTabIndex));
    controller.updateTabIndex(widget.initialTabIndex ?? 0);
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return

          Scaffold(
          body: Column(
            children: [
              Expanded(
                child: PageView(
                  physics: const NeverScrollableScrollPhysics(),
                  controller: controller.pageController,
                  onPageChanged: controller.onPageChanged,
                  children: controller.pages,
                ),
              ),
            ],
          ),
          bottomNavigationBar: Container(
            height: height * 0.12,
            color: AppColor.secondary,
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                BottomNavBarItem(index: 0,  onTap: _onTabTapped),
                BottomNavBarItem(index: 1, showcaseKey: bottomNavKey2,  onTap: _onTabTapped),
                BottomNavBarItem(index: 2, showcaseKey: bottomNavKey3,  onTap: _onTabTapped),
                BottomNavBarItem(index: 3,  onTap: _onTabTapped),
              ],
            ),
          ),


    );


  }
}
