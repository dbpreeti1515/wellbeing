import Flutter
import UIKit
import UserNotifications
@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Register for push notifications
    requestPushNotificationPermission()
    // Register Flutter plugins
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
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