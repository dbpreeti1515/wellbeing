import 'package:financial_wellbeing/core/components/snackbar/app_snackbar.dart';
import 'package:financial_wellbeing/data/models/user_modal.dart';
import 'package:financial_wellbeing/features/home_screen/controllers/home_screen_controller.dart';
import 'package:financial_wellbeing/features/settings/controllers/settingController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/common/common_method.dart';
import '../../../core/constant/app_text.dart';
import '../../../core/network/network_manager.dart';
import '../../../core/routes/route_constant.dart';
import '../../../data/repositories/auth/user_repository.dart';

class EditProfileController extends GetxController {

  static EditProfileController get instance=>EditProfileController();
  final homeScreenController = Get.put(HomeScreenController());

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();

  final TextEditingController dobController = TextEditingController();
  final TextEditingController streetAddressController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final userRepository = Get.put(UserRepository());
  final settingController = Get.put(SettingController());

  var selectedDate = ''.obs;
  RxBool isLoading = false.obs;
  RxBool isProfileImageLoading = false.obs;
  final ImagePicker _picker = ImagePicker();
  RxnString pickedImagePath = RxnString();
  var pickedFile ;



  void setSelectedDate(String date) {
    selectedDate.value = date;
  }
  
  @override
  void onInit() {
    print(homeScreenController.user.value.email);
    firstNameController.text = homeScreenController.user.value.firstName??'';
    lastNameController.text = homeScreenController.user.value.lastName??'';
    emailController.text = homeScreenController.user.value.email??'';
    streetAddressController.text = homeScreenController.user.value.address??'';
    dobController.text = homeScreenController.user.value.dob??'';
    phoneNumberController.text = homeScreenController.user.value.phoneNumber??'';


    super.onInit();
  }
  void clickEditProfileImage(BuildContext context) async {
    try {
      isProfileImageLoading.value = true;
       pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        pickedImagePath.value = pickedFile.path; // Set the picked image path
      }
    } catch (e) {
      CM.showSnackBar(message: e.toString(), context: context);
    } finally {
      isProfileImageLoading.value = false;
    }
  }



  void clickOnUpdateProfile(BuildContext context, GoRouter goRouter) async {
    try {
      // Start Loading
      isLoading.value = true;

      // Validate Form
      if (!formKey.currentState!.validate()) {
        isLoading.value = false;
        return;
      }

      // Check if a new image was picked and upload it
      String? imageUrl;
      if (pickedFile != null) {
        imageUrl = await userRepository.uploadImage('Users/Images/Profile', pickedFile);
      }

      // Create an updated UserModal instance
      UserModal updatedUser = UserModal(
        id: homeScreenController.user.value.id,
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        email: emailController.text.trim(),
        phoneNumber: phoneNumberController.text.trim(),
        dob: dobController.text.trim(),
        address: streetAddressController.text.trim(),
        updatedAt: DateTime.now().toString(),
        userImage: imageUrl ?? homeScreenController.user.value.userImage,
      );

      // Convert the updated user to JSON
      Map<String, dynamic> profileDetails = updatedUser.toJson();

      // Update Firestore document
      await userRepository.updateSingleField(profileDetails);

      // Show Success Message
      AppSnackBar.showToast(message:  'Profile updated successfully');
      // CM.showSnackBar(
      //   message: 'Profile updated successfully',
      //   context: context,
      // );

      // Update Local User Data
      homeScreenController.user.value = updatedUser;

      // Update UI and navigate back
      settingController.updateUserProfile();
      context.go('/home_screen?index=3');

      // Stop Loading
      isLoading.value = false;
    } catch (e, stackTrace) {
      // Handle Errors
      isLoading.value = false;
      print('Error updating profile: $e');
      print('StackTrace: $stackTrace');
      CM.showSnackBar(message: 'Error updating profile: ${e.toString()}', context: context);
    }
  }

}
