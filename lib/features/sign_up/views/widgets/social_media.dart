import 'package:financial_wellbeing/features/sign_up/controllers/signup_controller.dart';
import 'package:financial_wellbeing/features/sign_up/views/screen/linkedInScreen.dart';
import 'package:financial_wellbeing/features/sign_up/views/widgets/socia_media_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constant/app_svg.dart';
import '../../../../core/routes/route_constant.dart';
class SocialMedia extends StatelessWidget {

   SocialMedia({
    super.key,
  });

  final controller = Get.put(SignUpController());

  @override
  Widget build(BuildContext context) {
    final goRouter = GoRouter.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        SocialMediaButton(
          iconPath: AppSvg.google,
          onTap: (){
         controller.clickOnGoogleSignIn(goRouter);
        }, ),
        SocialMediaButton(iconPath: AppSvg.facebook,onTap: (){
          controller.clickOnFacebookLogin(goRouter);
        }, ),
        SocialMediaButton(iconPath: AppSvg.apple,onTap: (){
          controller.clickOnSignInWithApple(goRouter,context);
        }, ),
        SocialMediaButton(iconPath: AppSvg.linkedin,onTap: ()async{
         // GoRouter.of(context).
          //context.push(LinkedInAuthScreen!);
       //   controller.authenticateWithLinkedIn();
          //await LinkedInAuthService().signInWithLinkedIn();
         // context.pushNamed(RouteConstants.linkedInScreen);
        }, ),


      ],
    );
  }
}