import 'package:financial_wellbeing/core/routes/route_constant.dart';
import 'package:financial_wellbeing/data/models/user_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../../core/common/common_widget.dart';
import '../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/otp_controller.dart';

class OtpScreen extends GetView {
  OtpScreen(this.phoneNumber, this.verificationId, this.user, {super.key});

  final String verificationId, phoneNumber;
  final Map<String, dynamic> user;
  @override
  final controller = Get.put(OtpController());

  @override
  Widget build(BuildContext context) {
    final goRouter = GoRouter.of(context);
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Theme(
      data: Theme.of(context).copyWith(
       // primaryColor: Colors.white,
        dialogTheme: DialogTheme(
          shadowColor: Colors.white,
          iconColor: Colors.white,
         backgroundColor: Colors.white.withOpacity(0.2),
          barrierColor: Colors.white10.withOpacity(0.2),
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
          contentTextStyle: TextStyle(color: Colors.white),
        ),
        textButtonTheme: TextButtonThemeData(
          style: ButtonStyle(
            foregroundColor: MaterialStateProperty.resolveWith<Color>(
                  (states) => states.contains(MaterialState.pressed) ? Colors.orange : Colors.green,
            ),
          ),
        ),
      ),
      child: Scaffold(
        backgroundColor: theme.primaryColor,
      
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(height * 0.08),
          child: InnerAppBar(
            isBack: true,
            onTap: () {
              context.pushReplacementNamed(RouteConstants.signinScreen);
            },
          ),
        ),
        body: GestureDetector(
          onTap: () {
            FocusManager.instance.primaryFocus?.unfocus(); // Dismiss keyboard
          },
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.05,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: height * 0.02,
                  ),
                  Text(
                    'OTP Verification',
                    style: theme.textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: width * 0.075),
                  ),
                  SizedBox(
                    height: height * 0.02,
                  ),
                  Text(
                    'Enter the 6-digit code we sent you on $phoneNumber',
                    style: theme.textTheme.headlineSmall?.copyWith(
                        color: AppColor.lightGrey,
                        fontSize: width * 0.051,
                        fontWeight: FontWeight.w500),
                  ),
      // SizedBox(
      //   height: height * 0.025,
      // ),
      // Center(
      //   child: Text(
      //     '00:23',
      //     style: theme.textTheme.bodyLarge?.copyWith(
      //         color: AppColor.lightGrey,
      //         fontWeight: FontWeight.w500,
      //         fontSize: width * 0.041),
      //   ),
      // ),
                  SizedBox(
                    height: height * 0.025,
                  ),
      // Text(
      //  " controller.agr['phone']",
      //   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      // ),
      // SizedBox(height: 20),
      //                 Center(
      //                   child: Obx(() {
      //                     return Row(
      //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //                       children: List.generate(controller.otpLength, (index) {
      //                         bool isFocused =
      //                             controller.currentFocusIndex.value == index;
      //
      //                         return Container(
      //                           width: width * 0.125,
      //                           height: height * 0.056,
      //                           decoration: BoxDecoration(
      //                               border: Border.all(
      //                                   color: isFocused
      //                                       ? AppColor.gold
      //                                       : AppColor.borderColor,
      //                                   width: isFocused ? 2 : 1),
      //                               borderRadius: BorderRadius.circular(8),
      //                               color: AppColor.secondary),
      //                           child: TextField(
      //                             cursorColor: Colors.white,
      //                             controller: controller.controllers[index],
      //                             onChanged: (value) {
      //                               if (value.length == 1 &&
      //                                   index < controller.otpLength - 1) {
      //                                 FocusScope.of(context).nextFocus();
      //                               } else if (value.isEmpty && index > 0) {
      //                                 FocusScope.of(context).previousFocus();
      //                               } else if (value.length == 6||value.length <= 2) {
      //                                 controller._pasteOtp(value);
      //                               }
      //                               controller.otpCode[index] = value;
      //                             },
      //                             textAlign: TextAlign.center,
      //                             keyboardType: TextInputType.number,
      //                             maxLength: 6,
      //                             decoration: const InputDecoration(
      //                               counterText: '',
      //                               border: InputBorder.none,
      //                             ),
      //                             style: TextStyle(
      //                                 color: isFocused
      //                                     ? AppColor.lightGrey
      //                                     : Colors.white),
      //                           ),
      //                         );
      //                       }),
      //                     );
      //                   }),
      //                 ),
      
                  Center(
                      child:
                          // Obx(() {
                          //return
                          PinCodeTextField(
      
                    enablePinAutofill: false,
                            useExternalAutoFillGroup: false,
                    useHapticFeedback: false,
                    enabled: true,
      
      
                    dialogConfig: DialogConfig(
      
                      affirmativeText: "OK",
                      negativeText: "Cancel",
                      dialogTitle: "Paste OTP",
                      dialogContent: "Do you want to paste ",
                      platform: PinCodePlatform.iOS,
                    ),
                    // This prevents the paste dialog
      
                    appContext: context,
      
                
      
      
      
                    length: controller.otpLength,
                    cursorColor: Colors.white,
                    keyboardType: TextInputType.number,
                    textStyle: const TextStyle(color: Colors.white, fontSize: 20),
                    obscureText: false,
                    animationType: AnimationType.fade,
      
                    pastedTextStyle: TextStyle(
                      color: AppColor.gold,
                      fontWeight: FontWeight.bold,
                    ),
                            hintStyle: TextStyle(
                              color: AppColor.white,
                              fontSize: width * 0.041,
                            ),
      
      
      
      
                    pinTheme: PinTheme(
                      disabledColor: Colors.grey,
                      errorBorderColor: Colors.red,
                      shape: PinCodeFieldShape.box,
                      borderRadius: BorderRadius.circular(8),
                      fieldHeight: height * 0.056,
                      fieldWidth: width * 0.125,
                      activeFillColor: AppColor.gold,
                      inactiveFillColor: AppColor.grey,
                      selectedFillColor: AppColor.secondary,
                      inactiveColor: AppColor.borderColor,
                      activeColor: AppColor.gold,
                      selectedColor: AppColor.gold,
                    ),
                    backgroundColor: theme.primaryColor,
                    enableActiveFill: true,
                    autoDisposeControllers: false,
      
                    controller: controller
                        .otpTextController, // Using the controller from OtpController
                    onCompleted: (otp) {
                      controller.verifyOtp(
                          goRouter, phoneNumber, verificationId, user);
                    },
                    autoDismissKeyboard: true,
      
                    onChanged: (value) {
                      controller.otpCode.value = value.split('');
                    },
                  )
                      // }),
                      ),
      
                  SizedBox(height: height * 0.008),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Haven’t received yet?',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: AppColor.lightGrey,
                          fontSize: width * 0.041,
                        ),
                      ),
                      TextButton(
                        onPressed: () async {
                          await controller.resendOtp();
                        },
                        child: Text(
                          'Resend',
                          style: theme.textTheme.bodyLarge?.copyWith(
                              color: AppColor.gold, fontSize: width * 0.041),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: height * 0.12,
                  ),
      //  Obx(() =>
      // controller.isLoading.value
      //     ? CircularProgressIndicator()
      //
                  Obx(
                    () => controller.isLoading.value
                        ? Center(
                            child: CircularProgressIndicator(
                              color: AppColor.gold,
                            ),
                          )
                        : Center(
                            child: CW.commonElevatedButton(
                                height: height * 0.058,
                                width: width * 0.85,
      // contentPadding: EdgeInsets.symmetric(
      //     horizontal: width * 0.08, vertical: height * 0.025),
                                onPressed: () {
                                  controller.verifyOtp(goRouter, phoneNumber,
                                      verificationId, user);
                                },
                                child: Text(
                                  'Verify OTP',
                                  style: theme.textTheme.bodyLarge!.copyWith(
                                    fontWeight: FontWeight.bold,
                                    fontSize: width * 0.041,
                                    color: theme.primaryColor,
                                  ),
                                )),
                          ),
                  )
      // )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
  Future<String?> _getClipboardText() async {
    ClipboardData? clipboardData = await Clipboard.getData(Clipboard.kTextPlain);
    return clipboardData?.text;
  }
  void _showPasteDialog(BuildContext context, String otpText) {
    showDialog(
      context: context,

      builder: (context) => AlertDialog(

        content: Text("$otpText", style: theme.textTheme.headlineMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w500,
            letterSpacing: 12,
            fontSize: MediaQuery.sizeOf(context).width * 0.081),
        textAlign: TextAlign.center,
        ),
        contentTextStyle: TextStyle(color: Colors.white),
        backgroundColor: AppColor.secondary,
        actions: [

          TextButton(
            onPressed: () {
              controller.otpTextController.text = otpText;
              Navigator.pop(context);
            },
            child: Text("Paste", style: theme.textTheme.bodyLarge?.copyWith(
                color: AppColor.gold,
                fontWeight: FontWeight.w500,
                fontSize: MediaQuery.sizeOf(context).width * 0.041

            )), // Custom color for OK
          ),
        ],
      ),
    );
  }


}
