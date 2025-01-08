import 'package:financial_wellbeing/features/sign_up/views/widgets/textfeild.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../core/common/common_widget.dart';
import '../../../core/components/appbar/inner_app_bar.dart';
import '../../../core/constant/app_colors.dart';
import '../../../core/constant/app_text.dart';
import '../../../core/validator/validator.dart';
import '../../../theme/theme_helper.dart';
import '../controller/forget_password_controller.dart';

class ForgetPasswordScreen extends GetView<ForgetPasswordController> {
  ForgetPasswordScreen({super.key});

  @override
  final controller = Get.put(ForgetPasswordController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final goRouter = GoRouter.of(context);
    return Obx(() {
      return Scaffold(
          backgroundColor: theme.colorScheme.surface,
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(height * 0.08),
            child: InnerAppBar(
              title: AppText.forgetPassword,
            ),
          ),
          body: Container(
            margin: EdgeInsets.symmetric(
                horizontal: width * 0.01, vertical: height * 0.01),
            padding: EdgeInsets.symmetric(horizontal: width * 0.03),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: height * 0.01,
                ),
                Text(AppText.resetEmail,
                    textAlign: TextAlign.left,
                    style: theme.textTheme.bodyMedium!.copyWith(
                        color: AppColor.grey,
                        fontFamily: 'Roboto',
                        fontSize: width * 0.036,
                        fontWeight: FontWeight.w500)),
                SizedBox(
                  height: height * 0.02,
                ),
                Form(
                  key: controller.formKey,
                  child: Column(
                    children: [
                      SizedBox(
                        height: height * 0.1,
                      ),
                      CustomeTextFeild(
                        controller: controller.emailController,
                        label: 'Email',
                        hintText: 'Enter your Email Address',
                        onChanged: (value) => () {},
                        validator: (value) => Validator.isEmailValid(value: value),
                      ),

                      SizedBox(
                        height: height * 0.03,
                      ),
                      controller.isLoading.value
                          ? Center(
                              child: CircularProgressIndicator(color: AppColor.white,),
                            )
                          :   CW.commonElevatedButton(
                          onPressed: () {
                            controller.clickOnSubmit(goRouter,context);
                           // controller.clickOnSignIn(goRouter);
                          },
                          height: height * 0.065,
                          width: width,
                          child: Text(
                            'Sign In',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: theme.primaryColor,
                              fontWeight: FontWeight.w600,
                              fontSize: width * 0.046,
                            ),
                          ))

                    ],
                  ),
                )
              ],
            ),
          ));
    });
  }
}
