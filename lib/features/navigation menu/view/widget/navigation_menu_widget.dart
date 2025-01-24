import 'dart:developer';

import 'package:financial_wellbeing/features/home_screen/views/screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';
import 'package:showcaseview/showcaseview.dart';

import '../../../../core/constant/app_colors.dart';
import '../../../navigation%20menu/view/widget/bottom_nav_bar_item.dart';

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



