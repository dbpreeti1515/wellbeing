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
