// import 'dart:convert';
//
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get_rx/src/rx_types/rx_types.dart';
// import 'package:get/get_state_manager/src/simple/get_controllers.dart';
//
// import 'package:http/http.dart' as http;
//
//
// class AuthService {
//   static const String functionUrl =
//       'https://us-central1-eastern-archive-443223-k6.cloudfunctions.net/generateCustomToken';
//
//   static Future<void> authenticateWithFirebase(String uid, String email, String name) async {
//     try {
//       final response = await http.post(
//         Uri.parse(functionUrl),
//         headers: {'Content-Type': 'application/json'},
//         body: jsonEncode({
//           'uid': uid,
//           'email': email,
//           'name': name,
//         }),
//       );
//
//       if (response.statusCode == 200) {
//         final customToken = jsonDecode(response.body)['customToken'];
//         await FirebaseAuth.instance.signInWithCustomToken(customToken);
//         print('User authenticated with Firebase successfully!');
//       } else {
//         print('Error: ${response.body}');
//       }
//     } catch (e) {
//       print('Error authenticating with Firebase: $e');
//     }
//   }
// }
//
// class LinkedInAuthScreen extends StatelessWidget {
//   final String redirectUrl = 'https://eastern-archive-443223-k6.firebaseapp.com/__/auth/handler';
//   final String clientId = '86imhq5cp0c3xh';
//   final String clientSecret = 'WPL_AP1.qrB2fpOTuVBOtuYw.Nk648A==';
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('LinkedIn Login'),
//       ),
//       body: LinkedInUserWidget(
//         appBar: AppBar(title: Text('LinkedIn Login')),
//         redirectUrl: redirectUrl,
//         clientId: clientId,
//         clientSecret: clientSecret,
//         //
//         // projection: [
//         //   'id',
//         //   'firstName',
//         //   'lastName',
//         //   'emailAddress',
//         // ],
//         onGetUserProfile: (UserSucceededAction linkedInUser){
//           print('Access token ${linkedInUser.user.token}');
//           print('First name: ${linkedInUser.user.givenName}');
//           print('Last name: ${linkedInUser.user.familyName}');
//         },
//
//
//         //     (LinkedInUserModel user) async {
//         //   final uid = user.userId;
//         //   final email = user.email?.elements?[0]?.handleDeep?.emailAddress ?? '';
//         //   final name =
//         //       '${user.firstName?.localized?.label ?? ''} ${user.lastName?.localized?.label ?? ''}';
//         //
//         //   // Authenticate with Firebase
//         //   await AuthService.authenticateWithFirebase(uid, email, name);
//         // },
//         onError: (UserFailedAction error) {
//           print('Error during LinkedIn login: ${error.toString()}');
//         },
//       ),
//     );
//   }
// }
//
//
//
//
// class AuthController extends GetxController {
//   var user = Rxn<User>();
//
//   @override
//   void onInit() {
//     super.onInit();
//     user.bindStream(FirebaseAuth.instance.authStateChanges());
//   }
//
//   void signOut() async {
//     await FirebaseAuth.instance.signOut();
//   }
// }



