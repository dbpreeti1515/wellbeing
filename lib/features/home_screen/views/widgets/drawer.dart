import 'dart:io';

import 'package:financial_wellbeing/features/home_screen/controllers/home_screen_controller.dart';
import 'package:financial_wellbeing/features/home_screen/views/screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/components/image/custom_image_view.dart';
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
    final controller = HomeScreenController.instance;
    return Drawer(
      backgroundColor: theme.primaryColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: height * 0.1,
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.05,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    //Image.asset(AppImage.profilepic),
                    Center(
                      child: Container(
                        width: width * 0.145,
                        height: height * 0.065,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white,
                            // Adjust the border color as per your theme
                            width: 2.5, // Border width
                          ),
                        ),
                        child: ClipOval(
                          child: Obx(() {
                            if (controller.isProfileImageLoading.value) {
                              return Shimmer.fromColors(
                                baseColor: Colors.grey[300]!,
                                highlightColor: Colors.grey[100]!,
                                child: Container(
                                  width: width * 0.4,
                                  height: height * 0.185,
                                  color: Colors.white,
                                ),
                              );

                              // Display the picked image

                            } else {
                              // Display the default or existing image
                              return CustomImageView(
                                imagePath: controller
                                    .user.value.userImage!.isNotEmpty
                                    ? controller
                                    .user.value.userImage
                                    : AppImage.user_dummy,
                                fit: BoxFit.cover,
                                width: width * 0.2,
                                height: height * 0.1,
                              );
                            }
                          }),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          right: width * 0.02,
                          left: width * 0.02,
                          ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            'Welcome back!',
                            style: theme.textTheme.headlineLarge?.copyWith(
                              fontSize: width * 0.031,
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(
                            width: width * 0.45,
                            child: Text(
                              controller.user.value.firstName.toString() +
                                  controller.user.value.lastName.toString(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.headlineLarge?.copyWith(
                                fontSize: width * 0.051,
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                ListView.separated(
                    shrinkWrap: true,
                    padding: EdgeInsets.symmetric(vertical: height * 0.035),
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          context.pushReplacementNamed(
                              RouteConstants.uploadDocumentScreen);
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              vertical: height * 0.015,
                              horizontal: width * 0.065),
                          decoration: BoxDecoration(
                              border: Border.all(color: AppColor.borderColor),
                              borderRadius: BorderRadius.circular(12),
                              color: AppColor.secondary),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.asset(controller.drawerList[index].image),
                              SizedBox(
                                width: width * 0.025,
                              ),
                              Text(
                                controller.drawerList[index].title,
                                style: theme.textTheme.headlineLarge?.copyWith(
                                  fontSize: width * 0.040,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => SizedBox(
                          height: height * 0.015,
                        ),
                    itemCount: controller.drawerList.length),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
