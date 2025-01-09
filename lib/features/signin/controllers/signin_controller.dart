import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:financial_wellbeing/core/components/snackbar/app_snackbar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/network_manager.dart';
import '../../../core/routes/route_constant.dart';
import '../../../data/models/user_modal.dart';
import '../../../data/repositories/auth/auth_repository.dart';
import '../../../data/repositories/auth/user_repository.dart';

class SignInController extends GetxController {
  static SignInController get instance => Get.find();

  RxBool isPasswordVisible = false.obs;
  RxBool isPasswordIconVisible = false.obs;
  RxBool isLoading = false.obs;
  final formKey = GlobalKey<FormState>();
  final userRepository = Get.put(UserRepository());
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // void clickOnSignIn(BuildContext context) async {
  //   try {
  //     // Start Loading
  //     isLoading.value = true;
  //
  //     // Check Internet connectivity
  //     final isConnected = await NetworkManager.instance.isConnected();
  //     if (!isConnected) {
  //       //SnackBar(content: Text(AppText.noInternetMessage),);
  //
  //      // Remove Loader
  //       isLoading.value = false;
  //       return;
  //     }
  //
  //     // Form Validation
  //
  //     if (!formKey.currentState!.validate()) {
  //       // Remove Loader
  //
  //       // SnackBar(content: Text(AppText.noInternetMessage),);
  //       //   showSnackBar(context, "Accept Privacy Policy & Terms of Use", isError: true);
  //       isLoading.value = false;
  //       return;
  //     }
  //     emailController.text = '';
  //     passwordController.text = '';
  //     context.pushReplacementNamed(RouteConstants.notificationPermissionScreen);
  //     FocusScope.of(context).unfocus();
  //
  //     // Privacy Policy Check
  //     // if (!isChecked.value) {
  //     //   // Remove Loader
  //     //   showSnackBar(context, "Accept Privacy Policy & Terms of Use", isError: true);
  //     //
  //     //   isLoading.value = false;
  //     //   // CM.showSnackBar(message: "Accept Privacy Policy & Terms of Use");
  //     //   return;
  //     // }
  //
  //    // Register user in the Firebase Authentication & Save user data in the Firebase
  //     final userCredential =
  //     await AuthRepository.instance.registerWithEmailAndPassword(
  //
  //       emailController.text.trim(),
  //       passwordController.text.trim(),
  //     );
  //
  //     User? user = userCredential.user;
  //     // // Create User Model
  //     final newUser = UserModal(
  //       status: true,
  //         lastName: ,
  //
  //         id: userCredential.user!.uid.toString(),
  //         firstName: userNameController.text.trim(),
  //         email: emailController.text.trim(),
  //         phone: 0,
  //         userImage: '',
  //         address: '',
  //         createdAt: DateTime.now(),
  //
  //
  //
  //
  //
  //
  //     );
  //
  //
  //
  //     // Log User Model
  //     // newUser.toString().log("User Model -> onSignup");
  //
  //     // Save Authenticated user data in the Firebase Firestore
  //     await userRepository.saveUserRecord(newUser);
  //
  //     await _db.collection("Users").doc(newUser.userData.userId).set(
  //         newUser.toJson());
  //     print(5);
  //     notificationService.storeDeviceToken(userCredential.user!.uid.toString());
  //
  //      AuthRepository.instance.screenRedirect();
  //
  //     await sendEmailVerification(userCredential.user!);
  //
  //     context.pushNamed(RouteConstants.emailVerificationScreen,
  //         extra:emailController.text );
  //
  //
  //     Get.toNamed(AppRoutes.emailVerification, arguments: {
  //       'email': emailController.text.trim(),
  //     });
  //     if (user != null) {
  //       //await sendOtp();
  //       // await sendEmailVerification(user);
  //       // Get.toNamed(AppRoutes.emailVerification, arguments: {
  //       //   'email': emailController.text.trim(),
  //       // });
  //     }
  //
  //     Remove Loader
  //     isLoading.value = false;
  //
  //     // Show Success Message
  //     const SnackBar(
  //       content: Text('Please verify your email address.'),
  //     );
  //
  //     // Move to Verify Email Screen
  //     // Get.to(() => VerifyEmailScreen(email: emailController.text.trim()));
  //   } catch (e, stacktrace) {
  //     // Remove Loader
  //     isLoading.value = false;
  //     // Show some Generic Error to the user'
  //     //CM.showSnackBar(message: e.toString());
  //     print(e.toString());
  //     print("Stacktrace: $stacktrace");
  //     SnackBar(
  //       content: Text(e.toString()),
  //     );
  //     //  showSnackBar(context, e.toString(), isError: true);
  //
  //     throw Exception(e.toString());
  //   }
  // }

  void clickOnSignIn(GoRouter goRouter,BuildContext context ) async {
    try {

      isLoading.value = true;
      // Check Internet connectivity
    //  final isConnected = await NetworkManager.instance.isConnected();
    //   if (!isConnected) {
    //     // CM.showSnackBar(
    //     //   message: AppText.noInternetMessage,
    //     // );
    //     isLoading.value = false;
    //     return;
    //   }

      // Form Validation
      if (!formKey.currentState!.validate()) {
        isLoading.value = false;
        return;
      }
      AppSnackBar.showSuccess( context,title:  'you are logged In ');


      // Sign in the user using Email & Password Authentication
      final UserCredential? userCredential =
      await AuthRepository.instance.signinWithEmailAndPassword(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      if (userCredential != null) {
        final User? user = userCredential.user;
        if (user != null) {
          // Fetch the FCM token
          String? deviceToken = await FirebaseMessaging.instance.getToken();

          // Check if the device token exists in Firestore
          final userDoc = await FirebaseFirestore.instance
              .collection('Users')
              .doc(user.uid)
              .get();
         // goRouter.goNamed(RouteConstants.bottomNavigation);
          AppSnackBar.showSuccess( context,title:  'you are logged In successfully');
       //   AppSnackBar.show( message: 'Success',title:  'You are logged In successfully', context: context);
          emailController.text='';
          passwordController.text='';

          isLoading.value=false;



        }}}
    catch (e) {
      // Remove Loader
      isLoading.value = false;
      if (context.mounted) {
        //AppSnackBar.showSuccess(context, title: 'Password reset link has been sent to your email address');

       AppSnackBar.showSuccess( context,title:  e.toString());
      }
      print(e.toString());
    }
  }

  @override
  void dispose() {
    emailController.clear();
    passwordController.clear();
    super.dispose();
  }
}
