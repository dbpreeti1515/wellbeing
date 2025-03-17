import 'dart:io';

import 'package:financial_wellbeing/core/constant/app_colors.dart';
import 'package:financial_wellbeing/core/constant/app_images.dart';
import 'package:financial_wellbeing/features/edit_profile/contoller/edit_profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/common/common_widget.dart';
import '../../../core/components/appbar/inner_app_bar.dart';
import '../../../core/components/image/custom_image_view.dart';
import '../../../core/constant/app_svg.dart';
import '../../../core/validator/validator.dart';
import '../../../theme/theme_helper.dart';
import '../../sign_up/views/widgets/textfeild.dart';

class EditProfileScreen extends StatelessWidget {
  EditProfileScreen({super.key, required this.isEmailExist});

  final bool isEmailExist;

  final controller = Get.put(EditProfileController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final goRouter = GoRouter.of(context);
     controller.fetchUserRecord();

    return Scaffold(
      backgroundColor: theme.primaryColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height * 0.08),
        child: isEmailExist
            ? InnerAppBar(onTap: () {
                context.go('/home_screen?index=3');
              })
            : SizedBox(
                height: height * 0.08,
              ),
      ),
      body: Obx((){
        return SingleChildScrollView(
          child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.07, vertical: height * 0.00),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // SizedBox(height: height * 0.10),
                  Text(
                    'Edit Profile ',
                    style: theme.textTheme.headlineLarge?.copyWith(
                      fontSize: width * 0.081,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: height * 0.04),
                  SizedBox(
                    height: height * 0.2,
                    child: Stack(
                      children: [
                        // Profile Image with Border
                        Center(
                          child: Container(
                            width: width * 0.4,
                            height: height * 0.185,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                // Adjust the border color as per your theme
                                width: 4, // Border width
                              ),
                            ),
                            child: ClipOval(
                              child: Obx(() {
                                if (controller.isProfileImageLoading.value) {
                                  return Shimmer.fromColors(
                                    baseColor: Colors.grey[300]!,
                                    highlightColor: Colors.grey[100]!,
                                    child: Container(
                                      width: width * 0.4,
                                      height: height * 0.185,
                                      color: Colors.white,
                                    ),
                                  );
                                } else if (controller.pickedImagePath.value !=
                                    null) {
                                  // Display the picked image
                                  return Image.file(
                                    File(controller.pickedImagePath.value!),
                                    fit: BoxFit.cover,
                                    width: width * 0.4,
                                    height: height * 0.185,
                                  );
                                } else {
                                  // Display the default or existing image
                                  return CustomImageView(
                                    imagePath: controller.homeScreenController
                                        .user.value.userImage!.isNotEmpty
                                        ? controller
                                        .homeScreenController.user.value.userImage
                                        : AppImage.user_dummy,
                                    fit: BoxFit.cover,
                                    width: width * 0.4,
                                    height: height * 0.185,
                                  );
                                }
                              }),
                            ),
                          ),
                        ),

                        // Edit Icon Positioned
                        Positioned(
                            bottom: height * 0.015,
                            right: width * 0.22,
                            child: InkWell(
                                onTap: () {
                                  controller.clickEditProfileImage(context);
                                },
                                child: Image.asset(AppImage.addprofile)))
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.04),
                  Form(
                    key: controller.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Obx((){
                          return   CustomeTextFeild(
                            label: 'First Name',
                            controller: controller.firstNameController.value,
                            hintText: 'Enter your first name',
                            validator: (value) => Validator.isNameValid(value: value),
                          );
                        }),

                        SizedBox(height: height * 0.025),
                      Obx((){
                        return   CustomeTextFeild(
                          controller: controller.lastNameController.value,
                          label: 'Last Name',
                          hintText: 'Enter your last name',
                          validator: (value) => Validator.isNameValid(value: value),
                        );
                      }),
                        SizedBox(height: height * 0.025),
                        Obx((){
                          return CustomeTextFeild(
                            readOnly: true,
                            controller: controller.emailController.value,
                            label: 'Email',
                            hintText: 'Enter your Email Address',
                            onChanged: (value) => () {},
                            validator: (value) =>
                                Validator.isEmailValid(value: value),
                            suffixIcon: Padding(
                              padding: EdgeInsets.only(right: width * 0.05),
                              child: Icon(
                                Icons.lock_outline,
                                color: AppColor.white,
                              ),
                            ),
                          );
                        }),
                        SizedBox(height: height * 0.025),
                        Obx((){
                          return CustomeTextFeild(
                            controller: controller.phoneNumberController.value,
                            label: 'Mobile Number',
                            hintText: 'Enter your Mobile Number',
                            keyboardType: TextInputType.phone,
                            // validator: (value) =>
                            //     Validator.isNumberValid(value: value),
                            validator: (value) =>
                                Validator.isValid(value: value,title: 'Enter valid phone number'),
                            inputFormatters: [
                              // FilteringTextInputFormatter.digitsOnly,
                              // LengthLimitingTextInputFormatter(10),
                            ],
                            // onFieldSubmitted: (_) => focusNodes[3].requestFocus(),
                            //  focusNode: focusNodes[2],
                          );
                        }),
                        SizedBox(height: height * 0.025),
                        Obx((){
                          return CustomeTextFeild(
                            label: 'Date of Birth',
                            hintText: 'MM/DD/YYYY',
                            controller: controller.dobController.value,
                            // validator: (value) => Validator.isNameValid(value: value),
                            readOnly: true,
                            onTap: () async {
                              DateTime? pickedDate = await showDatePicker(
                                builder: (BuildContext context, Widget? child) {
                                  return Theme(
                                    data: Theme.of(context).copyWith(
                                      colorScheme: ColorScheme.dark(
                                        primary: AppColor.gold,
                                        // Header background color
                                        onPrimary: Colors.black,
                                        // Header text color
                                        surface: Colors.black,
                                        // Dialog background color
                                        onSurface: Colors.white, // Text color
                                      ),
                                      dialogBackgroundColor: Colors.black,
                                      textTheme: TextTheme(
                                        headlineSmall: TextStyle(
                                          color: AppColor.gold,
                                          fontWeight: FontWeight.bold,
                                          fontSize: width * 0.051,
                                        ), // For the month/year at the top
                                        bodyLarge: TextStyle(
                                          color: Colors.white,
                                          fontSize: width * 0.041,
                                        ), // For the selected date
                                        labelSmall: TextStyle(
                                          color: Colors.white70,
                                          fontSize: width * 0.036,
                                        ), // For the days in the calendar grid
                                      ),
                                    ),
                                    child: child!,
                                  );
                                },
                                context: context,
                                initialDate: DateTime(2006),
                                firstDate: DateTime(1900),
                                lastDate: DateTime(2006),
                              );

                              if (pickedDate != null) {
                                String formattedDate =
                                DateFormat('MM/dd/yyyy').format(pickedDate);
                                controller.dobController.value.text = formattedDate;
                              }
                            },

                            suffixIcon: IconButton(
                              padding: EdgeInsets.only(right: width * 0.05),
                              icon: SvgPicture.asset(
                                AppSvg.calendar,
                              ),
                              onPressed: () async {
                                DateTime? pickedDate = await showDatePicker(
                                  builder: (BuildContext context, Widget? child) {
                                    return Theme(
                                      data: Theme.of(context).copyWith(
                                        colorScheme: ColorScheme.dark(
                                          primary: AppColor.gold,
                                          // Header background color
                                          onPrimary: Colors.black,
                                          // Header text color
                                          surface: Colors.black,
                                          // Dialog background color
                                          onSurface: Colors.white, // Text color
                                        ),
                                        dialogBackgroundColor: Colors.black,
                                        textTheme: TextTheme(
                                          headlineSmall: TextStyle(
                                            color: AppColor.gold,
                                            fontWeight: FontWeight.bold,
                                            fontSize: width * 0.051,
                                          ), // For the month/year at the top
                                          bodyLarge: TextStyle(
                                            color: Colors.white,
                                            fontSize: width * 0.041,
                                          ), // For the selected date
                                          labelSmall: TextStyle(
                                            color: Colors.white70,
                                            fontSize: width * 0.036,
                                          ), // For the days in the calendar grid
                                        ),
                                      ),
                                      child: child!,
                                    );
                                  },
                                  context: context,
                                  initialDate: DateTime(2006),
                                  firstDate: DateTime(1900),
                                  lastDate: DateTime(2006),
                                );

                                if (pickedDate != null) {
                                  String formattedDate =
                                  DateFormat('MM/dd/yyyy').format(pickedDate);
                                  controller.dobController.value.text = formattedDate;
                                }
                              },
                            ),
                          );
                        }),
                        SizedBox(height: height * 0.025),
                        Obx((){
                          return CustomeTextFeild(
                            controller: controller.streetAddressController.value,
                            label: 'Street Address',
                            hintText: 'Enter your Address',
                            keyboardType: TextInputType.streetAddress,
                            // validator: (value) => Validator.isNumberValid(value: value),
                            inputFormatters: const [
                              // FilteringTextInputFormatter.digitsOnly,
                              // LengthLimitingTextInputFormatter(10),
                            ],
                          );
                        }),
                        SizedBox(height: height * 0.025),
                        if(controller.isLoading.value)
                          Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          )
                        else CW.commonElevatedButton(
                          onPressed: () {
                            controller.clickOnUpdateProfile(
                                context, goRouter);
                          },
                          height: height * 0.06,
                          width: width,
                          child: Text(
                            'Save Changes',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: theme.primaryColor,
                              fontWeight: FontWeight.w600,
                              fontSize: width * 0.041,
                            ),
                          ),),
                        SizedBox(height: height * 0.1),
                      ],
                    ),
                  )
                ],
              )),
        );
      }),
    );
  }
}
