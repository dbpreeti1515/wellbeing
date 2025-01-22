import 'dart:developer';

import 'package:financial_wellbeing/features/home_screen/views/screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';
import 'package:showcaseview/showcaseview.dart';

import '../../../../core/constant/app_colors.dart';
import '../../../navigation%20menu/view/widget/bottom_nav_bar_item.dart';

// class NavigationMenu extends StatelessWidget {
//   const NavigationMenu({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.sizeOf(context).width;
//     final height = MediaQuery.sizeOf(context).height;
//
//     return Container(
//       decoration: BoxDecoration(
//         color: AppColor.secondary,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black
//                 .withOpacity(0.05), // Adjust shadow color and opacity as needed
//             spreadRadius: 1,
//             blurRadius: 1,
//             offset: const Offset(0, -1.5), // Position the shadow above the bar
//           ),
//         ],
//       ),
//       child: BottomAppBar(
//         shape: const AutomaticNotchedShape(
//           RoundedRectangleBorder(
//             borderRadius: BorderRadius.vertical(
//               top: Radius.circular(30),
//             ),
//           ),
//           RoundedRectangleBorder(
//             borderRadius: BorderRadius.all(Radius.circular(100)),
//           ),
//         ),
//         padding: EdgeInsets.only(
//           top: height * 0.02,
//         ),
//         height: height * 0.1,
//         notchMargin: 8,
//         color: Colors
//             .transparent, // Make the BottomAppBar color transparent to avoid hiding the shadow
//         child: const Row(
//           children: [
//             Expanded(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   BottomNavBarItem(index: 0),
//                   BottomNavBarItem(index: 1),
//                   BottomNavBarItem(index: 2),
//                   BottomNavBarItem(index: 3),
//                 ],
//               ),
//             ),
//             // Space for Search Icon
//           ],
//         ),
//       ),
//     );
//   }
// }
final deviceStorage = GetStorage();
final GlobalKey secondShowcaseKey = GlobalKey();
final GlobalKey thirdShowcaseKey = GlobalKey();
bool isFirstTime = deviceStorage.read("isFirstTime") == true ? true : false;
// bool isFirstTime = true;
class NavigationMenu extends StatefulWidget {
  const NavigationMenu({super.key});

  @override
  State<NavigationMenu> createState() => _NavigationMenuState();
}

class _NavigationMenuState extends State<NavigationMenu> {

  final deviceStorage = GetStorage();

  bool isShowcaseStarted = false; // Track if showcase has already started

  @override
  Widget build(BuildContext context) {


    return ShowCaseWidget(
      builder:
      (context) {
        // isFirstTime = deviceStorage.read("isFirstTime") == true ? true : false;
        // deviceStorage.read("isFirstTime") == true ? isFirstTime = true : isFirstTime = false ;

   // print('------------------------------$isFirstTime');
   // print(deviceStorage.read("isFirstTime"));

   //Trigger showcase only once

          if (!isShowcaseStarted) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Future.delayed(const Duration(milliseconds: 100), () {
                ShowCaseWidget.of(context).startShowCase([
                  secondShowcaseKey,
                  thirdShowcaseKey,
                ]);
                isShowcaseStarted = true; // Mark showcase as started
              });
            });
          }

          return Container(
            decoration: BoxDecoration(
              color: AppColor.secondary,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  spreadRadius: 1,
                  blurRadius: 1,
                  offset: const Offset(0, -1.5),
                ),
              ],
            ),
            child: BottomAppBar(
              shape: const AutomaticNotchedShape(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(30),
                  ),
                ),
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(100)),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        const BottomNavBarItem(index: 0),
                        BottomNavBarItem(index: 1, showcaseKey: secondShowcaseKey,),
                        BottomNavBarItem(index: 2, showcaseKey: thirdShowcaseKey),
                        const BottomNavBarItem(index: 3),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },

    );
  }
}



