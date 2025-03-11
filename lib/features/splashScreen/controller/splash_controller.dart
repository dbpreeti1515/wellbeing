import 'package:financial_wellbeing/core/constant/app_sizer.dart';
import 'package:financial_wellbeing/features/sign_up/controllers/signup_controller.dart';
import 'package:financial_wellbeing/features/sign_up/views/screen/signup_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/route_constant.dart';
import '../../../data/data sources/local/storage_utility.dart';
import '../../../data/repositories/auth/auth_repository.dart';

class SplashController extends GetxController {
  final deviceStorage = GetStorage();
  final userController = Get.put(SignUpController());
  final FocusNode _focusNode = FocusNode();

  @override
  void onInit() {
    super.onInit();
    Future.delayed(Duration.zero, () {
      print('this is focus ${AppRes.appContext}');
      FocusScope.of(AppRes.appContext).requestFocus(_focusNode); // ✅ Remove focus at start
    });

  }

  @override
  void onReady() {
    // Delay to simulate splash screen delay
    Future.delayed(const Duration(milliseconds: 3500), () {
      // Call manageSession once the splash delay is over
      // manageSession will be called with the router passed in from the widget
    });
    super.onReady();
  }

  // Future<void> manageSession(GoRouter router) async {
  //   // optional delay
  //
  //   final user = FirebaseAuth.instance.currentUser;
  //
  //   print('${user!.uid} and ${user!.email} and ${user!.phoneNumber}');
  //   print('this is sign up data ${userController.user.value.id} and ${userController.user.value.email} and ${userController.user.value.phoneNumber} and ${userController.user.value.id==null} ${userController.user.value.id==''} ${userController.user.value.id!.isEmpty}');
  //
  //   // print('here is user data alll ${userController.user.value.id} '
  //   //     'device ${deviceStorage.read("isFirstTime")} userId ${user?.uid}  isNull ${user?.uid == null} '
  //   //     'phoneNumber ${user?.phoneNumber} '
  //   //     'email ${user?.email}');
  //   //
  //   // print(
  //   //
  //   //     'User id value ${userController.user.value.id} and ${deviceStorage.read("isFirstTime")} and ${user?.uid} ${user?.uid == null} ${user?.phoneNumber}');
  //
  //   if (userController.user.value.id!.isNotEmpty && userController.user.value.id != "") {
  //     print('_____________________________');
  //     try {
  //       // Refresh user token to confirm if user still exists
  //       // await user.reload();
  //       final refreshedUser = FirebaseAuth.instance.currentUser;
  //
  //       // If user is deleted from Firebase, sign out the user
  //       if (refreshedUser == null) {
  //         print("User no longer exists, signing out.");
  //         await FirebaseAuth.instance.signOut();
  //         router.pushReplacementNamed(RouteConstants.signinScreen);
  //         return;
  //       }
  //
  //       // Fetch user data if the user exists
  //       await userController.fetchUserData();
  //       bool? status = userController.user.value.status;
  //       var phoneNumber = userController.user.value.phoneNumber;
  //
  //       if (status == true) {
  //         if (phoneNumber == null || phoneNumber == "") {
  //           router.goNamed(RouteConstants.phoneNumberScreen);
  //         } else {
  //           router.goNamed(RouteConstants.bottomNavigation);
  //         }
  //       }
  //     } catch (e) {
  //       print("Error fetching user: $e");
  //       await FirebaseAuth.instance.signOut();
  //       router.pushReplacementNamed(RouteConstants.signinScreen);
  //     }
  //   } else {
  //     bool isFirstTime = deviceStorage.read("isFirstTime") ?? true;
  //     print('this is first $isFirstTime');
  //
  //     if (isFirstTime) {
  //       router.pushReplacementNamed(RouteConstants.onboardingScreen);
  //     } else {
  //       router.pushReplacementNamed(RouteConstants.signinScreen);
  //     }
  //     deviceStorage.writeIfNull("isFirstTime", true);
  //     print('this is last $isFirstTime');
  //   }
  // }


// Pass GoRouter to this function instead of using context directly
  Future<void> manageSession(GoRouter router) async {
    final user = FirebaseAuth.instance.currentUser;

    if(userController.user.value.id!.isEmpty&& user?.uid!=null&& user?.email==null){

            await FirebaseAuth.instance.signOut();

    }
// optional delay


    print(
        'User id value ${userController.user.value.email} and ${deviceStorage.read("isFirstTime")} and ${user?.uid} ${user?.uid==null} ${user?.phoneNumber}');

    if (user?.uid != null && user?.email != null) {
      print(
          'this is user ${user?.email} and ${userController.user.toString()} and ${deviceStorage.read("isFirstTime")}');

      // if (user != null) {
      //   FirebaseAuth.instance.authStateChanges().listen((User? user) {
      //     if (user != null && !user.emailVerified) {
      //       AuthRepository.instance.sendEmailVerification();
      //     }
      //   });
      //
      //   if (user.emailVerified) {
      //     await userController.fetchUserData();
      //     bool? status = userController.user.value.status;
      //
      //     if (status == true) {
      //       if (deviceStorage.read("isFirstTime") == false) {
      //         await AppLocalStorage.init(user.uid);
      //       }
      //       router.goNamed(RouteConstants.bottomNavigation);
      //     }
      //   } else {
      //     AuthRepository.instance.sendEmailVerification();
      //     await FirebaseAuth.instance.signOut();
      //  router.pushReplacementNamed(RouteConstants.login);
      //   }
      // } else {
      //   bool isFirstTime = deviceStorage.read("isFirstTime") ?? true;
      //
      //   if (isFirstTime) {
      //router.pushReplacementNamed(RouteConstants.onboardingScreen);
      //   } else {
      //     router.pushReplacementNamed(RouteConstants.login);
      //   }

      await userController.fetchUserData();
      bool? status = userController.user.value.status;
      var phoneNumber = userController.user.value.phoneNumber;

      // if (phoneNumber == null || phoneNumber == "") {
      //   router.goNamed(RouteConstants.phoneNumberScreen);
      // // router.goNamed(RouteConstants.otp);
      //
      // } else {
        router.goNamed(RouteConstants.bottomNavigation);
     // }
    } else {
      bool isFirstTime = deviceStorage.read("isFirstTime") ?? true;
      print('this is first $isFirstTime');
      if (isFirstTime) {
      //  router.goNamed(RouteConstants.otp);
        router.pushReplacementNamed(RouteConstants.onboardingScreen);
      } else {
        router.pushReplacementNamed(RouteConstants.signinScreen);
        // router.goNamed(RouteConstants.otp);
      }

      deviceStorage.writeIfNull("isFirstTime", true);

      print('this is last $isFirstTime');
    }
  }
}
//}
