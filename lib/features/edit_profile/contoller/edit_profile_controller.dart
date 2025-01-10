import 'package:financial_wellbeing/features/home_screen/controllers/home_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfileController extends GetxController {

  static EditProfileController get instance=>EditProfileController();
  final homeScreenController = HomeScreenController.instance;

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lasttNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController streetaddressController = TextEditingController();


  var selectedDate = ''.obs;

  void setSelectedDate(String date) {
    selectedDate.value = date;
  }
}
