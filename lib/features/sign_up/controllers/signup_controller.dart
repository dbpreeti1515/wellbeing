import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/network_manager.dart';
import '../../../core/routes/route_constant.dart';
import '../../../data/models/user_modal.dart';
import '../../../data/repositories/auth/auth_repository.dart';
import '../../../data/repositories/auth/user_repository.dart';


class SignUpController extends GetxController {
  static SignUpController get instance => Get.find();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  RxBool isConfirmPasswordVisible = false.obs;
  RxBool isPasswordIconVisible = false.obs;
  RxBool isLoading = false.obs;
  Rx<UserModal> user = UserModal.empty().obs;
  final form_Key = GlobalKey<FormState>();
  final userRepository = Get.put(UserRepository());
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lasttNameController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController dobController = TextEditingController();

  RxString confirmPasswordError = ''.obs;
  RxBool isPasswordMatching = false.obs;
  void clickOnSignUp(GoRouter goRouter) async {
    try {
      // Start Loading
      isLoading.value = true;

      // Check Internet connectivity
      // final isConnected = await NetworkManager.instance.isConnected();
      // if (!isConnected) {
      //   //SnackBar(content: Text(AppText.noInternetMessage),);
      //
      //  // Remove Loader
      //   isLoading.value = false;
      //   return;
      // }

      // Form Validation

      if (!form_Key.currentState!.validate()) {
        // Remove Loader
        //   context.pushReplacementNamed(RouteConstants.signupScreen);
        // SnackBar(content: Text(AppText.noInternetMessage),);
        //   showSnackBar(context, "Accept Privacy Policy & Terms of Use", isError: true);
        isLoading.value = false;
        return;
      }

      // // Privacy Policy Check
      // if (!isChecked.value) {
      //   // Remove Loader
      //   showSnackBar(context, "Accept Privacy Policy & Terms of Use", isError: true);
      //
      //   isLoading.value = false;
      //   // CM.showSnackBar(message: "Accept Privacy Policy & Terms of Use");
      //   return;
      // }

      // Register user in the Firebase Authentication & Save user data in the Firebase
      final userCredential =
          await AuthRepository.instance.registerWithEmailAndPassword(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      User? user = userCredential.user;
      // // Create User Model
      final newUser = UserModal(
        status: true,
        id: userCredential.user!.uid.toString(),
        firstName: firstNameController.text.trim(),
        lastName: lasttNameController.text.trim(),
        email: emailController.text.trim(),
        phoneNumber: phoneNumberController.text.trim(),
        dob: dobController.text.toString(),
        address: '',
        createdAt: DateTime.now().toString(),
        updatedAt: DateTime.now().toString(),

      );

      // Log User Model
      // newUser.toString().log("User Model -> onSignup");

      // Save Authenticated user data in the Firebase Firestore
      await userRepository.saveUserRecord(newUser);

      // await _db.collection("Users")
      //     .doc(newUser.id).set(newUser.toJson());
      print(5);


    //  AuthRepository.instance.screenRedirect();

    //  await sendEmailVerification(userCredential.user!);

      // context.pushNamed(RouteConstants.otp,
      //     extra: emailController.text);

      // Get.toNamed(AppRoutes.emailVerification, arguments: {
      //   'email': emailController.text.trim(),
      // });


      if (user != null) {
        await sendOtp(phoneNumberController.text.trim(),goRouter);
        // await sendEmailVerification(user);
        // Get.toNamed(AppRoutes.emailVerification, arguments: {
        //   'email': emailController.text.trim(),
        // });
      }

      // Remove Loader
      isLoading.value = false;

      // Show Success Message
      const SnackBar(
        content: Text('Please verify your email address.'),
      );
      print('data saved successfully');

      // Move to Verify Email Screen
      // Get.to(() => VerifyEmailScreen(email: emailController.text.trim()));
    } catch (e, stacktrace) {
      // Remove Loaders
      isLoading.value = false;
      // Show some Generic Error to the user'
      //CM.showSnackBar(message: e.toString());
      print(e.toString());
      print("Stacktrace: $stacktrace");
      SnackBar(
        content: Text(e.toString()),
      );
      //  showSnackBar(context, e.toString(), isError: true);

      throw Exception(e.toString());
    }
  }

  // Future<void> sendOtp(String phoneNumber,BuildContext context) async {
  //   isLoading(true);
  //   print('phone number: $phoneNumber');
  //   await _auth.verifyPhoneNumber(
  //     // phoneNumber: '${phoneController.text.trim()}',
  //     phoneNumber: '+91${phoneNumber}',
  //     verificationCompleted: (PhoneAuthCredential credential) async {
  //       await _auth.signInWithCredential(credential);
  //     },
  //     verificationFailed: (FirebaseAuthException e) {
  //      // Get.snackbar('Error', e.message ?? 'Verification failed');
  //       print(e.message);
  //       throw (e);
  //     },
  //     codeSent: (String verificationId, int? resendToken) {
  //      // context.pushReplacementNamed(RouteConstants.otp,extra: {phoneNumber,verificationId});
  //
  //       context.pushReplacementNamed(RouteConstants.otp,
  //         extra: {
  //           'phoneNumber': phoneNumber,
  //           'verificationId': verificationId,
  //         },);
  //
  //       // context.go(
  //       //   RouteConstants.otp,
  //       //   extra: {
  //       //     'phoneNumber': phoneNumber,
  //       //     'verificationId': verificationId,
  //       //   },
  //       // );
  //
  //       // onCodeSent(verificationId);
  //      // Get.snackbar('OTP Sent', 'OTP has been sent to your phone');
  //     },
  //     timeout: const Duration(seconds: 60),
  //     codeAutoRetrievalTimeout: (String verificationId) {
  //       // this.verificationId.value = verificationId;
  //     },
  //   );
  //   isLoading(false);
  // }

  Future<void> sendOtp(String phoneNumber, GoRouter goRouter) async {
    isLoading(true);
    try {
      print('Phone number: $phoneNumber');

      await _auth.verifyPhoneNumber(
        phoneNumber: '+91$phoneNumber',
        verificationCompleted: (PhoneAuthCredential credential) async {
          await _auth.signInWithCredential(credential);
        },
        verificationFailed: (FirebaseAuthException e) {
          print('Verification failed: ${e.message}');
          throw e;
        },
        codeSent: (String verificationId, int? resendToken) {
          goRouter.goNamed(
            RouteConstants.otp,
            extra: {
              'phoneNumber': phoneNumber,
              'verificationId': verificationId,
            },
          );
        },
        timeout: const Duration(seconds: 60),
        codeAutoRetrievalTimeout: (String verificationId) {
          print('Auto-retrieval timeout: $verificationId');
        },
      );
    } catch (e) {
      print('Error during OTP sending: $e');
      rethrow;
    } finally {
      isLoading(false);
    }
  }


  Future<void> fetchUserData() async {
    try {
      isLoading.value = false;

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        // CM.showSnackBar(
        //   context: context,
        //     message: AppText.noInternetMessage);

        return;
      }

      user.value = await userRepository.fetchUserDetails();
      //user.toString().log("User Data : User Controller");
      //   print('User Data : User Controller ${user.value.user!.email}, ${user.value.status}');

      // this.user.refresh();
    } catch (e) {
      // user(UserModel.empty());

      // CM.showSnackBar(message: e.toString(), context: context);
    } finally {
      //userLoading.value = false;
    }
  }


  void clickOnGoogleSignIn(GoRouter router) async {
    try {
      isLoading.value = true;
      // final isConnected = await NetworkManager.instance.isConnected();
      // if (!isConnected) {
      //   // CM.showSnackBar(
      //   //   message: AppText.noInternetMessage, context: context,
      //   // );
      //   // Remove Loader
      //
      //   isLoading.value = false;
      //   return;
      // }

      var sign= await AuthRepository.instance.signInWIthGoogle(router);
      print('${sign?.user} and ${sign?.credential}');


      isLoading.value = false;


      // CM.showSnackBar(
      //     message:
      //         'Your account has been blocked. For support, kindly reach out to the Mostly Event Team.',
      //     duration: Duration(seconds: 4));

    } catch (e) {
      isLoading.value = false;
      // CM.showSnackBar(context:context,message: e.toString());
      print(e.toString());
    }
  }

}
