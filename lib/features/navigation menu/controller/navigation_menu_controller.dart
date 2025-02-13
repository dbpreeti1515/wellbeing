import 'package:financial_wellbeing/features/equity/views/equity_screen.dart';
import 'package:financial_wellbeing/features/equity_details/views/equity_details_screen.dart';
import 'package:financial_wellbeing/features/product/views/screen/product_screen.dart';
import 'package:financial_wellbeing/features/settings/setting_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../home_screen/views/screen/home_screen.dart';
import '../view/screen/navigation_menu_screen.dart';
import '../view/widget/navigation_menu_widget.dart';

bool isFirstTime = deviceStorage.read("isFirstTime") == true ? true : false;

class NavigationMenuController extends GetxController {
  static NavigationMenuController get instance => Get.find();

  final int? preferredIndex;
  NavigationMenuController({this.preferredIndex});
  var activeShowcaseKey = Rx<GlobalKey?>(null);

  void setActiveShowcaseKey(GlobalKey? key) {
    activeShowcaseKey.value = key;
  }
  // Variables
  Rx<int> selectedIndex = 0.obs;
  late PageController pageController;

  void updateTabIndex(int index) {
    selectedIndex.value = index;
    Future.microtask(() {
      pageController.jumpToPage(index);
    });
    //  pageController.jumpToPage(index); // Ensure the page view also updates
  }

  @override
  void onInit() {
    print(["Navigation Menu Isfirsttimestatus", isFirstTime]);
    super.onInit();
    selectedIndex.value = preferredIndex ?? 0;
    pageController = PageController(initialPage: selectedIndex.value);
    if (isFirstTime) {
      activeShowcaseKey.value = bottomNavKey2;
    }

  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  // Update the current page when tapped
  void onItemTapped(int index) {
    selectedIndex.value = index;
    pageController.jumpToPage(index);
  }

  // On Page Changed
  void onPageChanged(int index) {
    selectedIndex.value = index;
  }

  // Screens
  List<Widget> pages = [

    HomeScreen(),
    ProductsScreen(),
    EquityDetailsScreen(),
    SettingsScreen(),
  ];
}
