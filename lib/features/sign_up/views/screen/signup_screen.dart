import 'package:financial_wellbeing/features/sign_up/views/widgets/heading_text.dart';
import 'package:financial_wellbeing/features/sign_up/views/widgets/social_media.dart';
import 'package:financial_wellbeing/features/sign_up/views/widgets/textfeild.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/common/common_method.dart';
import '../../../../core/common/common_widget.dart';
import '../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_svg.dart';
import '../../../../core/constant/app_text.dart';
import '../../../../core/routes/route_constant.dart';
import '../../../../core/validator/validator.dart';
import '../../../../theme/theme_helper.dart';
import '../../controllers/signup_controller.dart';
import '../widgets/or_text_widget.dart';
import '../widgets/signup_button.dart';
import '../widgets/signup_form.dart';

class SignUpScreen extends StatelessWidget {
  final SignUpController controller = Get.put(SignUpController());

  SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: theme.primaryColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height * 0.08),
        child: InnerAppBar(
            isBack: true,
            onTap: () {
              context.pushReplacementNamed(RouteConstants.signinScreen);
            }),
      ),
      body: Obx(() {
        return GestureDetector(
          onTap: () {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Padding(
            padding: EdgeInsets.only(
              left: width * 0.05,
              right: width * 0.05,
              bottom: height * 0.08,
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const HeadingSubheadingText(
                    heading: 'Sign Up',
                    subheading: 'Create a new account',
                  ),
                  SocialMedia(),
                  const OrTextWidget(
                    text: 'Create account manually',
                  ),
                  const SignUpForm(),
                  if (controller.isLoading.value == true)
                    Center(
                      child: CircularProgressIndicator(
                        color: AppColor.gold,
                      ),
                    )
                  else
                    SignUpButton(),
                  SizedBox(
                    height: height * 0.05,
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
