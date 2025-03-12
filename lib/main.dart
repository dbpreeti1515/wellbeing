import 'dart:developer';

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
import 'package:showcaseview/showcaseview.dart';
import 'core/constant/app_sizer.dart';
import 'core/network/network_manager.dart';
import 'core/routes/app_routes.dart';
import 'core/utils/initial_bindings.dart';
import 'data/repositories/auth/auth_repository.dart';
import 'features/home_screen/views/screen/home_screen.dart';
import 'features/mortgage_form/controllers/mortgage_form_controller.dart';
import 'features/navigation menu/view/widget/navigation_menu_widget.dart';
import 'features/sign_up/views/screen/linkedInScreen.dart';
import 'theme/theme_helper.dart';

import 'dart:io';

final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
//  await Get.put(NetworkManager()); // Registers the NetworkManager immediately

  await _initializeFirebaseAndStorage();
  // Initialize InitialBindings (GetX Bindings)
  InitialBindings().dependencies();

  // Set preferred orientations
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Get.put(LocationController());

  /// -- Initialize Firebase & Autheantication Repository

  //

  //Request permission to receive notifications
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
  //Get.put(AuthController());

  scaffoldMessengerKey:
  scaffoldMessengerKey;
  runApp(
    ShowCaseWidget(
      builder: (context) => MyApp(),
    ),
  );
}

Future<void> _initializeFirebaseAndStorage() async {
  try {
    await Firebase.initializeApp(

            ///options: DefaultFirebaseOptions.currentPlatform
            )
        .then((FirebaseApp value) {
      Get.put(AuthRepository());
    });
    await FirebaseAppCheck.instance.activate(
      androidProvider: AndroidProvider.debug,
      appleProvider: AppleProvider.appAttest,
      webProvider: ReCaptchaV3Provider('recaptcha-v3-site-key'),
    );
    await dotenv.load(fileName: ".env");
    await GetStorage.init('financial_wellbeing');
    final directory = await getApplicationDocumentsDirectory();
    print('Application directory: ${directory.path}');
    print('Initialization complete.');
  } catch (e) {
    print('Error during initialization: $e');
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    bool isBottomNavShowcaseStarted = false; // ✅ Add this flag at the top level

    void onShowcaseComplete(int? index, GlobalKey? key) {
      log("Showcase completed: $index, Key: $key");

      if ((key == homeKey3 || index == 2) && !isBottomNavShowcaseStarted) {
        // ✅ Ensure it runs only once
        log("✅ Starting bottom navigation showcase...");
        isBottomNavShowcaseStarted = true; // ✅ Prevent multiple starts

        Future.delayed(const Duration(milliseconds: 500), () {
          BuildContext? showcaseContext = scaffoldMessengerKey.currentContext;
          log('Showcase context: $showcaseContext');

          if (showcaseContext != null) {
            final showcase = ShowCaseWidget.of(showcaseContext);
            log("ShowCaseWidget context: $showcase");

            if (showcase != null) {
              log("🚀 Bottom Navigation Showcase started successfully!");
              showcase.startShowCase([
                bottomNavKey2,
                bottomNavKey3,
              ]);
            } else {
              log("⚠️ ShowCaseWidget context is null! Cannot start showcase.");
            }
          } else {
            log("⚠️ showcaseContext is NULL. Ensure MaterialApp is wrapped in ShowCaseWidget.");
          }
        });
      }
    }

    return ShowCaseWidget(
      onComplete: onShowcaseComplete,
      builder: (context) => MaterialApp.router(
        builder: (context, child) {
          // Ensure AppRes is initialized with context
          AppRes.init(context);
          return child!;
        },
        scaffoldMessengerKey: scaffoldMessengerKey,
        debugShowCheckedModeBanner: false,
        routeInformationParser: AppRouter.router.routeInformationParser,
        routerDelegate: AppRouter.router.routerDelegate,
        routeInformationProvider: AppRouter.router.routeInformationProvider,
        title: 'Financial Wellbeing App',
        theme: theme,
      ),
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
    print('APNS Token: $apnsToken');
    await Future.delayed(Duration(seconds: 2));

    if (apnsToken != null) {
      print('APNS Token: $apnsToken');
    } else {
      print('APNS Token not available yet.');
    }
  } else {
    print('User declined or has not accepted notification permissions');
  }
}
