import 'package:financial_wellbeing/core/components/snackbar/app_snackbar.dart';
import 'package:financial_wellbeing/core/routes/route_constant.dart';
import 'package:financial_wellbeing/data/models/user_modal.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/components/text/fomat_date_time.dart';
import '../../../core/components/text/spit_text.dart';
import '../../../core/constant/app_list.dart';
import '../../../core/constant/enum.dart';
import '../../../data/repositories/auth/user_repository.dart';
import '../../sign_up/controllers/signup_controller.dart';

class OtpController extends GetxController {
  final signUpController = Get.put(SignUpController());
  final user = FirebaseAuth.instance.currentUser;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final focusNodes = List<FocusNode>.generate(5, (index) => FocusNode());
  var isLoading = false.obs;
  final userRepository = Get.put(UserRepository());
  final TextEditingController otpTextController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  final int otpLength = 6; // Variable for OTP length
  var otpCode =
      List.generate(6, (index) => '').obs; // Initialize with the length of OTP
  var currentFocusIndex = 0.obs;
  var selectedMonthIndex = 0.obs;
  var selectedDayIndex = 0.obs;
  var selectedYearIndex = 0.obs;

  DateTime get selectedDate => DateTime(
    int.parse(AppList.years[selectedYearIndex.value]),
    selectedMonthIndex.value + 1,
    selectedDayIndex.value + 1,
  );

  @override
  void onInit() async {
    super.onInit();

    otpTextController.addListener(() {
      otpCode.value = otpTextController.text.split('');
    });
    List<String>nameList=SplitText.splitText(signUpController.user.value.firstName??'');
    if(nameList.length>1){
      signUpController.user.value.firstName = nameList[0]??'';
      signUpController.user.value.lastName = nameList[1]??'';
    }


    firstNameController.text = signUpController.user.value.firstName ?? '';
    lastNameController.text = signUpController.user.value.lastName ?? '';
    phoneNumberController.text = signUpController.user.value.phoneNumber ?? '';
    dobController.text = signUpController.user.value.dob ?? '';
    emailController.text = signUpController.user.value.email ?? '';
    signUpController.fetchUserData();





    // print('this is otp code ${signUpController.user.value.firstName} and'
    //     'and ${signUpController.user.value.lastName} '
    //     ' ${signUpController.user.value.email} '
    //     'and ${signUpController.user.value.dob} '
    //
    //     'and ${signUpController.user.value.phoneNumber}');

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


  void _addPasteListeners() {
    for (var controller in controllers) {
      controller.addListener(() async {
        String text = controller.text;
        if (text.length == otpLength && RegExp(r'^\d+$').hasMatch(text)) {
          _pasteOtp(text);
        }
      });
    }
  }

  void _pasteOtp(String otp) {
    if (otp.length != otpLength) return;

    for (int i = 0; i < otp.length; i++) {
      controllers[i].text = otp[i];
      otpCode[i] = otp[i];
    }
    otpCode.refresh();
  }

  void clearOtp() {
    for (var controller in controllers) {
      controller.clear();
    }
    otpCode.value = List.generate(otpLength, (index) => '');
    otpCode.refresh();
  }

  String get concatenatedOtpCode => otpCode.join();

  final List<TextEditingController> controllers =
  List.generate(6, (index) => TextEditingController());

  // void handleChange(String value, int index, BuildContext context) {
  //   if (value.length == 1 && index < otpLength - 1) {
  //     FocusScope.of(context).nextFocus();
  //   } else if (value.isEmpty && index > 0) {
  //     FocusScope.of(context).previousFocus();
  //   }
  //
  //   updateOtpCode(index, value);
  // }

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

      if (phoneNumberController.text != null &&
          phoneNumberController.text.isNotEmpty) {


      Map<String, dynamic> profileDetails = {
        'phone_number': phoneNumberController.text,
        'first_name': firstNameController.text,
        'last_name': lastNameController.text,
       // 'dob': dobController.text,
        'dob': FormatDateTime.formatDate(selectedDate.toString()),
        'email': emailController.text
      };

      signUpController.sendOtp(
          phoneNumberController.text, goRouter, context, profileDetails);



      phoneNumberController.text == '';
      firstNameController.text == '';
      lastNameController.text == '';
      dobController.text == '';

    }else{
        print('this is phone number ${phoneNumberController.text}');

        AppSnackBar.showSnackbar(
            context: context,
            title: 'Enter phone number',
            type: SnackbarType.error);
        isLoading.value = false;
      }
      isLoading.value = false;
      }catch (e) {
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
      String otp = otpTextController.text; // Directly get OTP
      print(otp);

    try {
      final AuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: otp,
      );

      // Get the current signed-in user (Google SSO user)
      User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser != null) {
        // Link phone auth credential to the existing Google account
        await currentUser.linkWithCredential(credential);
        print('linked with account');
        await userRepository.updateSingleField(newUser);

              // Navigate to the next screen
              goRouter.pushReplacementNamed(RouteConstants.notificationPermissionScreen);
        print("Phone number linked successfully!");
        isLoading.value = false;
      } else {
        // If no user is signed in, sign in with phone number normally
        UserCredential userCredential =
        await FirebaseAuth.instance.signInWithCredential(credential);
        print("Signed in with phone number: ${userCredential.user?.uid}");
        isLoading.value = false;
      }

