import 'package:financial_wellbeing/core/routes/route_constant.dart';
import 'package:financial_wellbeing/features/equity/views/equity_screen.dart';
import 'package:financial_wellbeing/features/equity_details/views/equity_details_screen.dart';
import 'package:financial_wellbeing/features/financial_education/controllers/financial_education_screen.dart';
import 'package:financial_wellbeing/features/forget_password/view/forget_password_screen.dart';
import 'package:financial_wellbeing/features/mortgage_assesstment/views/mortgage_assessment_screen.dart';
import 'package:financial_wellbeing/features/mortgage_details/controllers/mortgage_details_controller.dart';
import 'package:financial_wellbeing/features/mortgage_details/views/screen/mortgage_details_screen.dart';
import 'package:financial_wellbeing/features/mortgage_form/views/screen/mortgage_form_screen.dart';
import 'package:financial_wellbeing/features/my_product_details/views/my_product_details_screen.dart';
import 'package:financial_wellbeing/features/notification_screen/controllers/notification_controller.dart';
import 'package:financial_wellbeing/features/notification_screen/views/notification_screen.dart';
import 'package:financial_wellbeing/features/privacypolicy/views/privacypolicy_screen.dart';
import 'package:financial_wellbeing/features/product_details/views/screen/product_details_screen.dart';
import 'package:financial_wellbeing/features/reset_password/view/reset_password_screen.dart';
import 'package:financial_wellbeing/features/sign_up/controllers/signup_controller.dart';
import 'package:financial_wellbeing/features/sign_up/views/screen/signup_screen.dart';
import 'package:financial_wellbeing/features/signin/views/screen/signin_screen.dart';
import 'package:financial_wellbeing/features/terrms&condition/views/terms_condition_screen.dart';
import 'package:financial_wellbeing/features/tracking/views/screens/tracking_screen.dart';
import 'package:financial_wellbeing/features/upload_document/views/upload_document_screen.dart';
import 'package:financial_wellbeing/features/videos/views/videos_screen.dart';
import 'package:financial_wellbeing/features/docusign/views/docusign_screen.dart';
import 'package:financial_wellbeing/features/plaid/views/plaid_connect_screen.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/articles/views/articles_screen.dart';
import '../../features/customer_support/views/customer_support.dart';

import '../../features/edit_profile/view/edit_profile_screen.dart';
import '../../features/financial_education/views/financial_education_screen.dart';
import '../../features/history/views/history_screen.dart';
import '../../features/home_screen/views/screen/home_screen.dart';
import '../../features/navigation menu/view/screen/navigation_menu_screen.dart';
import '../../features/navigation menu/view/widget/navigation_menu_widget.dart';
import '../../features/notification_setting/views/notification_setting_screen.dart';
import '../../features/onboarding/views/create_account.dart';
import '../../features/onboarding/views/onboarding_screen.dart';
import '../../features/otp/view/otp_screen.dart';
import '../../features/sign_up/views/screen/linkedInScreen.dart';
import '../../features/splashScreen/view/splash_screen.dart';
import '../../features/tracking/views/screens/authenticate_screen.dart';
import '../../features/tracking/views/screens/notification_permission_screen.dart';

