import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'core/network/network_manager.dart';
import 'core/routes/app_routes.dart';
import 'core/utils/initial_bindings.dart';
import 'data/repositories/auth/auth_repository.dart';
import 'features/mortgage_form/controllers/mortgage_form_controller.dart';
import 'features/sign_up/views/screen/linkedInScreen.dart';
import 'theme/theme_helper.dart';

import 'dart:io';

final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

void main() async {


   WidgetsFlutterBinding.ensureInitialized();
//  await Get.put(NetworkManager()); // Registers the NetworkManager immediately
 // await InitialBindings().dependencies();



   // try {
   //   await GetStorage.init();
   // } catch (e) {
   //   debugPrint('Error initializing GetStorage: $e');
   // }
  // // FirebaseMessaging messaging = FirebaseMessaging.instance;
  //
   try {
     final directory = await getApplicationDocumentsDirectory();
     print('Application directory: ${directory.path}');
     await GetStorage.init('financial_wellbeing');
   } catch (e) {
     print('Error initializing storage: $e');
   }

   await dotenv.load(fileName: ".env");
   //await dotenv.load();
  //
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Get.put(LocationController());

  /// -- Initialize Firebase & Autheantication Repository
  await Firebase.initializeApp(
    ///options: DefaultFirebaseOptions.currentPlatform
  ).then((FirebaseApp value) {
    Get.put(AuthRepository());
  });
  //
  await FirebaseAppCheck.instance.activate(
    androidProvider: AndroidProvider.debug,
    appleProvider: AppleProvider.appAttest,
    webProvider: ReCaptchaV3Provider('recaptcha-v3-site-key'),  );
  // Request permission to receive notifications
  // NotificationSettings settings = await messaging.requestPermission(
  //   alert: true,
  //   announcement: false,
  //   badge: true,
  //   carPlay: false,
  //   criticalAlert: false,
  //   provisional: false,
  //   sound: true,
  // );

  // if (settings.authorizationStatus == AuthorizationStatus.authorized) {
  //   print('User granted permission');
  //
  //   // Get the token
  //   String? token = await messaging.getToken();
  //   print('FCM Token: $token');
  // } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
  //   print('User granted provisional permission');
  // } else {
  //   print('User declined or has not accepted permission');
  // }

  /// -- Initialize Crashlytics
  // Pass all uncaught "fatal" errors from the framework to Crashlytics
  // FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  // FlutterError.onError = (errorDetails) {
  //   FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  // };
  // // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
  // PlatformDispatcher.instance.onError = (error, stack) {
  //   FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
  //   return true;
  // };

//  await Future.delayed(const Duration(milliseconds: 300));
// Initialize controllers
  Get.lazyPut(() => MortgageFormController());

  getAPNSToken();
  Get.put(AuthController());


  scaffoldMessengerKey: scaffoldMessengerKey;
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routeInformationParser: AppRouter.router.routeInformationParser,
      routerDelegate: AppRouter.router.routerDelegate,
      routeInformationProvider: AppRouter.router.routeInformationProvider,


      title: 'Financial Wellbeing App',
      theme: theme,
    );
  }
}


void getAPNSToken() async {
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  // Request permission for notifications
  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    badge: true,
    sound: true,
  );

  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    // Get the APNS token
    String? apnsToken = await messaging.getAPNSToken();
    if (apnsToken != null) {
      print('APNS Token: $apnsToken');
    } else {
      print('APNS Token not available yet.');
    }
  } else {
    print('User declined or has not accepted notification permissions');
  }
}
class AppLocalStorage {
  late final GetStorage _storage;
  // Singleton instance
  static AppLocalStorage? _instance;
  AppLocalStorage._internal();
  factory AppLocalStorage.instance() {
    _instance ??= AppLocalStorage._internal();
    return _instance!;
  }
  static Future<void> init(String bucketName) async {
    await GetStorage.init(bucketName);
    _instance = AppLocalStorage.instance();
    _instance!._storage = GetStorage(bucketName);
  }
  // Reset AppLocalStorage initialization
  static Future<void> reset() async {
    await AppLocalStorage.instance().clearAll();
    _instance = null;
  }
  //final _storage = GetStorage();
  // Generic method to save data
  Future<void> writeData<T>(String key, T value) async {
    await _storage.write(key, value);
  }
  // Generic method to save data if null
  Future<void> writeDataIfNull<T>(String key, T value) async {
    if (_storage.read(key) == null) {
      await _storage.write(key, value);
    }
  }
  // Generic method to read data
  T? readData<T>(String key) {
    return _storage.read<T>(key);
  }
  // Generic method to remove data
  Future<void> removeData(String key) async {
    await _storage.remove(key);
  }
  // Clear all data in storage
  Future<void> clearAll() async {
    await _storage.erase();
  }
}