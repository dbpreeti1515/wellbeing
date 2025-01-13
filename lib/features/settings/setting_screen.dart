import 'package:financial_wellbeing/core/common/common_widget.dart';
import 'package:financial_wellbeing/core/constant/app_images.dart';
import 'package:financial_wellbeing/features/settings/controllers/settingController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../core/components/dialog/dailogs.dart';
import '../../core/constant/app_colors.dart';
import '../../core/routes/route_constant.dart';
import '../../theme/theme_helper.dart';

class SettingsScreen extends StatelessWidget {
  // ignore: use_super_parameters
  SettingsScreen({Key? key}) : super(key: key);
  final switchController = Get.put(SwitchController());
 final controller = Get.put(SettingController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Obx((){
      return controller.isLoading.value
          ?Center(child: CircularProgressIndicator(),)
          :Scaffold(
          backgroundColor: theme.primaryColor,
          body: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.07),
                child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  SizedBox(height: height * 0.10),
                  Text(
                    'Settings',
                    style: theme.textTheme.headlineLarge?.copyWith(
                      fontSize: width * 0.081,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  ListView.builder(
                    itemCount: settingsOptions.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final option = settingsOptions[index];
                      return Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              if (option.onTap != null) {
                                option.onTap!(context); // Pass BuildContext to onTap
                              }
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColor.secondary,
                                borderRadius: _getBorderRadius(index),
                              ),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 18, vertical: 18),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Image.asset(option.leadingIcon),
                                      const SizedBox(width: 15),
                                      Text(
                                        option.title,
                                        style:
                                        theme.textTheme.headlineLarge?.copyWith(
                                          fontSize: width * 0.035,
                                          color: AppColor.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                  if (option.trailingIcon != null)
                                    Image.asset(option.trailingIcon!)
                                  else if (option.trailingWidget != null)
                                    option.trailingWidget!,
                                ],
                              ),
                            ),
                          ),
                          const Commondivider(),
                        ],
                      );
                    },
                  ),

                  Obx((){
                    return controller.isLoading.value
                        ?Center(child: CircularProgressIndicator(),)
                        :SizedBox();
                  })
                ]),
              )));
    });
  }

  BorderRadius _getBorderRadius(int index) {
    if (index == 0) {
      return const BorderRadius.only(
        topLeft: Radius.circular(10),
        topRight: Radius.circular(10),
      );
    } else if (index == settingsOptions.length - 1) {
      return const BorderRadius.only(
        bottomLeft: Radius.circular(10),
        bottomRight: Radius.circular(10),
      );
    } else {
      return BorderRadius.zero;
    }
  }
}

class Commondivider extends StatelessWidget {
  const Commondivider({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 0.18, vertical: 0.18),
      color: AppColor.lightGrey,
    );
  }
}

class SwitchController extends GetxController {
  static SwitchController get instance =>SwitchController();
  // Observable state for the switch
  RxBool isSwitched = false.obs;
  final isLoading = false.obs;
  // Method to toggle the switch
  void toggleSwitch(bool value) {
    isSwitched.value = value;
  }
}

//---------------model create-----------------
class SettingsOption {
  final String title;
  final String leadingIcon;
  final String? trailingIcon;
  final void Function(BuildContext)? onTap;
  final Widget? trailingWidget; // For widgets like a switch
  SettingsOption({
    required this.title,
    required this.leadingIcon,
    this.trailingIcon,
    this.trailingWidget,
    this.onTap,
  });
}
final controller = SwitchController.instance;
//list --------------------
final List<SettingsOption> settingsOptions = [
  SettingsOption(
    title: 'Edit Profile',
    leadingIcon: AppImage.profileIcon,
    trailingIcon: AppImage.rightarrow,
    onTap: (context) =>
        context.pushReplacementNamed(RouteConstants.editProfileScreen,extra: true),
  ),
  SettingsOption(
    title: 'Change Password',
    leadingIcon: AppImage.changepasswordIcon,
    trailingIcon: AppImage.rightarrow,
    onTap: (context) =>
        context.pushReplacementNamed(RouteConstants.resetPassword, extra: true),
  ),
  SettingsOption(
    title: 'Notifications',
    leadingIcon: AppImage.notification,
    trailingWidget: Obx(
      () => Switch(
        activeColor: AppColor.primary, // Thumb color when active
        activeTrackColor: AppColor.white, // Track color when active
        inactiveThumbColor: AppColor.grey, // Thumb color when inactive
        inactiveTrackColor: AppColor.borderColor, // Track color when inactive
        value: Get.find<SwitchController>().isSwitched.value,
        onChanged: (value) => Get.find<SwitchController>().toggleSwitch(value),
      ),
    ),
  ),
  SettingsOption(
    title: 'History',
    leadingIcon: AppImage.changepasswordIcon,
    trailingIcon: AppImage.rightarrow,
    onTap: (context) =>
        context.pushReplacementNamed(RouteConstants.historyScreen),
  ),
  SettingsOption(
    title: 'Privacy Policy',
    leadingIcon: AppImage.privacyIcon,
    trailingIcon: AppImage.rightarrow,
    onTap: (context) =>
        context.pushReplacementNamed(RouteConstants.privacyPolicy),
  ),
  SettingsOption(
    title: 'Customer Support',
    leadingIcon: AppImage.privacyIcon,
    trailingIcon: AppImage.rightarrow,
    onTap: (context) =>
        context.pushReplacementNamed(RouteConstants.customerSupport),
  ),
  SettingsOption(
    title: 'Terms & Conditions',
    leadingIcon: AppImage.privacyIcon,
    trailingIcon: AppImage.rightarrow,
    onTap: (context) =>
        context.pushReplacementNamed(RouteConstants.termsCondtition),
  ),
  SettingsOption(
    title: 'Log Out',
    leadingIcon: AppImage.logoutIcon,
    onTap: (context) {
      controller.isLoading.value= false;
      Dialogs.showLogoutDialog(context);
      controller.isLoading.value= false;
    },
  ),
];