class AppRouter {
  static GoRouter router = GoRouter(routes: [
    GoRoute(
      name: RouteConstants.initialRoute,
      path: AppRoutes.initialRoute,
      builder: (context, state) => SplashScreen(),
    ),
    GoRoute(
      name: RouteConstants.onboardingScreen,
      path: AppRoutes.onboardingScreen,
      builder: (context, state) => OnboardingScreen(),
    ),
    GoRoute(
      name: RouteConstants.createAccount,
      path: AppRoutes.createAccount,
      builder: (context, state) => const CreateAccountScreen(),
    ),
    GoRoute(
      name: RouteConstants.signupScreen,
      path: AppRoutes.signupScreen,
      builder: (context, state) => SignUpScreen(),
    ),
    GoRoute(
      name: RouteConstants.signinScreen,
      path: AppRoutes.signinScreen,
      builder: (context, state) => SignInScreen(),
    ),
    GoRoute(
      name: RouteConstants.otp,
      path: AppRoutes.otp,
      builder: (context, state) {
        final extra = state.extra as Map<String, String>?;
        final phoneNumber = extra?['phoneNumber'] ?? '';
        final verificationId = extra?['verificationId'] ?? '';

        return OtpScreen(phoneNumber, verificationId);
      },
    ),

    GoRoute(
      name: RouteConstants.resetPassword,
      path: AppRoutes.resetPassword,
      builder: (context, state) {
        // Extract arguments from `state`

        final bool? value = state.extra as bool?;
        return ResetPasswordScreen(
          isUserLogined: value,
        );
      },
    ),
    GoRoute(
      name: RouteConstants.trackingScreen,
      path: AppRoutes.trackingScreen,
      builder: (context, state) => const ActivityTrackingScreen(),
    ),
    GoRoute(
      name: RouteConstants.notificationPermissionScreen,
      path: AppRoutes.notificationPermissionScreen,
      builder: (context, state) => const NotificationPermissionScreen(),
    ),
    GoRoute(
      name: RouteConstants.authenticateScreen,
      path: AppRoutes.authenticateScreen,
      builder: (context, state) => const AuthenticateScreen(),
    ),
    GoRoute(
      name: RouteConstants.forgetPassword,
      path: AppRoutes.forgetPassword,
      builder: (context, state) => ForgetPasswordScreen(),
    ),
    GoRoute(
      name: RouteConstants.homescreen,
      path: AppRoutes.homescreen,
      builder: (context, state) => HomeScreen(),
    ),
    GoRoute(
      path: '/',
      redirect: (context, state) => '/home_screen',
    ),
    GoRoute(
      path: '/home_screen',
      name: RouteConstants.bottomNavigation,
      pageBuilder: (context, state) {
        // Extract the tab index from query parameters (default to 0 if not present)
        final tabIndex = int.parse(
            state.uri.queryParameters['index'] ?? '0'); // Corrected spelling
        return MaterialPage(
         child: NavigationMenu(initialTabIndex: tabIndex),
         // child: NavigationMenuScreen(initialTabIndex: tabIndex),
        );
      },
    ),
    GoRoute(
      name: RouteConstants.mortgageFormScreen,
      path: AppRoutes.mortgageFormScreen,
      builder: (context, state) {
        final List<dynamic> extra = state.extra as List<dynamic>;
        final String currentForm = extra[0] as String? ?? ''; // First item
        final String formid = extra[1] as String? ?? ''; // Second item

        return MortgageFormScreen(
          CurrentForm: currentForm ?? '',
          formid: formid ?? "",
        );
      },
    ),
    GoRoute(
      path: AppRoutes.notificationscreen,
      name: RouteConstants.notificationscreen,
      builder: (context, state) => NotificationScreen(),
    ),

    GoRoute(
      name: RouteConstants.mortgageDetailsScreen,
      path: AppRoutes.mortgageDetailsScreen,
      builder: (context, state) {
        return MortgageDetailsScreen();
      },
    ),
    GoRoute(
      name: RouteConstants.mortgageAssessmentScreen,
      path: AppRoutes.mortgageAssessmentScreen,
      builder: (context, state) => MortgageAssessmentScreen(),
    ),
    GoRoute(
        name: RouteConstants.productDetailsScreen,
        path: AppRoutes.productDetailsScreen,
        builder: (context, state) {
          // Extract arguments from `state`

          final int? index = state.extra as int?; // Optional extra argument
          return ProductDetailsScreen(
            index: index,
          );
        }),
    GoRoute(
      name: RouteConstants.myProductDetailsScreen,
      path: AppRoutes.myProductDetailsScreen,
      builder: (context, state) {
        // Safely extract the productId from the state.extra
        final String? productId = state.extra as String?;

        // Pass it to the screen with proper null handling
        return MyProductDetailsScreen(productId: productId);
      },
    ),

    GoRoute(
      name: RouteConstants.equityDetailsScreen,
      path: AppRoutes.equityDetailsScreen,
      builder: (context, state) {
        // Safely extract the productId from the state.extra
        final String? formid = state.extra as String?;

        // Pass it to the screen with proper null handling
        return EquityScreen(formid: formid);
      },
    ),

    //-------------
    GoRoute(
      path: AppRoutes.editProfileScreen,
      name: RouteConstants.editProfileScreen,
      builder: (context, state) {
        final bool? isEmailExits = state.extra as bool?;
        return EditProfileScreen(
          isEmailExist: isEmailExits ?? false,
        );
      },
    ),
    GoRoute(
      path: AppRoutes.historyScreen,
      name: RouteConstants.historyScreen,
      builder: (context, state) => HistoryScreen(),
    ),
    GoRoute(
      path: AppRoutes.customerSupport,
      name: RouteConstants.customerSupport,
      builder: (context, state) => CustomerSupport(),
    ),

    GoRoute(
      path: AppRoutes.privacyPolicy,
      name: RouteConstants.privacyPolicy,
      builder: (context, state) => PrivacyPolicyScreen(),
    ),
    GoRoute(
      path: AppRoutes.termsCondtition,
      name: RouteConstants.termsCondtition,
      builder: (context, state) => TermsConditionScreen(),
    ),
    GoRoute(
      path: AppRoutes.uploadDocumentScreen,
      name: RouteConstants.uploadDocumentScreen,
      builder: (context, state) => UploadDocumentScreen(),
    ),
    GoRoute(
      path: AppRoutes.financialEducationScreen,
      name: RouteConstants.financialEducationScreen,
      builder: (context, state) => FinancialEducationScreen(),
    ),
    GoRoute(
      path: AppRoutes.articlesScreen,
      name: RouteConstants.articlesScreen,
      builder: (context, state) => ArticleScreen(),
    ),
    GoRoute(
      path: AppRoutes.videosScreen,
      name: RouteConstants.videosScreen,
      builder: (context, state) => VideosScreen(),
    ),
    GoRoute(
      path: AppRoutes.docusignScreen,
      name: RouteConstants.docusignScreen,
      builder: (context, state) => DocusignScreen(),
    ),
    GoRoute(
      path: AppRoutes.plaidConnectScreen,
      name: RouteConstants.plaidConnectScreen,
      builder: (context, state) => PlaidConnectScreen(),
    ),

    // GoRoute(
    //   path: AppRoutes.linkedInScreen,
    //   name: RouteConstants.linkedInScreen,
    //   builder: (context, state) => LinkedInAuthScreen(),
    // ),
  ],
  errorBuilder:(context, state) => const Scaffold(
  body: Center(child: Text('Page Not Found')),
  ),

  );
}
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:showcaseview/showcaseview.dart';
//
// import '../../../../core/constant/app_colors.dart';
// import '../../../../core/constant/app_list.dart';
// import '../../../../theme/theme_helper.dart';
// import '../../../navigation%20menu/controller/navigation_menu_controller.dart';
// import 'navigation_menu_widget.dart';
//
// class BottomNavBarItem extends StatefulWidget {
//   const BottomNavBarItem({super.key, required this.index, this.showcaseKey});
//
//   final int index;
//   final GlobalKey? showcaseKey;
//
//   @override
//   State<BottomNavBarItem> createState() => _BottomNavBarItemState();
// }
//
// class _BottomNavBarItemState extends State<BottomNavBarItem> {
//   @override
//   Widget build(BuildContext context) {
//     final controller = NavigationMenuController.instance;
//     final width = MediaQuery.sizeOf(context).width;
//     final height = MediaQuery.sizeOf(context).height;
//
//     return Obx(() {
//       final isSelected = controller.selectedIndex.value == widget.index;
//
//       final itemContent = InkWell(
//         onTap: () => controller.onItemTapped(widget.index),
//         child: Column(
//           children: [
//             SvgPicture.asset(
//               isSelected
//
//                   ? AppList.bottomBarItems[widget.index].unselectedIcon: AppList.bottomBarItems[widget.index].selectedIcon,
//               height: height * 0.03,
//
//               placeholderBuilder: (context) => SizedBox(
//                 height: height * 0.02,
//                 width: height * 0.02,
//                 child: const CircularProgressIndicator(),
//               ),
//             ),
//             SizedBox(height: height * 0.004),
//             Text(
//               AppList.bottomBarItems[widget.index].title,
//               style: theme.textTheme.labelMedium?.copyWith(
//                 fontSize: width * 0.031,
//                 fontWeight: FontWeight.w400,
//                 color: isSelected ? AppColor.white : AppColor.grey,
//               ),
//             ),
//             // if (isSelected)
//             //   Container(
//             //     width: width * 0.15,
//             //     height: 3,
//             //     color: AppColor.white,
//             //   ),
//           ],
//         ),
//       );
//
//       // Wrap with Showcase if showcaseKey is provided
//       return isFirstTime && widget.showcaseKey != null
//           ? Showcase(
//         key: widget.showcaseKey!,
//         description: AppList.bottomBarItems[widget.index].description,
//         overlayColor: AppColor.secondary,
//         targetPadding: const EdgeInsets.all(10),
//         tooltipBackgroundColor: AppColor.borderColor,
//         textColor: Colors.white,
//         tooltipActionConfig:
//         TooltipActionConfig(alignment: MainAxisAlignment.end),
//         tooltipActions: [
//           TooltipActionButton(
//             borderRadius: BorderRadius.circular(5),
//             padding: EdgeInsets.symmetric(
//               vertical: height * 0.005,
//               horizontal: width * 0.05,
//             ),
//             onTap: widget.showcaseKey == thirdShowcaseKey
//                 ? () {
//               // Print the current key for debugging
//               print(["showcase key", widget.showcaseKey]);
//
//               // Hide floating action widgets if necessary
//               ShowCaseWidget.of(context)
//                   ?.hideFloatingActionWidgetForKeys([]);
//
//               // Update persistent storage and local state
//               deviceStorage.write("isFirstTime", false);
//
//               setState(() {
//                 isFirstTime = false;
//               });
//
//               print([
//                 "isFirstTimeHomeScreen",
//                 deviceStorage.read("isFirstTime"),
//                 isFirstTime,
//               ]);
//
//               // Proceed to the next showcase
//               ShowCaseWidget.of(context)?.next();
//             }
//                 : null, // Disable action for other keys
//             type: TooltipDefaultActionType.next,
//             backgroundColor: AppColor.gold,
//             textStyle: theme.textTheme.bodyMedium?.copyWith(
//               color: AppColor.primary,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ],
//         child: itemContent,
//       )
//           : itemContent;
//     });
//   }
// }




