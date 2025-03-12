// import 'package:get_storage/get_storage.dart';
//
// class AppLocalStorage {
//   late final GetStorage _storage;
//
//   // Singleton instance
//   static AppLocalStorage? _instance;
//
//   AppLocalStorage._internal();
//
//   factory AppLocalStorage.instance() {
//     _instance ??= AppLocalStorage._internal();
//     return _instance!;
//   }
//
//   static Future<void> init(String bucketName) async {
//     await GetStorage.init(bucketName);
//     _instance = AppLocalStorage.instance();
//     _instance!._storage = GetStorage(bucketName);
//   }
//
//   // Reset AppLocalStorage initialization
//   static Future<void> reset() async {
//     await AppLocalStorage.instance().clearAll();
//     _instance = null;
//   }
//
//   //final _storage = GetStorage();
//
//   // Generic method to save data
//   Future<void> saveData<T>(String key, T value) async {
//     await _storage.write(key, value);
//   }
//
//   // Generic method to read data
//   T? readData<T>(String key) {
//     return _storage.read<T>(key);
//   }
//
//   // Generic method to remove data
//   Future<void> removeData(String key) async {
//     await _storage.remove(key);
//   }
//
//   // Clear all data in storage
//   Future<void> clearAll() async {
//     await _storage.erase();
//   }
// }
//
//
// /// *** *** *** *** *** Example *** *** *** *** *** ///
//
// // LocalStorage localStorage = LocalStorage();
// //
// // // Save data
// // localStorage.saveData('username', 'JohnDoe');
// //
// // // Read data
// // String? username = localStorage.readData<String>('username');
// // print('Username: $username'); // Output: Username: JohnDoe
// //
// // // Remove data
// // localStorage.removeData('username');
// //
// // // Clear all data
// // localStorage.clearAll();
//
import 'package:get_storage/get_storage.dart';

class AppLocalStorage {
  late final GetStorage _storage;
  static AppLocalStorage? _instance;

  AppLocalStorage._internal(String bucketName) {
    _storage = GetStorage(bucketName);
  }

  /// Returns the singleton instance of `AppLocalStorage`
  factory AppLocalStorage.instance() {
    if (_instance == null) {
      throw Exception("AppLocalStorage has not been initialized. Call `AppLocalStorage.init(bucketName)` first.");
    }
    return _instance!;
  }

  /// Initializes GetStorage with a specified bucket name.
  static Future<void> init(String bucketName) async {
    await GetStorage.init(bucketName);
    _instance = AppLocalStorage._internal(bucketName);
  }

  /// Clears all stored data and resets the instance.
  static Future<void> reset() async {
    if (_instance != null) {
      await _instance!.clearAll();
      _instance = null;
    }
  }

  /// Saves data to local storage.
  Future<void> saveData<T>(String key, T value) async {
    await _storage.write(key, value);
  }

  /// Reads data from local storage.
  T? readData<T>(String key) {
    return _storage.read<T>(key);
  }

  /// Removes a specific key from storage.
  Future<void> removeData(String key) async {
    await _storage.remove(key);
  }

  /// Clears all stored data.
  Future<void> clearAll() async {
    await _storage.erase();
  }
}
