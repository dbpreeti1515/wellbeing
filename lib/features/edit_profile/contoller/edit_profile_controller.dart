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
  final homeScreenController = HomeScreenController.instance;

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();

  final TextEditingController dobController = TextEditingController();
  final TextEditingController streetAddressController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final userRepository = Get.put(UserRepository());
  final settingController = SettingController.instance;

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
    print(homeScreenController.user.email);
    firstNameController.text = homeScreenController.user.firstName??'';
    lastNameController.text = homeScreenController.user.lastName??'';
    emailController.text = homeScreenController.user.email??'';
    streetAddressController.text = homeScreenController.user.address??'';
    dobController.text = homeScreenController.user.dob??'';
    phoneNumberController.text = homeScreenController.user.phoneNumber??'';

    print('profile image ${homeScreenController.user.userImage}');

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



  void clickOnUpdateProfile(BuildContext context,GoRouter goRouter) async {
    try {
      // Start Loading
      isLoading.value = true;

      print(1);
      // Check Internet connectivity
      // final isConnected = await NetworkManager.instance.isConnected();
      // if (!isConnected) {
      //   AppSnackBar.showError(context, title: AppText.noInternetMessage);
      //   CM.showSnackBar(
      //     message: AppText.noInternetMessage,context: context
      //   );
      //   // Remove Loader
      //   isLoading.value = false;
      //   return;
      // }
      print(2);

      // Form Validation
      if (!formKey.currentState!.validate()) {
        // Remove Loader
        isLoading.value = false;
        return;
      }
      print(3);
      final imageUrl =
      await userRepository.uploadImage('Users/Images/Profile', pickedFile);
      Map<String, dynamic> profileDetails = {
        'first_name': firstNameController.text.trim(),
        'last_name': lastNameController.text.trim(),

        'phone_number': phoneNumberController.text.trim(),
        'dob': dobController.text.trim(),
        'updated_at': DateTime.now().toString(),
        'address':streetAddressController.text.trim(),
        'userImage':imageUrl
        // if(pickedImagePath.value !=
        //     null)

      };
   
      await userRepository.updateSingleField(profileDetails);
      print(4);

      print('file stored');
  



      // Remove Loader


      // Show Success Message
      CM.showSnackBar(
        message: 'Profile updated successfully', context: context,
      );
      print(5);
      settingController.updateUserProfile();
      context.go('/home_screen?index=3');
      print(6);
      // Move to Verify Email Screen
      isLoading.value = false;

    } catch (e,stackTrace) {
      // Remove Loader
      isLoading.value = false;
      print(7);
      // Show some Generic Error to the user'
      //CM.showSnackBar(message: e.toString());
      print('error ${e} and ${stackTrace}');


      throw Exception(e.toString());
    }
  }
}
