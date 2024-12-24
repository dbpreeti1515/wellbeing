import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_images.dart';
import '../../../../core/constant/app_text.dart';
import '../../../../core/routes/route_constant.dart';
import '../../../../theme/theme_helper.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({
    super.key,

  });



  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Drawer(
      backgroundColor: theme.primaryColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            height: 100,
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Image.asset(AppImage.profilepic),
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: RichText(
                              text: TextSpan(
                                  text: 'Welcome back!\n',
                                  style:
                                  theme.textTheme.headlineLarge?.copyWith(
                                    fontSize: width * 0.040,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: 'Jack Watson',
                                      style:
                                      theme.textTheme.headlineLarge?.copyWith(
                                        fontSize: width * 0.060,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    )
                                  ])),
                        ),
                      ],
                    )
                  ],
                ),
                const SizedBox(
                  height: 30,
                ),
                Column(
                  children: [
                    InkWell(
                      onTap: () {
                        context.pushReplacementNamed(
                            RouteConstants.uploadDocumentScreen);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 8),
                        decoration: BoxDecoration(
                            border: Border.all(color: AppColor.borderColor),
                            borderRadius: BorderRadius.circular(12),
                            color: AppColor.secondary),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Image.asset(AppImage.uploadLogo),
                            Text(
                              AppText.uploaddoc,
                              style: theme.textTheme.headlineLarge?.copyWith(
                                fontSize: width * 0.040,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    InkWell(
                      onTap: () {
                        context.pushReplacementNamed(
                            RouteConstants.financialEducationScreen);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 8),
                        decoration: BoxDecoration(
                            border: Border.all(color: AppColor.borderColor),
                            borderRadius: BorderRadius.circular(12),
                            color: AppColor.secondary),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Image.asset(AppImage.financial2Logo),
                            Text(
                              AppText.financialeducation,
                              style: theme.textTheme.headlineLarge?.copyWith(
                                fontSize: width * 0.040,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 8),
                      decoration: BoxDecoration(
                          border: Border.all(color: AppColor.borderColor),
                          borderRadius: BorderRadius.circular(12),
                          color: AppColor.secondary),
                      child: Row(
                        children: [
                          const SizedBox(
                            width: 23,
                          ),
                          SizedBox(
                              width: 27,
                              child: Image.asset(AppImage.chatLogo)),
                          const SizedBox(
                            width: 18,
                          ),
                          Text(
                            AppText.chat,
                            style: theme.textTheme.headlineLarge?.copyWith(
                              fontSize: width * 0.040,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}