import 'dart:convert';

import 'package:financial_wellbeing/core/components/text/fomat_date_time.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:http/http.dart' as http;

import '../../../core/components/snackbar/app_snackbar.dart';
import '../../../core/constant/app_list.dart';
import '../../../core/constant/enum.dart';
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
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController dobController = TextEditingController();

  RxString confirmPasswordError = ''.obs;
  RxBool isPasswordMatching = false.obs;

  var selectedMonthIndex = 0.obs;
  var selectedDayIndex = 0.obs;
  var selectedYearIndex = 0.obs;

  DateTime get selectedDate => DateTime(
    int.parse(AppList.years[selectedYearIndex.value]),
    selectedMonthIndex.value + 1,
    selectedDayIndex.value + 1,
  );

  var errorMessage = ''.obs; // Observable for the error message



  // void clickOnSignUp(GoRouter goRouter, BuildContext context) async {
  //   try {
  //
  //     // Start Loading
  //     isLoading.value = true;
  //     print('Sign Up Clicked ${isLoading.value}');
  //
  //     // Check Internet connectivity
  //     // final isConnected = await NetworkManager.instance.isConnected();
  //     // if (!isConnected) {
  //     //   //SnackBar(content: Text(AppText.noInternetMessage),);
  //     //
  //     //  // Remove Loader
  //     //   isLoading.value = false;
  //     //   return;
  //     // }
  //
  //     // Form Validation
  //
  //     if (!form_Key.currentState!.validate()) {
  //       // Remove Loader
  //       //   context.pushReplacementNamed(RouteConstants.signupScreen);
  //       // SnackBar(content: Text(AppText.noInternetMessage),);
  //       //   showSnackBar(context, "Accept Privacy Policy & Terms of Use", isError: true);
  //       isLoading.value = false;
  //       return;
  //     }
  //     if (phoneNumberController.text != null &&
  //         phoneNumberController.text.isNotEmpty) {
  //
  //
  //       // Register user in the Firebase Authentication & Save user data in the Firebase
  //       // final userCredential =
  //       //     await AuthRepository.instance.registerWithEmailAndPassword(
  //       //   emailController.text.trim(),
  //       //   passwordController.text.trim(),
  //       // );
  //       //
  //       // User? user = userCredential.user;
  //       // // // Create User Model
  //       // final newUser = UserModal(
  //       //   status: true,
  //       //   id: userCredential.user!.uid.toString(),
  //       //   firstName: firstNameController.text.trim(),
  //       //   lastName: lastNameController.text.trim(),
  //       //   email: emailController.text.trim(),
  //       //   phoneNumber: '',
  //       //   dob: dobController.text.toString(),
  //       //   userImage: '',
  //       //   equityForm: Map(),
  //       //   forms: [],
  //       //   address: '',
  //       //   createdAt: DateTime.now().toString(),
  //       //   updatedAt: DateTime.now().toString(),
  //       // );
  //
  //       // Log User Model
  //       // newUser.toString().log("User Model -> onSignup");
  //
  //       // Save Authenticated user data in the Firebase Firestore
  //
  //       // await _db.collection("Users")
  //       //     .doc(newUser.id).set(newUser.toJson());
  //       //print(5);
  //
  //       //await userRepository.saveUserRecord(newUser);
  //
  //       Map<String, dynamic> profileDetails = {
  //         'first_name': firstNameController.text.trim(),
  //         'last_name': lastNameController.text.trim(),
  //         'email': emailController.text.trim(),
  //
  //         'dob': dobController.text.toString(),
  //         'phone_number': phoneNumberController.text,
  //         'password': passwordController.text
  //       };
  //       if (phoneNumberController.text != null) {
  //         await sendOtp(phoneNumberController.text.trim(), goRouter, context,
  //             profileDetails);
  //         // await sendEmailVerification(user);
  //         // Get.toNamed(AppRoutes.emailVerification, arguments: {
  //         //   'email': emailController.text.trim(),
  //         // });
  //       }
  //       isLoading.value = false;
  //       // Remove Loader
  //     //  isLoading.value = false;
  //
  //       // Show Success Message
  //       // const SnackBar(
  //       //   content: Text('Please verify your email address.'),
  //       // );
  //       // print('data saved successfully');
  //
  //       // Move to Verify Email Screen
  //       // Get.to(() => VerifyEmailScreen(email: emailController.text.trim()));
  //     } else {
  //       AppSnackBar.showSnackbar(
  //           context: context,
  //           title: 'Enter phone number',
  //           type: SnackbarType.error);
  //       isLoading.value = false;
  //     }
  //   } catch (e, stacktrace) {
  //     // Remove Loaders
  //     isLoading.value = false;
  //     // Show some Generic Error to the user'
  //     //CM.showSnackBar(message: e.toString());0
  //     print(e.toString());
  //     print("Stacktrace: $stacktrace");
  //
  //     AppSnackBar.showSnackbar(
  //         context: context, title: e.toString(), type: SnackbarType.error);
  //     //  showSnackBar(context, e.toString(), isError: true);
  //
  //     throw Exception(e.toString());
  //   }
  // }

  void clickOnSignUp(GoRouter goRouter, BuildContext context) async {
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
      if (phoneNumberController.text != null &&
          phoneNumberController.text.isNotEmpty) {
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
          lastName: lastNameController.text.trim(),
          email: emailController.text.trim(),
          phoneNumber: '',
          //dob: dobController.text.toString(),
          dob: FormatDateTime.formatDate(selectedDate.toString()),
          userImage: '',
          equityForm: Map(),
          forms: [],
          address: '',
          createdAt: DateTime.now().toString(),
          updatedAt: DateTime.now().toString(),
        );

        // Log User Model
        // newUser.toString().log("User Model -> onSignup");

        // Save Authenticated user data in the Firebase Firestore

        // await _db.collection("Users")
        //     .doc(newUser.id).set(newUser.toJson());
        print(5);

        await userRepository.saveUserRecord(newUser);
        //  AuthRepository.instance.screenRedirect();

        //  await sendEmailVerification(userCredential.user!);

        // context.pushNamed(RouteConstants.otp,
        //     extra: emailController.text);

        // Get.toNamed(AppRoutes.emailVerification, arguments: {
        //   'email': emailController.text.trim(),
        // });

        Map<String, dynamic> profileDetails = {
          'phone_number': phoneNumberController.text,
        //   'first_name': firstNameController.text.trim(),
        //   'last_name': lastNameController.text.trim(),
        //   'dob': dobController.text,
        //   'email': emailController.text
         };


        print('this is signup controller $profileDetails and ${FirebaseAuth.instance.currentUser!.uid}');
        if (user != null) {
          await sendOtp(phoneNumberController.text.trim(), goRouter, context,
              profileDetails);
        }

        // Remove Loader
        isLoading.value = false;

        // Show Success Message
        // const SnackBar(
        //   content: Text('Please verify your email address.'),
        // );
        print('data saved successfully');

        // Move to Verify Email Screen
        // Get.to(() => VerifyEmailScreen(email: emailController.text.trim()));
      } else {
        AppSnackBar.showSnackbar(
            context: context,
            title: 'Enter phone number',
            type: SnackbarType.error);
        isLoading.value = false;
      }
    } catch (e, stacktrace) {
      // Remove Loaders
      isLoading.value = false;
      // Show some Generic Error to the user'
      //CM.showSnackBar(message: e.toString());0
      print(e.toString());
      print("Stacktrace: $stacktrace");

      AppSnackBar.showSnackbar(
          context: context, title: e.toString(), type: SnackbarType.error);
      //  showSnackBar(context, e.toString(), isError: true);

      throw Exception(e.toString());
    }
  }

  Future<void> sendOtp(String phoneNumber, GoRouter goRouter,
      BuildContext context, Map<String, dynamic> userData) async {
    isLoading(true);
    try {
      print('otp sending to $phoneNumber');
      await _auth.verifyPhoneNumber(
        phoneNumber: '$phoneNumber',
        // phoneNumber: '+1$phoneNumber',
        verificationCompleted: (PhoneAuthCredential credential) async {
          await _auth.signInWithCredential(credential);
        },
        verificationFailed: (FirebaseAuthException e) {
          // AppSnackBar.showSnackbar(context: context, title: e.message!,
          // type: SnackbarType.error);
          AppSnackBar.showToast(message: e.message!);
          print('Verification failed: ${e.message}');
          throw e;
        },
        codeSent: (String verificationId, int? resendToken) {
          print('Code sent: $verificationId');
          goRouter.goNamed(
            RouteConstants.otp,
            extra: {
              'phoneNumber': phoneNumber,
              'verificationId': verificationId,
              'user': userData,
            },
          );
        },
        timeout: const Duration(seconds: 60),
        codeAutoRetrievalTimeout: (String verificationId) {
          print('Auto-retrieval timeout: $verificationId');
        },
      );
      isLoading.value = false;
    } catch (e) {
      print('Error during OTP sending: $e');

      AppSnackBar.showToast(message: e.toString());
      rethrow;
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
      print('User Data : User Controller ${user.value.email}, ${user.value.status}');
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

      var sign = await AuthRepository.instance.signInWIthGoogle(router);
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

  // Future<void> clickOnFacebookLogin(GoRouter router) async {
  //   print(1);
  //   final LoginResult result = await FacebookAuth.instance.login(
  //     permissions: ['email', 'public_profile'],
  //   );
  //
  //
  //   final OAuthCredential facebookAuthCredential = FacebookAuthProvider.credential(result.accessToken!.tokenString);
  //
  //   final UserCredential userCredential = await _auth.signInWithCredential(facebookAuthCredential);
  //   print(6);
  //   final User? user = userCredential.user;
  //
  //   print(' --------${user?.email} and ${user?.displayName} , ${user?.phoneNumber}');
  //   print(7);
  //   print(2);
  //   if (result.status == LoginStatus.success) {
  //     final userData = await FacebookAuth.instance.getUserData();
  //     print("Logged in: ${userData}");
  //   } else if (result.status == LoginStatus.failed) {
  //     print("Login failed: ${result.message}");
  //   } else if (result.status == LoginStatus.cancelled) {
  //     print("Login cancelled by user.");
  //   }
  // }
  Future<void> clickOnFacebookLogin(GoRouter router) async {
    try {
      print('Attempting Facebook login...');

      // Request Facebook Login
      final LoginResult result = await FacebookAuth.instance.login(
        loginTracking: LoginTracking.enabled,
        permissions: [
          'email',
          'public_profile'
        ], // Request required permissions
      );

      if (result.accessToken == null) {
        return null;
      }

      // Handle Facebook login result
      //   print('access toekn ${result.accessToken?.tokenString}');

      if (result.status == LoginStatus.success) {
        print('Facebook login successful.');

        // Retrieve the access token
        final accessToken = result.accessToken;
        if (accessToken == null) {
          throw Exception("Access token is null");
        }
        print(1);

        // Use the Facebook access token to create Firebase credential
        final OAuthCredential facebookAuthCredential =
            FacebookAuthProvider.credential(accessToken.tokenString);
        print(2);
        // Sign in with Firebase using the Facebook credential
        final UserCredential userCredential = await FirebaseAuth.instance
            .signInWithCredential(facebookAuthCredential);
        print(3);
        // Get the Firebase user
        final User? user = userCredential.user;

        print(4);
        print(user?.email);
        if (user == null) {
          throw Exception("Firebase user is null");
        }
        print(5);
        print('Firebase login successful: ${user.email}, ${user.displayName}');

        // Fetch additional user data from Facebook if required
        final userData = await FacebookAuth.instance.getUserData();
        print('User data from Facebook: $userData');

        // Perform app-specific navigation or operations here
        // router.go('/home');
      } else if (result.status == LoginStatus.failed) {
        print("Facebook login failed: ${result.message}");
      } else if (result.status == LoginStatus.cancelled) {
        print("Facebook login cancelled by user.");
      }
    } catch (e) {
      print('Error during Facebook login: $e');
    }
  }

  // Future<void> clickOnAppleLogin(GoRouter router) async {
  //   try {
  //     final appleProvider = AppleAuthProvider();
  //     final userCredencials=  await FirebaseAuth.instance.signInWithCredential(appleProvider.);
  //
  //           final credential = await SignInWithApple.getAppleIDCredential(
  //             scopes: [
  //               AppleIDAuthorizationScopes.email,
  //               AppleIDAuthorizationScopes.fullName,
  //             ],
  //           );
  //
  //           print(credential);
  //
  //
  //   }catch(e){
  //     throw Exception(e);
  //   }}

  Future<void> clickOnSignInWithApple(
      GoRouter router, BuildContext context) async {
    isLoading.value = true;
    // final appleCredential = await SignInWithApple.getAppleIDCredential(
    //   scopes: [
    //     AppleIDAuthorizationScopes.email,
    //     AppleIDAuthorizationScopes.fullName,
    //   ],
    // );
    //
    // // Create OAuth credential for Firebase
    // final oauthCredential = OAuthProvider("apple.com").credential(
    //   idToken: appleCredential.identityToken,
    //   accessToken: appleCredential.authorizationCode,
    // );
    //
    // // Sign in to Firebase
    // final userCredential =
    // await FirebaseAuth.instance.signInWithCredential(oauthCredential);
    //
    // //router.goNamed(RouteConstants.bottomNavigation);
    // router.goNamed(RouteConstants.editProfileScreen);
    //
    //
    //
    // print("User signed in: ${userCredential.user}");
    var sign = await AuthRepository.instance.signInWIthApple(router, context);
    print('${sign?.user} and ${sign?.credential}');
    isLoading.value = false;
  }

  Future<void> authenticateWithFirebase(
      String linkedInUid, String email, String name) async {
    // Function URL
    final String functionUrl =
        'https://us-central1-eastern-archive-443223-k6.cloudfunctions.net/generateCustomToken';

    try {
      // Call the backend function
      final response = await http.post(
        Uri.parse(functionUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'uid': linkedInUid, // LinkedIn UID
          'email': email, // User email
          'name': name, // Full name
        }),
      );

      if (response.statusCode == 200) {
        final customToken = jsonDecode(response.body)['customToken'];

        // Authenticate with Firebase using the custom token
        await FirebaseAuth.instance.signInWithCustomToken(customToken);
        print('User authenticated with Firebase!');
      } else {
        print('Error: ${response.body}');
      }
    } catch (e) {
      print('Error during Firebase authentication: $e');
    }
  }
}
