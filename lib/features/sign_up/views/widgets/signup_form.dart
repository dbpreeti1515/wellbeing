import 'package:financial_wellbeing/features/sign_up/views/widgets/textfeild.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:intl/intl.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../../../../core/components/custom_datepicker/custom_date_picker.dart';
import '../../../../core/components/custom_datepicker/custom_date_picker.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_svg.dart';
import '../../../../core/validator/validator.dart';
import '../../../../theme/theme_helper.dart';
import '../../controllers/signup_controller.dart';
import 'country_code_phone_textfield.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final controller = SignUpController.instance;

    // Create FocusNodes for navigation between fields
    final focusNodes = List<FocusNode>.generate(7, (index) => FocusNode());

    return Form(
      key: controller.form_Key,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomeTextFeild(
            label: 'First Name',
            controller: controller.firstNameController,
            hintText: 'Enter your first name',
            validator: (value) => Validator.isNameValid(value: value),
            onFieldSubmitted: (_) => focusNodes[1].requestFocus(),
            focusNode: focusNodes[0],
          ),
          SizedBox(height: height * 0.025),
          CustomeTextFeild(
            controller: controller.lastNameController,
            label: 'Last Name',
            hintText: 'Enter your last name',
            validator: (value) => Validator.isNameValid(value: value),
            onFieldSubmitted: (_) => focusNodes[2].requestFocus(),
            focusNode: focusNodes[1],
          ),
          SizedBox(height: height * 0.025),

          CountryCodePhoneTextField(
              textEditController: controller.phoneNumberController,
              focusNode: focusNodes[2]),
          // CustomeTextFeild(
          //   controller: controller.phoneNumberController,
          //   label: 'Mobile Number',
          //   hintText: 'Enter your Mobile Number',
          //   keyboardType: TextInputType.phone,
          //   validator: (value) => Validator.isNumberValid(value: value),
          //   inputFormatters: [
          //     FilteringTextInputFormatter.digitsOnly,
          //     LengthLimitingTextInputFormatter(10),
          //   ],
          //   onFieldSubmitted: (_) => focusNodes[3].requestFocus(),
          //   focusNode: focusNodes[2],
          // ),
          SizedBox(height: height * 0.025),
          CustomeTextFeild(
            controller: controller.emailController,
            label: 'Email',
            hintText: 'Enter your Email Address',
            validator: (value) => Validator.isEmailValid(value: value),
            onFieldSubmitted: (_) => focusNodes[4].requestFocus(),
            focusNode: focusNodes[3],
          ),
          SizedBox(height: height * 0.025),
          Obx(
            () => CustomeTextFeild(
              maxLines: 1,
              controller: controller.passwordController,
              label: 'Password',
              hintText: 'Create a strong password',
              obscureText: !controller.isPasswordIconVisible.value,
              validator: (value) => Validator.isPasswordValid(value: value),
              suffixIcon: IconButton(
                onPressed: () {
                  controller.isPasswordIconVisible.value =
                      !controller.isPasswordIconVisible.value;
                },
                icon: Icon(
                  controller.isPasswordIconVisible.value
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
              onFieldSubmitted: (_) => focusNodes[5].requestFocus(),
              focusNode: focusNodes[4],
            ),
          ),
          SizedBox(height: height * 0.025),
          Obx(
            () => CustomeTextFeild(
              maxLines: 1,
              controller: controller.confirmPasswordController,
              label: 'Confirm Password',
              hintText: 'Re-type your password',
              obscureText: !controller.isConfirmPasswordVisible.value,
              validator: (value) {
                if (value != controller.passwordController.text) {
                  return 'Passwords do not match';
                }
                return null;
              },
              suffixIcon: IconButton(
                onPressed: () {
                  controller.isConfirmPasswordVisible.value =
                      !controller.isConfirmPasswordVisible.value;
                },
                icon: Icon(
                  controller.isConfirmPasswordVisible.value
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
              onChanged: (value) {
                if (value != controller.passwordController.text) {
                  controller.isPasswordMatching.value = false;
                } else {
                  controller.isPasswordMatching.value = true;
                }
              },
              onFieldSubmitted: (_) => focusNodes[6].requestFocus(),
              focusNode: focusNodes[5],
            ),
          ),
          SizedBox(height: height * 0.025),
          // CustomeTextFeild(
          //   onTap: ()async {
          //     DateTime? pickedDate = await showDatePicker(
          //       context: context,
          //       initialDate: DateTime(2006),
          //       firstDate: DateTime(1900),
          //       lastDate: DateTime(2006),
          //       builder: (BuildContext context, Widget? child) {
          //         return Theme(
          //           data: Theme.of(context).copyWith(
          //             colorScheme: ColorScheme.dark(
          //               primary: AppColor.gold, // Header background color
          //               onPrimary: Colors.black, // Header text color
          //               surface: Colors.black, // Dialog background color
          //               onSurface: Colors.white, // Text color
          //             ),
          //             dialogBackgroundColor: Colors.black,
          //             textTheme: TextTheme(
          //               headlineSmall: TextStyle(
          //                 color: AppColor.gold,
          //                 fontWeight: FontWeight.bold,
          //                 fontSize: width * 0.051,
          //               ), // For the month/year at the top
          //               bodyLarge: TextStyle(
          //                 color: Colors.white,
          //                 fontSize: width * 0.041,
          //               ), // For the selected date
          //               labelSmall: TextStyle(
          //                 color: Colors.white70,
          //                 fontSize: width * 0.036,
          //               ), // For the days in the calendar grid
          //             ),
          //           ),
          //           child: child!,
          //         );
          //       },
          //     );
          //     if (pickedDate != null) {
          //       String formattedDate =
          //       DateFormat('MM/dd/yyyy').format(pickedDate);
          //       controller.dobController.text = formattedDate;
          //     }
          //   },
          //   maxLines: 1,
          //   label: 'Date of Birth',
          //   hintText: 'MM/DD/YYYY',
          //   controller: controller.dobController,
          //
          //   validator: (value) =>
          //       Validator.isValid(value: value, title: ' DOB'),
          //   readOnly: true,
          //   suffixIcon: IconButton(
          //     icon: SvgPicture.asset(AppSvg.calendar),
          //     onPressed: () async {
          //       DateTime? pickedDate = await showDatePicker(
          //         context: context,
          //         initialDate: DateTime(2006),
          //         firstDate: DateTime(1900),
          //         lastDate: DateTime(2006),
          //         builder: (BuildContext context, Widget? child) {
          //           return Theme(
          //             data: Theme.of(context).copyWith(
          //               colorScheme: ColorScheme.dark(
          //                 primary: AppColor.gold, // Header background color
          //                 onPrimary: Colors.black, // Header text color
          //                 surface: Colors.black, // Dialog background color
          //                 onSurface: Colors.white, // Text color
          //               ),
          //               dialogBackgroundColor: Colors.black,
          //               textTheme: TextTheme(
          //                 headlineSmall: TextStyle(
          //                   color: AppColor.gold,
          //                   fontWeight: FontWeight.bold,
          //                   fontSize: width * 0.051,
          //                 ), // For the month/year at the top
          //                 bodyLarge: TextStyle(
          //                   color: Colors.white,
          //                   fontSize: width * 0.041,
          //                 ), // For the selected date
          //                 labelSmall: TextStyle(
          //                   color: Colors.white70,
          //                   fontSize: width * 0.036,
          //                 ), // For the days in the calendar grid
          //               ),
          //             ),
          //             child: child!,
          //           );
          //         },
          //       );
          //       if (pickedDate != null) {
          //         String formattedDate =
          //             DateFormat('MM/dd/yyyy').format(pickedDate);
          //         controller.dobController.text = formattedDate;
          //       }
          //     },
          //   ),
          //   onFieldSubmitted: (_) => FocusScope.of(context).unfocus(),
          //   focusNode: focusNodes[6],
          // ),

          // Text(
          //   "Date of Birth:",
          //   style: TextStyle(
          //     color: Colors.white,
          //     fontSize: 18,
          //     fontWeight: FontWeight.w600,
          //   ),
          // ),
          // SizedBox(height: 20),
          Text(

              "Date of Birth:",
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: width * 0.036,
            ),
          ),
          SizedBox(height: height * 0.015),
          CustomDatePicker(
            selectedDayIndex: controller.selectedDayIndex,
            selectedMonthIndex: controller.selectedMonthIndex,
            selectedYearIndex: controller.selectedYearIndex,
            selectedDate: controller.selectedDate,

            onDateSelected: (date) {
              // Optional: Handle date selection outside the widget
             // print("Selected Date: $date");


            },
          ),

          // SizedBox(height: 20),
          // Obx(
          //       () => Text(
          //     controller.selectedDate.toString(),
          //     style: TextStyle(
          //       color: Colors.green,
          //       fontSize: 20,
          //     ),
          //   ),
          // ),
          SizedBox(height: height * 0.05),
        ],
      ),
    );
  }
}



