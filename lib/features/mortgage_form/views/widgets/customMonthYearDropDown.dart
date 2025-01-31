import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constant/app_colors.dart';
import '../../../../core/validator/validator.dart';
import '../../../../theme/theme_helper.dart';

class CustomDropDownMonth extends StatelessWidget {
  CustomDropDownMonth({
    super.key,
    required this.label1,
    required this.selected1,
    required this.selected2,
    required this.options1,
    required this.options2,
  });

  final String label1;
  final TextEditingController selected1;
  final TextEditingController selected2;
  final List<String> options1;
  final List<String> options2;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: height * 0.008),
        Text(
          label1,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontSize: width * 0.036,

          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Dropdown for Year
            SizedBox(
              width: width * 0.4,
              child: DropdownButtonFormField<String>(
                value: selected1.text.isEmpty ? null : selected1.text,
                onChanged: (value) {
                  selected1.text = value!;
                },
                items: options1
                    .map((year) => DropdownMenuItem<String>(
                  value: year,
                  child: Text(
                    year,
                    style: theme.textTheme.bodyMedium,
                  ),
                ))
                    .toList(),
                decoration: InputDecoration(
                  contentPadding:
                  EdgeInsets.symmetric(horizontal: 20, vertical: 13),
                  filled: true,
                  hintText: "Year",
                  hintStyle: theme.textTheme.bodyMedium?.copyWith(
                      fontSize: width * 0.036, color: AppColor.darkGrey),
                  fillColor: AppColor.secondary,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: AppColor.primary,
                      width: 1.5,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: AppColor.primary,
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: AppColor.borderColor,
                      width: 2.0,
                    ),
                  ),
                ),
                dropdownColor: AppColor.secondary,
                menuMaxHeight: 5 * height * 0.06, // Set max height to display 5 items
              ),
            ),
            // Dropdown for Month
            SizedBox(
              width: width * 0.4,
              child: DropdownButtonFormField<String>(
                value: selected2.text.isEmpty ? null : selected2.text,
                onChanged: (value) {
                  selected2.text = value!;
                },
                items: options2
                    .map((month) => DropdownMenuItem<String>(
                  value: month,
                  child: Text(
                    month,
                    style: theme.textTheme.bodyMedium,
                  ),
                ))
                    .toList(),
                decoration: InputDecoration(
                  contentPadding:
                  EdgeInsets.symmetric(horizontal: 20, vertical: 13),
                  filled: true,
                  hintText: "Month",
                  hintStyle: theme.textTheme.bodyMedium?.copyWith(
                      fontSize: width * 0.036, color: AppColor.darkGrey),
                  fillColor: AppColor.secondary,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: AppColor.primary,
                      width: 1.5,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: AppColor.primary,
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: AppColor.borderColor,
                      width: 2.0,
                    ),
                  ),
                ),
                dropdownColor: AppColor.secondary,
                menuMaxHeight: 5 * height * 0.06, // Set max height to display 5 items
              ),
            ),
          ],
        ),
      ],
    );
  }
}