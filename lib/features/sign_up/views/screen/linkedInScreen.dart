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
import 'dart:convert';
import 'package:flutter_web_auth/flutter_web_auth.dart';
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart';

class LinkedInAuthService {
  // static const String clientId = '<YOUR_CLIENT_ID>';
  // static const String clientSecret = '<YOUR_CLIENT_SECRET>';
  // static const String redirectUrl = '<YOUR_REDIRECT_URL>';
    final String redirectUrl = 'https://eastern-archive-443223-k6.firebaseapp.com/__/auth/handler';
  final String clientId = '86imhq5cp0c3xh';
  final String clientSecret = 'WPL_AP1.qrB2fpOTuVBOtuYw.Nk648A==';
  static const String authUrl = 'https://www.linkedin.com/oauth/v2/authorization';
  static const String tokenUrl = 'https://www.linkedin.com/oauth/v2/accessToken';
  static const String profileUrl = 'https://api.linkedin.com/v2/me';
  static const String emailUrl = 'https://api.linkedin.com/v2/emailAddress?q=members&projection=(elements*(handle~))';

  Future<void> signInWithLinkedIn() async {
    try {
      // Step 1: Start OAuth 2.0 Authorization
      final authResponse = await FlutterWebAuth.authenticate(
        url: '$authUrl?response_type=code'
            '&client_id=$clientId'
            '&redirect_uri=$redirectUrl'
            '&scope=r_liteprofile%20r_emailaddress',
        callbackUrlScheme: 'https', // Must match the redirect URL scheme
      );

      // Extract authorization code from the response
      final code = Uri.parse(authResponse).queryParameters['code'];

      // Step 2: Exchange Authorization Code for Access Token
      final tokenResponse = await http.post(
        Uri.parse(tokenUrl),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          'grant_type': 'authorization_code',
          'code': code!,
          'redirect_uri': redirectUrl,
          'client_id': clientId,
          'client_secret': clientSecret,
        },
      );

      final accessToken = jsonDecode(tokenResponse.body)['access_token'];

      // Step 3: Fetch User Profile
      final profileResponse = await http.get(
        Uri.parse(profileUrl),
        headers: {'Authorization': 'Bearer $accessToken'},
      );
      final profileData = jsonDecode(profileResponse.body);

      final uid = profileData['id'];
      final firstName = profileData['localizedFirstName'];
      final lastName = profileData['localizedLastName'];

      // Step 4: Fetch User Email (Optional, if you need the user's email)
      final emailResponse = await http.get(
        Uri.parse(emailUrl),
        headers: {'Authorization': 'Bearer $accessToken'},
      );
      final emailData = jsonDecode(emailResponse.body);
      final email = emailData['elements'][0]['handle~']['emailAddress'];

      // Step 5: Authenticate with Firebase
      await _authenticateWithFirebase(uid, email, '$firstName $lastName');
    } catch (e) {
      print('Error during LinkedIn sign-in: $e');
    }
  }

  Future<void> _authenticateWithFirebase(String uid, String email, String name) async {
    const String functionUrl = '<YOUR_CLOUD_FUNCTION_URL>';

    final response = await http.post(
      Uri.parse(functionUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'uid': uid, 'email': email, 'name': name}),
    );

    if (response.statusCode == 200) {
      final customToken = jsonDecode(response.body)['customToken'];
      await FirebaseAuth.instance.signInWithCustomToken(customToken);
      print('Successfully signed in with LinkedIn and Firebase');
    } else {
      print('Failed to authenticate with Firebase: ${response.body}');
    }
  }
}