      print("Current user ID after OTP verification: ${FirebaseAuth.instance.currentUser?.uid}");
    } catch (e) {
      print("OTP verification failed: $e");
      AppSnackBar.showLongToast(

        message: 'Failed to verify OTP. Please try again. $e',

      );

      isLoading.value = false;
    }
  }


  // Future<void> verifyOtp(GoRouter goRouter, String phoneNumber,
  //     String verificationId, Map<String, dynamic> newUser) async {
  //   isLoading.value = true;
  //   String otp = otpTextController.text; // Directly get OTP
  //   print(otp);
  //
  //   try {
  //     final credential = PhoneAuthProvider.credential(
  //       verificationId: verificationId,
  //       smsCode: otp,
  //     );
  //
  //     print('this is verification user id ${FirebaseAuth.instance.currentUser?.uid}');
  //     // Sign in with the OTP
  //     final authResult = await FirebaseAuth.instance.signInWithCredential(credential);
  //
  //     print("User logged in: ${authResult.user?.uid}");
  //
  //     // ✅ FORCE REFRESH THE CURRENT USER
  //     await authResult.user?.reload();
  //     final currentUser = FirebaseAuth.instance.currentUser;
  //
  //     print("Current user ID after refresh: ${currentUser?.uid}");
  //
  //     // Check if the user is not null
  //     if (currentUser != null) {
  //       print('this is new user $newUser');
  //
  //       // Update the user with the new phone number
  //       newUser['uid'] = currentUser.uid; // Pass the correct user ID
  //       await userRepository.updateSingleField(newUser);
  //
  //       // Navigate to the next screen
  //       goRouter.pushReplacementNamed(RouteConstants.notificationPermissionScreen);
  //
  //       // Show success message
  //       AppSnackBar.showToast(message: 'Phone number updated successfully');
  //     } else {
  //       AppSnackBar.showToast(message: 'Operation failed');
  //       print('Operation failed');
  //     }
  //
  //     isLoading.value = false;
  //   } catch (e, stackTrace) {
  //     print("OTP verification failed: $e $stackTrace");
  //     AppSnackBar.showLongToast(
  //       message: 'Failed to verify OTP. Please try again.',
  //     );
  //     isLoading.value = false;
  //   }
  //   clearOtp();
  //
  // }

  // Future<void> verifyOtp(GoRouter goRouter, String phoneNumber,
  //     String verificationId, Map<String, dynamic> newUser) async {
  //   isLoading.value = true;
  //   String otp = otpCode.value.join('');
  //   print(otp);
  //
  //   try {
  //     final credential = PhoneAuthProvider.credential(
  //       verificationId: verificationId,
  //       smsCode: otp,
  //     );
  //
  //     // Authenticate user with Firebase
  //     //   final authResult = await _auth.signInWithCredential(credential);
  //
  //     // if (authResult.user != null) {
  //     // Update phone number in repository
  //     // Map<String, dynamic> profileDetails = {
  //     //   'phone_number': phoneNumber,
  //     // };
  //
  //     await userRepository.updateSingleField(newUser);
  //
  //     // Navigate to notification permission screen
  //     goRouter
  //         .pushReplacementNamed(RouteConstants.notificationPermissionScreen);
  //
  //     // Notify user (if you have a custom Snackbar method)
  //     AppSnackBar.showToast(message: 'Phone number updated successfully');
  //     isLoading.value = false;
  //     // }
  //   } catch (e, stackTrace) {
  //     print("OTP verification failed: $e $stackTrace");
  //     AppSnackBar.showLongToast(
  //       message: 'Failed to verify OTP. Please try again.',
  //     );
  //   }
  //
  //   isLoading(false);
  // }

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