// 'import 'dart:developer';
//
// import 'package:financial_wellbeing/features/home_screen/views/screen/home_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:showcaseview/showcaseview.dart';
//
// import '../../../../core/constant/app_colors.dart';
// import '../../../navigation%20menu/view/widget/bottom_nav_bar_item.dart';
//
// final deviceStorage = GetStorage();
// final GlobalKey secondShowcaseKey = GlobalKey();
// final GlobalKey thirdShowcaseKey = GlobalKey();
// final GlobalKey firstShowcaseWidget = GlobalKey();
// final GlobalKey two = GlobalKey();
// final GlobalKey lastShowcaseWidget = GlobalKey();
// bool isFirstTime = deviceStorage.read("isFirstTime") == true ? true : false;
// // bool isFirstTime = true;
// class NavigationMenu extends StatefulWidget {
//   const NavigationMenu({super.key});
//
//   @override
//   State<NavigationMenu> createState() => _NavigationMenuState();
// }
//
// class _NavigationMenuState extends State<NavigationMenu> {
//
//
//   final deviceStorage = GetStorage();
//
//   bool isShowcaseStarted = false; // Track if showcase has already started
//
//   @override
//   Widget build(BuildContext context) {
//
//
//
//     return ShowCaseWidget(
//       hideFloatingActionWidgetForShowcase: [lastShowcaseWidget],
//       onStart: (index, key) {
//         log('onStart: $index, $key');
//       },
//       onComplete: (index, key) {
//         log('onComplete: $index, $key');
//         // deviceStorage.write("isFirstTime", false);
//         // isFirstTime = false;
//         // print(["isFirstTimeHomeScreen",deviceStorage.read("isFirstTime"),isFirstTime]);
//         if (index == 4) {
//           SystemChrome.setSystemUIOverlayStyle(
//             SystemUiOverlayStyle.light.copyWith(
//               statusBarIconBrightness: Brightness.dark,
//               statusBarColor: Colors.white,
//             ),
//           );
//         }
//       },
//       blurValue: 1,
//       autoPlayDelay: const Duration(seconds: 3),
//       globalTooltipActionConfig: const TooltipActionConfig(
//         position: TooltipActionPosition.inside,
//         alignment: MainAxisAlignment.spaceBetween,
//         actionGap: 20,
//       ),
//       globalTooltipActions: [
//         // Here we don't need previous action for the first showcase widget
//         // so we hide this action for the first showcase widget
//         TooltipActionButton(
//           type: TooltipDefaultActionType.previous,
//           textStyle: const TextStyle(
//             color: Colors.white,
//           ),
//           hideActionWidgetForShowcase: [firstShowcaseWidget],
//         ),
//         // Here we don't need next action for the last showcase widget so we
//         // hide this action for the last showcase widget
//         TooltipActionButton(
//           type: TooltipDefaultActionType.next,
//           textStyle: const TextStyle(
//             color: Colors.white,
//           ),
//           hideActionWidgetForShowcase: [lastShowcaseWidget],
//         ),
//       ],
//       builder:
//           (context) {
//         // isFirstTime = deviceStorage.read("isFirstTime") == true ? true : false;
//         // deviceStorage.read("isFirstTime") == true ? isFirstTime = true : isFirstTime = false ;
//
//         // print('------------------------------$isFirstTime');
//         // print(deviceStorage.read("isFirstTime"));
//
//         //Trigger showcase only once
//
//         if (!isShowcaseStarted) {
//           WidgetsBinding.instance.addPostFrameCallback((_) {
//             Future.delayed(const Duration(milliseconds: 100), () {
//               ShowCaseWidget.of(context).startShowCase([
//                 secondShowcaseKey,
//                 thirdShowcaseKey,
//                 firstShowcaseWidget,
//                 two,
//                 lastShowcaseWidget,
//
//               ]);
//               isShowcaseStarted = true; // Mark showcase as started
//             });
//           });
//         }
//
//         return Container(
//           decoration: BoxDecoration(
//             color: AppColor.secondary,
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.05),
//                 spreadRadius: 1,
//                 blurRadius: 1,
//                 offset: const Offset(0, -1.5),
//               ),
//             ],
//           ),
//           child: BottomAppBar(
//             shape: const AutomaticNotchedShape(
//               RoundedRectangleBorder(
//                 borderRadius: BorderRadius.vertical(
//                   top: Radius.circular(30),
//                 ),
//               ),
//               RoundedRectangleBorder(
//                 borderRadius: BorderRadius.all(Radius.circular(100)),
//               ),
//             ),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       const BottomNavBarItem(index: 0),
//                       BottomNavBarItem(index: 1, showcaseKey: secondShowcaseKey,),
//                       BottomNavBarItem(index: 2, showcaseKey: thirdShowcaseKey),
//                       const BottomNavBarItem(index: 3),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//
//     );
//   }
// }
//
//
