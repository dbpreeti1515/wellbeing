import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constant/app_colors.dart';
import '../../../../core/validator/validator.dart';
import '../../../../theme/theme_helper.dart';

class CustomDropDownmonth extends StatelessWidget {
  CustomDropDownmonth(
      {super.key,
        required this.label1,
        required this.selected1,
        required this.selected2,
        required this.options1,
        required this.options2});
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
            SizedBox(
              width: width * 0.4,
              child: TextFormField(
                  controller: selected1,
                  cursorColor: AppColor.white,
                  keyboardType: TextInputType.number,
                  validator: (value) => Validator.isYearValid(value: value, ),

                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,  // Only allows exactly 4 digits
                    LengthLimitingTextInputFormatter(4), // Limits input to 4 characters
                  ],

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
                        color: AppColor
                            .primary, // Change to your desired border color
                        width: 1.5, // Adjust the width of the border
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color:
                        AppColor.primary, // Border color when not focused
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color:
                        AppColor.borderColor, // Border color when focused
                        width: 2.0, // Thicker border on focus
                      ),
                    ),
                  )),
            ),
            SizedBox(
              width: width * 0.4,
              child: TextFormField(
                  controller: selected2,
                  cursorColor: AppColor.white,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d{1,2}$')), // Only allows up to 2 digits
                    LengthLimitingTextInputFormatter(2), // Limits input to 2 characters
                  ],
                  validator: (value) => Validator.isMonthValid(value: value,),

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
                        color: AppColor
                            .primary, // Change to your desired border color
                        width: 1.5, // Adjust the width of the border
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color:
                        AppColor.primary, // Border color when not focused
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color:
                        AppColor.borderColor, // Border color when focused
                        width: 2.0, // Thicker border on focus
                      ),
                    ),
                  )),
            ),
          ],
        ),
      ],
    );
  }
}