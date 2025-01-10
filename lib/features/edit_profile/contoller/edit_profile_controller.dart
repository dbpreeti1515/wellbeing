import 'package:financial_wellbeing/features/home_screen/controllers/home_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfileController extends GetxController {

  static EditProfileController get instance=>EditProfileController();
  final homeScreenController = HomeScreenController.instance;

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lasttNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  final TextEditingController dobController = TextEditingController();
  final TextEditingController streetAddressController = TextEditingController();


  var selectedDate = ''.obs;

  void setSelectedDate(String date) {
    selectedDate.value = date;
  }
  
  @override
  void onInit() {
    print(homeScreenController.user.email);
    firstNameController.text = homeScreenController.user.firstName??'';
    lasttNameController.text = homeScreenController.user.lastName??'';
    emailController.text = homeScreenController.user.email??'';
    streetAddressController.text = homeScreenController.user.address??'';
    dobController.text = homeScreenController.user.dob??'';

    super.onInit();
  }
}
