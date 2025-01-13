//
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart'; // For showing Snackbar
// import 'package:get_storage/get_storage.dart';
//
// class NotificationService {
//   final FirebaseMessaging _messaging = FirebaseMessaging.instance;
//   final GetStorage _storage = GetStorage();
//
//   // Define the platform channel
//   static const MethodChannel _channel = MethodChannel('com.example.notification/sound');
//
//   String? token;
//
//   // Initialize notifications by requesting minimal necessary permissions
//   Future<void> initializeNotifications() async {
//     NotificationSettings settings = await _messaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//
//     // Check if permission is granted
//     if (settings.authorizationStatus == AuthorizationStatus.authorized ||
//         settings.authorizationStatus == AuthorizationStatus.provisional) {
//       await _getToken();
//       _listenToForegroundNotifications();
//     } else {
//       print('User declined or has not accepted permission');
//     }
//   }
//
//   Future<void> _getToken() async {
//     try {
//       token = await _messaging.getToken();
//       if (token != null) {
//         print('FCM Token: $token');
//         _storeToken(token!);
//       }
//     } catch (e) {
//       print('Error fetching FCM token: $e');
//     }
//   }
//
//   void storeDeviceToken(String user) async {
//     final userRef = FirebaseFirestore.instance.collection('Users').doc(user);
//     userRef.update({
//       'device_token': FieldValue.arrayUnion([token ?? ''])
//     });
//   }
//
//   void _storeToken(String token) {
//     _storage.write('device_token', token);
//   }
//
//   String? getStoredToken() {
//     return _storage.read<String>('device_token');
//   }
//
//   // Listen for foreground notifications and trigger native sound playback
//   void _listenToForegroundNotifications() {
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       print('Received a foreground message: ${message.notification?.title}');
//
//       if (message.notification != null) {
//         _playNativeSound(); // Call native method to play sound
//         _showSnackbar(
//           message.notification!.title ?? 'Notification',
//           message.notification!.body ?? 'You have received a new message',
//         );
//       }
//     });
//   }
//
//   // Play sound using native platform (Android or iOS)
//   Future<void> _playNativeSound() async {
//     try {
//       await _channel.invokeMethod('playSound');
//     } on PlatformException catch (e) {
//       print('Failed to play sound: $e');
//     }
//   }
//
//   void _showSnackbar(String title, String body) {
//     Get.snackbar(
//       title,
//       body,
//       snackPosition: SnackPosition.TOP,
//       duration: Duration(seconds: 5),
//     );
//   }
// }
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart'; // For showing Snackbar
import 'package:get_storage/get_storage.dart';

class NotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  final GetStorage _storage = GetStorage();

  // Define the platform channel for native sound playback
  static const MethodChannel _channel = MethodChannel('com.example.notification/sound');

  String? token;

  // Initialize notifications by requesting minimal necessary permissions
  Future<void> initializeNotifications() async {
    NotificationSettings settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    // Check if permission is granted
    if (settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional) {
      await _getToken();
      _listenToForegroundNotifications();
      _listenForTokenRefresh(); // Listen for token refresh events
    } else {
      print('User declined or has not accepted permission');
    }
  }

  // Fetch and store FCM token locally and in Firestore
  Future<void> _getToken() async {
    try {
      token = await _messaging.getToken();
      if (token != null) {
        print('FCM Token: $token');
        _storeToken(token!); // Store token locally
        await storeDeviceToken('user_id'); // Update Firestore with the new token
      }
    } catch (e) {
      print('Error fetching FCM token: $e');
    }
  }

  // Store FCM token in Firestore
  Future<void> storeDeviceToken(String user) async {
    final userRef = FirebaseFirestore.instance.collection('Users').doc(user);

    // Fetch current tokens from Firestore
    DocumentSnapshot userDoc = await userRef.get();
    List<dynamic>? currentTokens = userDoc['device_token'] as List<dynamic>?;
 //  print('list of tokens ${userDoc['device_token']}');

    // Add only valid tokens, avoiding duplicates
    if (currentTokens != null) {
      currentTokens.removeWhere((t) => t == token); // Remove duplicates

      // Add the latest token
      if (!currentTokens.contains(token)) {
        currentTokens.add(token);
      }

      // Update Firestore document with the valid tokens
      await userRef.update({
        'device_token': currentTokens,
      });
    } else {
      // If no tokens are present, create a new list
      await userRef.set({
        'device_token': [token],
      }, SetOptions(merge: true));
    }
  }

  // Store the token in GetStorage locally
  void _storeToken(String token) {
    _storage.write('device_token', token);
  }

  // Retrieve stored token from GetStorage
  String? getStoredToken() {
    return _storage.read<String>('device_token');
  }

  // Listen for foreground notifications and play a native sound
  void _listenToForegroundNotifications() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Received a foreground message: ${message.notification?.title}');

      if (message.notification != null) {
        _playNativeSound(); // Call native method to play sound
        _showSnackbar(
          message.notification!.title ?? 'Notification',
          message.notification!.body ?? 'You have received a new message',
        );
      }
    });
  }

  // Listen for token refresh and update Firestore when token is refreshed
  void _listenForTokenRefresh() {
    _messaging.onTokenRefresh.listen((newToken) async {
      print('FCM Token refreshed: $newToken');
      token = newToken;
      _storeToken(token!); // Store the new token locally
      await storeDeviceToken('user_id'); // Update Firestore with the new token
    });
  }

  // Play sound using native platform (Android or iOS)
  Future<void> _playNativeSound() async {
    try {
      await _channel.invokeMethod('playSound');
    } on PlatformException catch (e) {
      print('Failed to play sound: $e');
    }
  }

  // Show a Snackbar for notifications
  void _showSnackbar(String title, String body) {
    Get.snackbar(
      title,
      body,
      snackPosition: SnackPosition.TOP,
      duration: Duration(seconds: 5),
    );
  }
}
