import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import 'package:path/path.dart' as Path;

import '../../../core/components/snackbar/app_snackbar.dart';
import '../../../core/constant/enum.dart';
import '../../exceptions/firebase_exception.dart';
import '../../exceptions/format_exception.dart';
import '../../exceptions/platform_exception_handler.dart';

import '../../models/user_modal.dart';
import 'auth_repository.dart';

class UserRepository extends GetxController {
  static UserRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Function to store user data in Firestore.
  Future<void> saveUserRecord(UserModal user) async {
    try {
      await _db.collection("Users").doc(user.id).set(user.toJson());
    } on FirebaseException catch (e) {
      AppSnackBar.showToast(
        message: e.toString(),
      );
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      AppSnackBar.showToast(
        message: _.toString(),
      );
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      AppSnackBar.showToast(
        message: e.toString(),
      );
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      print(e);
      AppSnackBar.showToast(
        message: e.toString(),
      );
      throw 'Something wen wrong. Please try again';
    }
  }

  // Function to fetch store data based on id,
  Future<UserModal> fetchUserDetails() async {
    try {
      final documentSnapshot = await _db
          .collection("Users")
          .doc(AuthRepository.instance.authUser?.uid)
          .get();

      print('this is user id ${AuthRepository.instance.authUser?.uid}  and ${documentSnapshot.exists}');

      if (documentSnapshot.exists) {
        return UserModal.fromSnapshot(documentSnapshot);
      } else {
        return UserModal.empty();
      }
    } on FirebaseException catch (e) {
      AppSnackBar.showToast(
        message: e.toString(),
      );
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      AppSnackBar.showToast(
        message: _.toString(),
      );

      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      AppSnackBar.showToast(
        message: e.toString(),
      );
      throw PlatformExceptionHandler(e.code).message;
    } catch (e, stackTrace) {
      AppSnackBar.showToast(
        message: e.toString(),
      );
      print('feching the data $e $stackTrace');
      print(e);
      throw 'Something wen wrong. Please try again';
    }
  }

  // Update any field in specific Store Collections
  // Future<void> updateSingleField(Map<String, dynamic> json) async {
  //   try {
  //     final String? uid = AuthRepository.instance.authUser?.uid;
  //
  //
  //     if (uid == null || uid.isEmpty) {
  //       throw 'User ID is missing!';
  //     }
  //
  //     final userRef = _db.collection("Users").doc(uid);
  //     final docSnapshot = await userRef.get();
  //
  //     print('${!docSnapshot.exists}  and ${uid}');
  //
  //     if (!docSnapshot.exists) {
  //
  //       print(json['email']);
  //       json.forEach((key, value) {
  //         print('$key: $value');
  //       });
  //       //
  //       print('first Name: ${json['first_name']}');
  //       print('last Name: ${json['last_name']}');
  //       print('Email: ${json['email']}');
  //       print('Phone: ${json['phone_number']}');
  //       print('DOB: ${json['dob']}');
  //
  //
  //
  //
  //
  //       final userCredential =
  //       await AuthRepository.instance.registerWithEmailAndPassword(
  //         json['email'],
  //        json['password'],
  //       );
  //
  //       User? user = userCredential.user;
  //       print('here is user id ${user!.uid} and ${user.email}');
  //       // // Create User Model
  //       final newUser = UserModal(
  //         status: true,
  //         id: userCredential.user!.uid.toString(),
  //         firstName: json['first_name'].toString(),
  //         lastName: json['last_name'].toString(),
  //         email: json['email'].toString(),
  //         phoneNumber: json['phone_number'].toString(),
  //         dob: json['dob'].toString(),
  //         userImage: '',
  //         equityForm: Map(),
  //         forms: [],
  //         address: '',
  //         createdAt: DateTime.now().toString(),
  //         updatedAt: DateTime.now().toString(),
  //       );
  //
  //
  //       print(5);
  //
  //       await saveUserRecord(newUser);
  //
  //
  //
  //       // If the document doesn't exist, create it
  //
  //       print("User document created successfully.");
  //     } else {
  //       // If document exists, update it
  //       await _db
  //               .collection("Users")
  //               .doc(AuthRepository.instance.authUser?.uid)
  //               .update(json)
  //               .then((_) {
  //             print("User data updated successfully");
  //       print("User data updated successfully.");
  //     });
  //     }
  //   } on FirebaseException catch (e, stackTrace) {
  //     AppSnackBar.showToast(message: e.message ?? "An error occurred.");
  //     print('Updating the data failed: $e\n$stackTrace');
  //     throw AppFirebaseException(e.code).message;
  //   } on FormatException catch (e) {
  //     AppSnackBar.showToast(message: e.toString());
  //     throw const FormatExceptionHandler();
  //   } on PlatformException catch (e) {
  //     AppSnackBar.showToast(message: e.message ?? "A platform error occurred.");
  //     throw PlatformExceptionHandler(e.code).message;
  //   } catch (e) {
  //     AppSnackBar.showToast(message: e.toString());
  //     print("Unexpected error: $e");
  //     throw 'Something went wrong. Please try again.';
  //   }
  // }


  Future<void> updateSingleField(Map<String, dynamic> json) async {
    try {print('this is user id ${FirebaseAuth.instance.currentUser!.uid}  and ${json}');
      FirebaseAuth.instance.currentUser!.uid;

      await _db
          .collection("Users")
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .update(json)
          .then((_) {
        print("User data updated successfully");
      });
    } on FirebaseException catch (e) {
      AppSnackBar.showToast(
        message: e.toString(),
      );
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      AppSnackBar.showToast(
        message: _.toString(),
      );
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      AppSnackBar.showToast(
        message: e.toString(),
      );
      throw PlatformExceptionHandler(e.code).message;
    } catch (e,stactrace) {
      AppSnackBar.showToast(
        message: e.toString(),
      );
      print(e);
      throw 'Something wen wrong. Please try again $stactrace $e';
    }
  }


  // Function to remove Store date from firestore.
  Future<void> removeUserRecord(String userId) async {
    try {
      await _db.collection("Users").doc(userId).delete();
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      print(e);
      throw 'Something wen wrong. Please try again';
    }
  }

//Upload any Image
  Future<String> uploadImage(String path, XFile image) async {
    try {
      final ref = FirebaseStorage.instance.ref(path).child(image.name);
      await ref.putFile(File(image.path));
      final url = await ref.getDownloadURL();
      return url;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      print(e);
      throw 'Something wen wrong. Please try again';
    }
  }

// Upload List of Images and Give List of downloaded Urls
  Future<List<String>> uploadImages(List<XFile> images) async {
    List<String> downloadUrls = [];
    for (int i = 0; i < images.length; i++) {
      String url = await uploadImage("Users/KYC/Documents/", images[i]);
      downloadUrls.add(url);
    }
    return downloadUrls;
  }
}
