// otp_controller.dart
import 'package:financial_wellbeing/core/components/snackbar/app_snackbar.dart';
import 'package:financial_wellbeing/core/routes/route_constant.dart';
import 'package:financial_wellbeing/data/models/user_modal.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constant/enum.dart';
import '../../../data/repositories/auth/user_repository.dart';
import '../../sign_up/controllers/signup_controller.dart';

class OtpController extends GetxController {
  final signUpController = Get.put(SignUpController());
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final focusNodes = List<FocusNode>.generate(4, (index) => FocusNode());
  var isLoading = false.obs;
  final userRepository = Get.put(UserRepository());

  final formKey = GlobalKey<FormState>();

  final int otpLength = 6; // Variable for OTP length
  var otpCode =
      List.generate(6, (index) => '').obs; // Initialize with the length of OTP
  var currentFocusIndex = 0.obs;

  @override
  void onInit() async {
    super.onInit();
  }

  void updateOtpCode(int index, String value) {
    if (value.length == 1) {
      otpCode[index] = value;
      currentFocusIndex.value = index + 1;
    } else if (value.isEmpty) {
      otpCode[index] = '';
      currentFocusIndex.value = index - 1;
    }
    otpCode.refresh();
  }

  String get concatenatedOtpCode => otpCode.join();

  final List<TextEditingController> controllers =
      List.generate(6, (index) => TextEditingController());

  void handleChange(String value, int index, BuildContext context) {
    if (value.length == 1 && index < otpLength - 1) {
      FocusScope.of(context).nextFocus();
    } else if (value.isEmpty && index > 0) {
      FocusScope.of(context).previousFocus();
    }

    updateOtpCode(index, value);
  }

  void clickOnUpdateProfile(
    GoRouter goRouter,
    BuildContext context,
  ) {
    try {

      isLoading.value = true;
      if (!formKey.currentState!.validate()) {
        isLoading.value = false;
        return;
      }

      if (phoneNumberController.text.isNotEmpty) {
print('this is phone number ${phoneNumberController.text}');

        AppSnackBar.showSnackbar(
            context: context,
            title: 'Enter phone number',
            type: SnackbarType.error);
        isLoading.value = false;
      }
        Map<String, dynamic> profileDetails = {
          'phone_number': phoneNumberController.text,
          'first_name': firstNameController.text,
          'last_name': lastNameController.text,
          'dob': dobController.text
        };

        signUpController.sendOtp(
            phoneNumberController.text, goRouter, context, profileDetails);

        isLoading.value = false;

        phoneNumberController.text == '';
        firstNameController.text == '';
        lastNameController.text == '';
        dobController.text == '';
        isLoading.value = false;



    } catch (e) {
      print(e);
      AppSnackBar.showSnackbar(
          context: context, title: e.toString(), type: SnackbarType.error);
      //  showSnackBar(context, e.toString(), isError: true);

      throw Exception(e.toString());

    }

  }

  Future<void> verifyOtp(GoRouter goRouter, String phoneNumber,
      String verificationId, Map<String, dynamic> newUser) async {
 isLoading.value = true;
    String otp = otpCode.value.join('');
    print(otp);

    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: otp,
      );

      // Authenticate user with Firebase
   //   final authResult = await _auth.signInWithCredential(credential);

      // if (authResult.user != null) {
        // Update phone number in repository
        // Map<String, dynamic> profileDetails = {
        //   'phone_number': phoneNumber,
        // };

        await userRepository.updateSingleField(newUser);

        // Navigate to notification permission screen
        goRouter
            .pushReplacementNamed(RouteConstants.notificationPermissionScreen);

        // Notify user (if you have a custom Snackbar method)
        AppSnackBar.showToast(message: 'Phone number updated successfully');
      isLoading.value = false;
     // }
    } catch (e, stackTrace) {
      print("OTP verification failed: $e $stackTrace");
      AppSnackBar.showLongToast(

          message: 'Failed to verify OTP. Please try again.',
      );
    }

    isLoading(false);
  }

  Future<void> resendOtp() async {
    print(1);
    try {
      print(2);
      isLoading(true);
      // await _auth.verifyPhoneNumber(
      //   phoneNumber: '+91${phoneNumber.value}',
      //   verificationCompleted: (PhoneAuthCredential credential) async {
      //     await _auth.signInWithCredential(credential);
      //     print(3);
      //   },
      //   verificationFailed: (FirebaseAuthException e) {
      //     Get.snackbar('Error', e.message ?? 'Verification failed');
      //     print(e.message);
      //     print(4);
      //     throw (e);
      //   },
      codeSent:
      (String verificationId, int? resendToken) {
        // Get.toNamed(AppRoutes.otp, arguments: {
        //   'phone': phoneController.text.trim(),
        //   'verificationId':verificationId
        // });
        // onCodeSent(verificationId);
        //   Get.snackbar('OTP Sent', 'OTP has been sent to your phone');
        //   print(5);
        // },
        // timeout: const Duration(seconds: 60),
        // codeAutoRetrievalTimeout: (String verificationId) {
        //    this.verificationId.value = verificationId;
        //    },
        //
        // );
        //   print(6);
        // isLoading(false);
      };
    } catch (e) {
      print(7);
      rethrow;
    }
  }
}
