import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:go_router/go_router.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../../../../core/common/common_widget.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/routes/route_constant.dart';
import '../../../../core/validator/validator.dart';
import '../../../../theme/theme_helper.dart';
import '../../../sign_up/controllers/signup_controller.dart';
import '../../../sign_up/views/widgets/textfeild.dart';
import '../../controller/otp_controller.dart';
class PhoneNumberScreen extends StatelessWidget {
  const PhoneNumberScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = Get.put(OtpController());
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final goRouter = GoRouter.of(context);
    final signUpController = Get.put(SignUpController());
    return Scaffold(
      backgroundColor: theme.primaryColor,

      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: height * 0.1,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                'Phone Number Verification',
                style: theme.textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: width * 0.061),
              ),
              SizedBox(
                height: height * 0.02,
              ),
              Text(
                'Enter the 10 digit mobile number to receive OTP',
                style: theme.textTheme.headlineSmall?.copyWith(
                    color: AppColor.lightGrey,
                    fontSize: width * 0.051,
                    fontWeight: FontWeight.w500),
              ),
              SizedBox(
                height: height * 0.05,
              ),

              Text(
                "Phone Number",
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: width * 0.036,
                ),
              ),
              SizedBox(height: height * 0.015),
              Form(
                key: controller.formKey,
                child: IntlPhoneField(cursorColor: AppColor.white,



                  flagsButtonPadding: EdgeInsets.symmetric(horizontal: width * 0.03),
                  flagsButtonMargin: EdgeInsets.symmetric(horizontal: width * 0.01),
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,

                  ],
                  // controller: contactController, // Bind the controller
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: width * 0.036),
                  dropdownTextStyle: theme.textTheme.bodyMedium?.copyWith(fontSize: width * 0.036),
                  showCountryFlag: false,
                  focusNode: controller.focusNode,



                  keyboardType: TextInputType.phone,
                  validator: (value) => Validator.isValid(value: value!.number.toString(),title: 'Enter valid Phone Number'),
                  decoration: InputDecoration(
                    fillColor: AppColor.secondary,



                    // labelText: 'Enter Phone No.',
                    labelStyle: theme.textTheme.bodyMedium?.copyWith(fontSize: width * 0.036),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color:  AppColor.borderColor, width: 2),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color:  AppColor.borderColor, width: 2),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color:  AppColor.borderColor, width: 2),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.red, width: 2),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.red, width: 2),
                    ),

                    hintText: 'Enter your Mobile Number',
                    hintStyle: theme.textTheme.bodyMedium
                        ?.copyWith(fontSize: width * 0.036, color: AppColor.darkGrey),
                    counter: Offstage(),
                    filled: true,


                  ),
                  initialCountryCode: 'CA',

                  onChanged: (phone) {
                    controller.phoneNumberController.text = phone.completeNumber; // Update controller text

                    print(phone.completeNumber);
                    print(phone.countryCode);


                  },

                ),
              ),

              //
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
              //   onFieldSubmitted: (_) => controller.focusNode.requestFocus(),
              //   focusNode: controller.focusNode,
              // ),



              SizedBox(
                height: height * 0.05,
              ),

              Center(
                child: CW.commonElevatedButton(
                  height: height * 0.058,
                  width: width * 0.85,
                  // contentPadding: EdgeInsets.symmetric(
                  //     horizontal: width * 0.08, vertical: height * 0.025),
                  onPressed: () {
                    controller.isLoading.value = true;



                    signUpController.sendOtp(controller.phoneNumberController.text, goRouter);
                    controller.isLoading.value = false;

                    controller.phoneNumberController.text=='';
                  },
                  child: Obx(() => controller.isLoading.value
                      ?  CircularProgressIndicator(
                    color: AppColor.gold,
                  )
                      : Text(
                    'Verify OTP',
                    style: theme.textTheme.bodyLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: width * 0.041,
                      color: theme.primaryColor,
                    ),
                  )),
                ),
              ),

              Center(
                child: TextButton(

                  onPressed: (){
                    goRouter.goNamed(
                        RouteConstants.signinScreen);
                },
                    child: Text('Back To Login',style: theme.textTheme.bodyMedium?.copyWith(
                      fontSize: width * 0.036,
                      fontWeight: FontWeight.w600,
                      color: AppColor.gold,
                    ),)
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
