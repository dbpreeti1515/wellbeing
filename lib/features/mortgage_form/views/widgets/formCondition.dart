
import 'package:flutter/material.dart';

import '../../../../core/components/checkbox/custom_checkbox.dart';
import '../../../../core/constant/app_colors.dart';
import '../../controllers/mortgage_form_controller.dart';

class FormCondition extends StatelessWidget {
  FormCondition({
    super.key,


  });

  final  controller =MortgageFormController.instance;


  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Stack(
          children: [
            GestureDetector(
              onTap: () {
                controller
                    .hidePopup(); // Close popup when clicking outside
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomCheckBox(
                    label: "We can estimate it for you",
                    checkBoxValue: controller.isEstimateEnabled,
                  ),
                  IconButton(
                    onPressed: () {
                      controller.togglePopupVisibility();
                    },
                    icon: Icon(
                      Icons.info_outline,
                      color: AppColor.darkGrey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: height * 0.005),
        Stack(
          children: [
            GestureDetector(
              onTap: () {
                controller
                    .hidePopup(); // Close popup when clicking outside
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomCheckBox(
                    label:
                    "I consent to Wellbeing Financial generating an estimated value of my home",
                    checkBoxValue: controller.isConsentGiven,
                  ),
                  IconButton(
                    onPressed: () {
                      controller.togglePopupVisibility();
                    },
                    icon: Icon(
                      Icons.info_outline,
                      color: AppColor.darkGrey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: height * 0.03),
      ],
    );
  }
}