import 'package:financial_wellbeing/core/components/snackbar/app_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../../../../core/common/common_widget.dart';
import '../../../../core/components/custom_datepicker/custom_date_picker.dart';
import '../../../../core/components/text/spit_text.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_svg.dart';
import '../../../../core/constant/enum.dart';
import '../../../../core/routes/route_constant.dart';
import '../../../../core/validator/validator.dart';
import '../../../../data/repositories/auth/user_repository.dart';
import '../../../../theme/theme_helper.dart';
import '../../../sign_up/controllers/signup_controller.dart';
import '../../../sign_up/views/widgets/country_code_phone_textfield.dart';
import '../../../sign_up/views/widgets/signup_form.dart';
import '../../../sign_up/views/widgets/textfeild.dart';
import '../../controller/otp_controller.dart';

class PhoneNumberScreen extends StatelessWidget {
   PhoneNumberScreen({super.key});
   final controller = Get.put(OtpController());
  @override
  Widget build(BuildContext context) {

    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final goRouter = GoRouter.of(context);

    fetchUserData();

    return Scaffold(
      backgroundColor: theme.primaryColor,
      body: Obx((){
        return GestureDetector(
          onTap: () {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.05,
                vertical: height * 0.1,
              ),
              child: Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Complete your profile',
                      style: theme.textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: width * 0.061),
                    ),
                    SizedBox(
                      height: height * 0.02,
                    ),
                    Text(
                      'Enter all the details to complete your profile',
                      style: theme.textTheme.headlineSmall?.copyWith(
                          color: AppColor.lightGrey,
                          fontSize: width * 0.051,
                          fontWeight: FontWeight.w500),
                    ),
                    SizedBox(
                      height: height * 0.05,
                    ),

                    CustomeTextFeild(
                      label: 'First Name',
                      controller: controller.firstNameController,
                      hintText: 'Enter your first name',
                      validator: (value) => Validator.isNameValid(value: value),
                      onFieldSubmitted: (_) => controller.focusNodes[1].requestFocus(),
                      focusNode: controller.focusNodes[0],
                    ),
                    SizedBox(height: height * 0.025),
                    CustomeTextFeild(
                      controller: controller.lastNameController,
                      label: 'Last Name',
                      hintText: 'Enter your last name',
                      validator: (value) => Validator.isNameValid(value: value),
                      onFieldSubmitted: (_) => controller.focusNodes[2].requestFocus(),
                      focusNode: controller.focusNodes[1],
                    ),
                    SizedBox(height: height * 0.025),
                    CustomeTextFeild(
                      controller: controller.emailController,
                      label: 'Email',
                      hintText: 'Enter your Email Address',
                      validator: (value) => Validator.isEmailValid(value: value),
                      onFieldSubmitted: (_) => controller.focusNodes[3].requestFocus(),
                      focusNode: controller.focusNodes[2],
                    ),
                    SizedBox(height: height * 0.025),
                    CountryCodePhoneTextField(
                      textEditController: controller.phoneNumberController,
                      focusNode: controller.focusNodes[3],
                    ),
                    SizedBox(height: height * 0.025),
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
                        print("Selected Date: $date");


                      },
                    ),
                    SizedBox(
                      height: height * 0.025,
                    ),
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
                    //         DateFormat('MM/dd/yyyy').format(pickedDate);
                    //         controller.dobController.text = formattedDate;
                    //       }
                    //     },
                    //   ),
                    //   onFieldSubmitted: (_) => FocusScope.of(context).unfocus(),
                    //   focusNode: controller.focusNodes[4],
                    // ),
                    // SizedBox(
                    //   height: height * 0.05,
                    // ),


                    if(controller.isLoading.value==true)
                      Center(
                        child: CircularProgressIndicator(
                          color: AppColor.gold,
                        ),
                      )
                    else ...{
                      Center(
                      child: CW.commonElevatedButton(
                          height: height * 0.058,
                          width: width * 0.85,
                          // contentPadding: EdgeInsets.symmetric(
                          //     horizontal: width * 0.08, vertical: height * 0.025),
                          onPressed: () {

                            controller.clickOnUpdateProfile(goRouter,context);
                          },
                          child: Text(
                            'Proceed',
                            style: theme.textTheme.bodyLarge!.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: width * 0.041,
                              color: theme.primaryColor,
                            ),
                          )),
                    ),
                    Center(
                      child: TextButton(
                          onPressed: () {
                            goRouter.goNamed(RouteConstants.signinScreen);
                          },
                          child: Text(
                            'Back To Login',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: width * 0.036,
                              fontWeight: FontWeight.w600,
                              color: AppColor.gold,
                            ),
                          )),
                    )}
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
    // return Scaffold(
    //   backgroundColor: theme.primaryColor,
    //   body: Padding(
    //     padding: EdgeInsets.symmetric(
    //       horizontal: width * 0.05,
    //       vertical: height * 0.1,
    //     ),
    //     child: SingleChildScrollView(
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.start,
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         children: [
    //           Text(
    //             'Phone Number Verification',
    //             style: theme.textTheme.headlineMedium?.copyWith(
    //                 color: Colors.white,
    //                 fontWeight: FontWeight.w500,
    //                 fontSize: width * 0.061),
    //           ),
    //           SizedBox(
    //             height: height * 0.02,
    //           ),
    //           Text(
    //             'Enter the 10 digit mobile number to receive OTP',
    //             style: theme.textTheme.headlineSmall?.copyWith(
    //                 color: AppColor.lightGrey,
    //                 fontSize: width * 0.051,
    //                 fontWeight: FontWeight.w500),
    //           ),
    //           SizedBox(
    //             height: height * 0.05,
    //           ),
    //
    //           Text(
    //             "Phone Number",
    //             style: theme.textTheme.bodyMedium?.copyWith(
    //               fontSize: width * 0.036,
    //             ),
    //           ),
    //           SizedBox(height: height * 0.015),
    //           Form(
    //               key: controller.formKey,
    //               child: CountryCodePhoneTextField(
    //                 textEditController: controller.phoneNumberController,
    //                 focusNode: controller.focusNode,
    //
    //               )
    //
    //               // IntlPhoneField(cursorColor: AppColor.white,
    //               //
    //               //
    //               //
    //               //   flagsButtonPadding: EdgeInsets.symmetric(horizontal: width * 0.03),
    //               //   flagsButtonMargin: EdgeInsets.symmetric(horizontal: width * 0.01),
    //               //   inputFormatters: [
    //               //     FilteringTextInputFormatter.digitsOnly,
    //               //
    //               //   ],
    //               //   // controller: contactController, // Bind the controller
    //               //   style: theme.textTheme.bodyMedium?.copyWith(fontSize: width * 0.036),
    //               //   dropdownTextStyle: theme.textTheme.bodyMedium?.copyWith(fontSize: width * 0.036),
    //               //   showCountryFlag: false,
    //               //   focusNode: controller.focusNode,
    //               //
    //               //
    //               //
    //               //   keyboardType: TextInputType.phone,
    //               //   validator: (value) => Validator.isValid(value: value!.number.toString(),title: 'Enter valid Phone Number'),
    //               //   decoration: InputDecoration(
    //               //     fillColor: AppColor.secondary,
    //               //
    //               //
    //               //
    //               //     // labelText: 'Enter Phone No.',
    //               //     labelStyle: theme.textTheme.bodyMedium?.copyWith(fontSize: width * 0.036),
    //               //     border: OutlineInputBorder(
    //               //       borderRadius: BorderRadius.circular(10),
    //               //       borderSide: BorderSide(color:  AppColor.borderColor, width: 2),
    //               //     ),
    //               //     enabledBorder: OutlineInputBorder(
    //               //       borderRadius: BorderRadius.circular(10),
    //               //       borderSide: BorderSide(color:  AppColor.borderColor, width: 2),
    //               //     ),
    //               //     focusedBorder: OutlineInputBorder(
    //               //       borderRadius: BorderRadius.circular(10),
    //               //       borderSide: BorderSide(color:  AppColor.borderColor, width: 2),
    //               //     ),
    //               //     errorBorder: OutlineInputBorder(
    //               //       borderRadius: BorderRadius.circular(10),
    //               //       borderSide: BorderSide(color: Colors.red, width: 2),
    //               //     ),
    //               //     focusedErrorBorder: OutlineInputBorder(
    //               //       borderRadius: BorderRadius.circular(10),
    //               //       borderSide: BorderSide(color: Colors.red, width: 2),
    //               //     ),
    //               //
    //               //     hintText: 'Enter your Mobile Number',
    //               //     hintStyle: theme.textTheme.bodyMedium
    //               //         ?.copyWith(fontSize: width * 0.036, color: AppColor.darkGrey),
    //               //     counter: Offstage(),
    //               //     filled: true,
    //               //
    //               //
    //               //   ),
    //               //   initialCountryCode: 'CA',
    //               //
    //               //   onChanged: (phone) {
    //               //     controller.phoneNumberController.text = phone.completeNumber; // Update controller text
    //               //
    //               //     print(phone.completeNumber);
    //               //     print(phone.countryCode);
    //               //
    //               //
    //               //   },
    //               //
    //               // ),
    //               ),
    //
    //           //
    //           // CustomeTextFeild(
    //           //   controller: controller.phoneNumberController,
    //           //   label: 'Mobile Number',
    //           //   hintText: 'Enter your Mobile Number',
    //           //   keyboardType: TextInputType.phone,
    //           //   validator: (value) => Validator.isNumberValid(value: value),
    //           //   inputFormatters: [
    //           //     FilteringTextInputFormatter.digitsOnly,
    //           //     LengthLimitingTextInputFormatter(10),
    //           //   ],
    //           //   onFieldSubmitted: (_) => controller.focusNode.requestFocus(),
    //           //   focusNode: controller.focusNode,
    //           // ),
    //
    //           SizedBox(
    //             height: height * 0.05,
    //           ),
    //           Obx(() => controller.isLoading.value
    //               ? CircularProgressIndicator(
    //                   color: AppColor.gold,
    //                 )
    //               : Center(
    //                   child: CW.commonElevatedButton(
    //                       height: height * 0.058,
    //                       width: width * 0.85,
    //                       // contentPadding: EdgeInsets.symmetric(
    //                       //     horizontal: width * 0.08, vertical: height * 0.025),
    //                       onPressed: () {
    //                         if (controller.phoneNumberController.text != null &&
    //                             controller
    //                                 .phoneNumberController.text.isNotEmpty) {
    //                           if (controller.formKey.currentState!.validate()) {
    //                             print(
    //                                 'condition matech ${controller.phoneNumberController.text}');
    //                           }
    //                           print(
    //                               'condimatech ${controller.phoneNumberController.text}');
    //                           // controller.isLoading.value = true;
    //                           //
    //                           // signUpController.sendOtp(
    //                           //     controller.phoneNumberController.text,
    //                           //     goRouter);
    //                           // controller.isLoading.value = false;
    //                           //
    //                           // controller.phoneNumberController.text == '';
    //                         } else {
    //                           print(
    //                               'condition is not match ${controller.phoneNumberController.text}');
    //
    //                           AppSnackBar.showSnackbar(
    //                               context: context,
    //                               title: 'Enter phone number');
    //                         }
    //                       },
    //                       child: Text(
    //                         'Verify OTP',
    //                         style: theme.textTheme.bodyLarge!.copyWith(
    //                           fontWeight: FontWeight.bold,
    //                           fontSize: width * 0.041,
    //                           color: theme.primaryColor,
    //                         ),
    //                       )),
    //                 )),
    //
    //           Center(
    //             child: TextButton(
    //                 onPressed: () {
    //                   goRouter.goNamed(RouteConstants.signinScreen);
    //                 },
    //                 child: Text(
    //                   'Back To Login',
    //                   style: theme.textTheme.bodyMedium?.copyWith(
    //                     fontSize: width * 0.036,
    //                     fontWeight: FontWeight.w600,
    //                     color: AppColor.gold,
    //                   ),
    //                 )),
    //           )
    //         ],
    //       ),
    //     ),
    //   ),
    // );
  }
  final userRepository = Get.put(UserRepository());

  Future<void> fetchUserData() async {
    // Fetch user data from the repository
    final user = await userRepository.fetchUserDetails();
    print('this is screen user data ${user.email}');

    // List<String>nameList=SplitText.splitText(user.l'');
    // if(nameList.length>1){
    //   signUpController.user.value.firstName = nameList[0]??'';
    //   signUpController.user.value.lastName = nameList[1]??'';
    // }


    controller.firstNameController.text = user.firstName ?? '';
    controller.lastNameController.text = user.lastName ?? '';
    controller.phoneNumberController.text = user.phoneNumber ?? '';
    controller.dobController.text = user.dob ?? '';
    controller.emailController.text = user.email ?? '';
  }
}
