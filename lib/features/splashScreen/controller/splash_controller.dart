import 'package:financial_wellbeing/features/sign_up/controllers/signup_controller.dart';
import 'package:financial_wellbeing/features/sign_up/views/screen/signup_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/route_constant.dart';
import '../../../data/data sources/local/storage_utility.dart';
import '../../../data/repositories/auth/auth_repository.dart';

class SplashController extends GetxController {
  final deviceStorage = GetStorage();
  final userController = Get.put(SignUpController());

  @override
  void onInit() {
    super.onInit();
    print("on session");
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

  // Pass GoRouter to this function instead of using context directly
  Future<void> manageSession(GoRouter router) async {
// optional delay

    final user = FirebaseAuth.instance.currentUser;
    print(
        'this is ${user?.email} and ${userController.user} and ${deviceStorage.read("isFirstTime")}');

    if (user != null) {
      print(
          'this is user ${user.email} and ${userController.user.toString()} and ${deviceStorage.read("isFirstTime")}');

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


      if (phoneNumber == null || phoneNumber == "") {
        router.goNamed(RouteConstants.phoneNumberScreen);
      } else {
        router.goNamed(RouteConstants.bottomNavigation);
      }
    } else {
      bool isFirstTime = deviceStorage.read("isFirstTime") ?? true;

      if (isFirstTime) {
        router.pushReplacementNamed(RouteConstants.onboardingScreen);
      } else {
        router.pushReplacementNamed(RouteConstants.signinScreen);
      }

      deviceStorage.writeIfNull("isFirstTime", true);
      // print(["jbjsfjsjkfjksd"]);
      // print(deviceStorage.read("isFirstTime"));
    }
  }
}
//}
