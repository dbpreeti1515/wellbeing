import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/common/common_widget.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/routes/route_constant.dart';
import '../../../../theme/theme_helper.dart';
import '../../controllers/signin_controller.dart';
class SingInButton extends StatelessWidget {
  SingInButton({
    super.key,
  });

  final controller = SignInController.instance;
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final goRouter = GoRouter.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.02),
      child: Column(
        children: [
          SizedBox(height: height * 0.015),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              CW.commonElevatedButton(
                  onPressed: () {
                    controller.clickOnSignIn(goRouter,context);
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
                  )),
              SizedBox(
                height: height * 0.015,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: Text('Don’t have an account? ',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyLarge!.copyWith(
                            fontSize: width * 0.041,
                            color: AppColor.lightGrey)),
                  ),
                  SizedBox(
                    width: width * 0.01,
                  ),
                  TextButton(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(40, 30),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () {
                      context.pushReplacementNamed(RouteConstants.signupScreen);
                    },
                    child: Text(
                      'Register here',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyLarge!.copyWith(
                          fontSize: width * 0.041,
                          color: AppColor.gold,
                          fontWeight: FontWeight.w600,
                          decorationStyle: TextDecorationStyle.solid,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColor.gold),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: height * 0.012,
              ),
            ],
          ),
        ],
      ),
    );
  }
}