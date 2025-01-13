import 'package:financial_wellbeing/core/components/snackbar/app_snackbar.dart';
import 'package:financial_wellbeing/features/home_screen/controllers/home_screen_controller.dart';
import 'package:financial_wellbeing/features/settings/controllers/settingController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';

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

    super.onInit();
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
      Map<String, dynamic> profileDetails = {
        'user.first_name': firstNameController.text.trim(),
        'user.last_name': lastNameController.text.trim(),

        'user.mobile': phoneNumberController.text.trim(),
        'user.dob': dobController.text.trim(),
        'user.updated_at': DateTime.now().toString(),
      };
   
      await userRepository.updateSingleField(profileDetails);
      print(4);
  



      // Remove Loader
      isLoading.value = false;

      // Show Success Message
      CM.showSnackBar(
        message: 'Profile updated successfully', context: context,
      );
      print(5);
      settingController.updateUserProfile();
      context.go('/home_screen?index=3');
      print(6);
      // Move to Verify Email Screen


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
