# financial_wellbeing

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

# Flutter Project Setup Guide
 This guide covers the complete setup from installing tools to running your Flutter app on Android and iOS devices, along with Firebase integration.

## Prerequisites
Ensure you have the following tools installed on your system:
- [Flutter SDK](https://flutter.dev/docs/get-started/install)
- [Android Studio](https://developer.android.com/studio)
- [Xcode](https://developer.apple.com/xcode/) (for iOS development)
- A device or emulator for testing

---

## 1. Installing Flutter

### macOS & Windows
1. Download the latest [Flutter SDK](https://flutter.dev/docs/get-started/install).
2. Extract the files and add Flutter to your system PATH.
3. Run the following command to verify installation:
   ```bash
   flutter doctor
   ```

Ensure there are no critical issues reported.

---

## 2. Setting Up Android Studio

1. Download and install [Android Studio](https://developer.android.com/studio).
2. Open Android Studio and install the following:
   - Android SDK
   - Android Virtual Device (AVD) for testing
3. Configure Flutter and Dart plugins:
   - Go to **Preferences → Plugins**
   - Search for **Flutter** and **Dart** plugins and install them.

### Set Environment Variable (macOS/Linux)
```bash
export PATH="$PATH:/path/to/flutter/bin"
```

---

## 3. Setting Up Xcode (For iOS Development)

1. Install [Xcode](https://developer.apple.com/xcode/) from the App Store.
2. Open Xcode and accept the license agreement:
   ```bash
   sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
   sudo xcodebuild -runFirstLaunch
   ```
3. Install CocoaPods (for dependency management):
   ```bash
   sudo gem install cocoapods
   ```

### Enabling iOS Simulator
- Open Xcode
- Select **Window > Devices and Simulators**
- Start the desired simulator for testing.

---

## 4. Configuring Firebase for Flutter

### Step 1: Create a Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com/).
2. Create a new project and enable **Analytics**.

### Step 2: Add Firebase to Your App
#### Android
1. Add the **Android package name** (from `android/app/build.gradle`).
2. Download the `google-services.json` file.
3. Place it in `android/app/`.

#### iOS
1. Add the **iOS bundle identifier** (from Xcode `Runner/Info.plist`).
2. Download the `GoogleService-Info.plist` file.
3. Place it in the `ios/Runner` directory.

### Step 3: Add Firebase SDK to Flutter
Add the required dependencies to your `pubspec.yaml` file:
```yaml
firebase_core: latest_version
firebase_auth: latest_version
cloud_firestore: latest_version
```
Run:
```bash
flutter pub get
```



---

## 4. Running the Flutter Project
### Android
```bash
flutter run -d android
```

### iOS
```bash
flutter run -d ios
```

---

## 5. Building the App for Production
### Android (APK)
```bash
flutter build apk --release
```

### iOS (IPA)
```bash
flutter build ios --release
```

---

## 6. Troubleshooting
- Run `flutter doctor` for setup issues.
- Ensure the correct device is connected and recognized.
- Check for proper Firebase configurations and file placements.

---

## 7. Additional Resources
- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Documentation](https://firebase.google.com/docs)
- https://www.youtube.com/watch?v=kLpFZm_3Epk 



