import 'package:financial_wellbeing/core/routes/route_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../data/repositories/auth/auth_repository.dart';
import '../../../theme/theme_helper.dart';
import '../../common/common_widget.dart';
import '../../constant/app_colors.dart';
import '../buttons/sideOutlineButton.dart';
import '../text/heading_text.dart';

class Dialogs {
  static void showAlertDialog(BuildContext context, String? currentAssessment) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        final height = MediaQuery.sizeOf(context).height;
        final width = MediaQuery.sizeOf(context).width;
        return Dialog(
          insetPadding: EdgeInsets.symmetric(
              horizontal: MediaQuery.sizeOf(context).width * 0.05),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.sizeOf(context).width * 0.05,
              vertical: MediaQuery.sizeOf(context).height * 0.02,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.01),
                // Close button at the top-right

                Text( 'Alert!',style: theme.textTheme.headlineSmall?.copyWith(fontSize: width* 0.051),),
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.004),

                SizedBox(height: MediaQuery.sizeOf(context).height * 0.015),
                Text(
                  'For personalized AI analysis and better insights, share a few details.  In the meantime, check out these product options.',
                  textAlign: TextAlign.start,
                  style: theme.textTheme.bodyMedium!.copyWith(

                    fontSize: width * 0.0361,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: height * 0.02),

                Align(
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SideOutlineButton(
                          title: 'Cancel',
                          onPressed: () {
                            context.pop();
                          },
                          buttonWidth: width * 0.05,
                          buttonHeight: height * 0.031,
                          buttonTextStyle: theme.textTheme.bodyLarge?.copyWith(
                              fontSize: width * 0.041,
                              fontWeight: FontWeight.w500),
                        ),
                        SizedBox(
                          width: width * 0.06,
                        ),
                        CW.commonElevatedButton(
                            height: height * 0.05,
                            width: width * 0.25,
                            buttonMargin: EdgeInsets.only(right: width * 0.05),
                            borderRadius: 5,
                            contentPadding: EdgeInsets.symmetric(),
                            buttonColor: AppColor.borderColor,
                            onPressed: () {
                              print('mortgage screen called');
                              context.pushNamed(
                                  RouteConstants.mortgageFormScreen,
                                  extra: [currentAssessment, ""]);
                              context.pop();
                            },
                            child: Text(
                              "Proceed",
                              style: theme.textTheme.bodyLarge?.copyWith(
                                  fontSize: width * 0.041,
                                  fontWeight: FontWeight.w500),
                            )),
                      ],
                    ))
              ],
            ),
          ),
        );
      },
    );
  }

  static void showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        final height = MediaQuery.sizeOf(context).height;
        final width = MediaQuery.sizeOf(context).width;
        return Dialog(
          insetPadding: EdgeInsets.symmetric(
              horizontal: MediaQuery.sizeOf(context).width * 0.07),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.sizeOf(context).width * 0.05,
              vertical: MediaQuery.sizeOf(context).height * 0.02,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.01),
                // Close button at the top-right

                Center(
                  child: Text(
                    'Log Out ?',
                    style: theme.textTheme.headlineSmall
                        ?.copyWith(fontSize: width * 0.051),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.004),

                SizedBox(height: MediaQuery.sizeOf(context).height * 0.015),
                Text(
                  'Are you sure you want to log out? You will need to log in again to access your account.',
                  textAlign: TextAlign.left,
                  style: theme.textTheme.bodyMedium!.copyWith(
                    fontSize: width * 0.0361,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: height * 0.025),

                Align(
                    alignment: Alignment.bottomRight,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SideOutlineButton(
                          title: 'No',
                          onPressed: () {
                            context.pop();
                          },
                          buttonWidth: width * 0.1,
                          buttonHeight: height * 0.028,
                          buttonTextStyle: theme.textTheme.bodyLarge?.copyWith(
                              fontSize: width * 0.041,
                              fontWeight: FontWeight.w500),
                        ),
                        SizedBox(
                          width: width * 0.06,
                        ),
                        CW.commonElevatedButton(
                            height: height * 0.05,
                            width: width * 0.25,
                            buttonMargin: EdgeInsets.only(right: width * 0.05),
                            borderRadius: 5,
                            contentPadding: EdgeInsets.symmetric(),
                            buttonColor: AppColor.borderColor,
                            onPressed: () {
                              AuthRepository.instance.logout(context);
                            },
                            child: Text(
                              "Yes",
                              style: theme.textTheme.bodyLarge?.copyWith(
                                  fontSize: width * 0.041,
                                  fontWeight: FontWeight.w500),
                            )),
                      ],
                    ))
              ],
            ),
          ),
        );
      },
    );
  }

  static void showAssessmentDialog(
      BuildContext context, String? currentAssessment) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        final height = MediaQuery.sizeOf(context).height;
        final width = MediaQuery.sizeOf(context).width;
        return Dialog(
          backgroundColor: AppColor.secondary,
          alignment: Alignment.center,
          insetPadding: EdgeInsets.symmetric(
              horizontal: MediaQuery.sizeOf(context).width * 0.05),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.sizeOf(context).width * 0.02,
              vertical: MediaQuery.sizeOf(context).height * 0.02,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.01),
                // Close button at the top-right

                Text( 'Alert!',style: theme.textTheme.headlineSmall?.copyWith(fontSize: width* 0.051),),
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.004),

                SizedBox(height: MediaQuery.sizeOf(context).height * 0.015),
                Text(
                  'For personalized AI analysis and better insights, share a few details.  In the meantime, check out these product options.',
                  textAlign: TextAlign.start,
                  style: theme.textTheme.bodyMedium!.copyWith(

                    fontSize: width * 0.0361,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: height * 0.02),

                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CW.commonElevatedButton(
                            height: height * 0.05,
                            borderRadius: 5,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: width * 0.1,
                            ),
                            buttonColor: AppColor.gold,
                            onPressed: () {
                              context.pushNamed(
                                        RouteConstants.mortgageFormScreen,
                                        extra: [currentAssessment, ""]);
                              // context.pushNamed(
                              //   RouteConstants.docusignScreen,
                              // );
                              context.pop();
                            },
                            // onPressed: () {

                            //   context.pushNamed(
                            //       RouteConstants.mortgageFormScreen,
                            //       extra: [currentAssessment, ""]);
                            //   context.pop();
                            // },
                            child: Text(
                              "Get Personalized Assessment",
                              style: theme.textTheme.bodyLarge?.copyWith(
                                  fontSize: width * 0.036,
                                  color: AppColor.primary,
                                  fontWeight: FontWeight.w500),
                            )),
                        Tooltip(
                          message:
                              'Let our AI do the heavy lifting for you! By choosing a personalized assessment, our advanced AI will analyze the products you actually have and compare them to what’s available in the market.',
                          child:
                            Icon(
                              Icons.info_outline,
                              color: AppColor.white,
                            ),
                          ),

                      ],
                    ),
                    SizedBox(
                      height: height * 0.015,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SideOutlineButton(
                          title: 'Continue Without Personalized Assessment',
                          onPressed: () {
                            // final timestamp = DateTime.now().millisecondsSinceEpoch;
                            // context.go('/home_screen?index=2&timestamp=$timestamp');

                            context.pushNamed(
                                RouteConstants.mortgageAssessmentScreen);
                            context.pop();
                          },
                          buttonHeight: height * 0.035,
                          buttonTextStyle: theme.textTheme.bodySmall?.copyWith(
                              fontSize: width * 0.031,
                              fontWeight: FontWeight.w600),
                        ),
                        Tooltip(
                          message:
                          'If you prefer to skip personalization, you can still explore general products and features.' ,
                          child:
                          Icon(
                            Icons.info_outline,
                            color: AppColor.white,
                          ),
                        ),

                      ],
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
