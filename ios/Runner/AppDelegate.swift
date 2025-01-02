import Flutter
import UIKit
import UserNotifications
//import FacebookCore
import FBSDKCoreKit // Import Facebook SDK

@main
@objc class AppDelegate: FlutterAppDelegate {
//@UIApplicationMain
//class AppDelegate: UIResponder, UIApplicationDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

 //  FirebaseApp.configure()
    // Initialize Facebook SDK

    ApplicationDelegate.shared.application(
        application,
        didFinishLaunchingWithOptions: launchOptions
    )

    // Register for push notifications
    requestPushNotificationPermission()

    // Register Flutter plugins
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  // Handle URL schemes for Facebook login redirection
  override func application(
    _ app: UIApplication,
    open url: URL,
    options: [UIApplication.OpenURLOptionsKey: Any] = [:]
  ) -> Bool {
    // Handle Facebook login redirection
    if ApplicationDelegate.shared.application(
      app,
      open: url,
      sourceApplication: options[UIApplication.OpenURLOptionsKey.sourceApplication] as? String,
      annotation: options[UIApplication.OpenURLOptionsKey.annotation]
    ) {
      return true
    }
    return super.application(app, open: url, options: options)
  }

  // Request push notification permission for iOS
  func requestPushNotificationPermission() {
    UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
      if granted {
        print("Push notification permission granted")
      } else {
        print("Push notification permission denied")
      }
    }
    // Register for remote notifications
    UIApplication.shared.registerForRemoteNotifications()
  }

  // Handle the push notification when the app is in the foreground
  override func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    willPresent notification: UNNotification,
    withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
  ) {
    // Show notification when app is in the foreground
    completionHandler([.alert, .badge, .sound])
  }

  // Handle the push notification when the app is in the background or terminated
  override func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    didReceive response: UNNotificationResponse,
    withCompletionHandler completionHandler: @escaping () -> Void
  ) {
    // Handle user tapping on the notification
    print("User tapped on notification: \(response.notification.request.content.body)")
    completionHandler()
  }
}
