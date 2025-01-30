import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../main.dart';
import '../../constant/app_colors.dart';

class AppSnackBar {
  static hideSnackBar() =>
      ScaffoldMessenger.of(Get.context!).hideCurrentSnackBar();

  static customToast({required message}) {
    ScaffoldMessenger.of(Get.context!).showSnackBar(
      SnackBar(
        elevation: 0,
        content: Container(
          padding: const EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.8),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              message,
              style: TextStyle(
                color: AppColor.white,
                fontWeight: FontWeight.w500,
                fontSize: 12,
              ),
            ),
          ),
        ),
        duration: const Duration(seconds: 3),
        // backgroundColor: AppColor.transparent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  static void showWarning({required title, message = ''}) {
    Get.snackbar(
      title,
      message,
      isDismissible: true,
      shouldIconPulse: true,
      colorText: Colors.white,
      backgroundColor: const Color.fromARGB(255, 255, 166, 0),
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(20),
      icon: Icon(
        Icons.warning,
        color: AppColor.white,
      ),
    );
  }

  static customToastWithIcon({required message, required IconData icon}) {
    ScaffoldMessenger.of(Get.context!).showSnackBar(
      SnackBar(
        elevation: 0,
        content: Container(
          padding: const EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: AppColor.black,
                size: 18,
              ),
              const SizedBox(width: 10),
              Text(
                message,
                style: TextStyle(
                  color: AppColor.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        duration: const Duration(seconds: 3),
        backgroundColor: AppColor.transparent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }


  static void showError(BuildContext context, {required title, message = ''}) {


    final snackBar = SnackBar(
      content: Text(
        title,
        style: TextStyle(color: Colors.white),
      ),
      backgroundColor: AppColor.grey,
      duration: Duration(seconds: 4),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }




  static void show({
    required BuildContext context,
    required String title,
    String message = '',
  }) {
    if (context.mounted) {
    final snackBar = SnackBar(
      content: Row(
        children: [
          // Icon(
          //   Icons.check, // Make sure to import Iconsax from the relevant package
          //   color: AppColor.white,
          // ),
          // const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (message.isNotEmpty)
                  Text(
                    message,
                    style: const TextStyle(color: Colors.white),
                  ),
              ],
            ),
          ),
        ],
      ),
      backgroundColor: Colors.grey,
      duration: const Duration(seconds: 3),
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.all(20),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  static void showSuccess(BuildContext context, {required title,}) {
    final snackBar = SnackBar(
      content: Text(
        title,
        style: TextStyle(color: Colors.white),
      ),
      backgroundColor: AppColor.grey,
      duration: Duration(seconds: 4),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);

  }

}

