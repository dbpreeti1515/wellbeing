import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../../../../core/constant/app_colors.dart';
import '../../../../core/validator/validator.dart';
import '../../../../theme/theme_helper.dart';

class CountryCodePhoneTextField extends StatelessWidget {
  const CountryCodePhoneTextField({super.key, this.textEditController, this.focusNode});

  final TextEditingController? textEditController;
  final FocusNode? focusNode;
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          "Phone Number",
          style: theme.textTheme.bodyMedium?.copyWith(
            fontSize: width * 0.036,
          ),
          textAlign: TextAlign.start,
        ),
        SizedBox(height: height * 0.015),
        IntlPhoneField(

          cursorColor: AppColor.white,
          flagsButtonPadding: EdgeInsets.symmetric(horizontal: width * 0.03),
          flagsButtonMargin: EdgeInsets.symmetric(horizontal: width * 0.01),
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          style: theme.textTheme.bodyMedium?.copyWith(fontSize: width * 0.036),
          dropdownTextStyle:
          theme.textTheme.bodyMedium?.copyWith(fontSize: width * 0.036),
          showCountryFlag: false,
          focusNode: focusNode,
          keyboardType: TextInputType.phone,



          decoration: InputDecoration(
            fillColor: AppColor.secondary,
            labelStyle: theme.textTheme.bodyMedium?.copyWith(fontSize: width * 0.036),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: AppColor.borderColor, width: 2),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: AppColor.borderColor, width: 2),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: AppColor.borderColor, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.red, width: 2),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.red, width: 2),
            ),
            hintText: 'Enter your Mobile Number',
            hintStyle: theme.textTheme.bodyMedium
                ?.copyWith(fontSize: width * 0.036, color: AppColor.darkGrey),
            counter: Offstage(),
            filled: true,
          ),

          initialCountryCode: 'CA',

          onChanged: (phone) {
            if (textEditController != null) {
              textEditController!.text = phone.completeNumber;
            }
            print(phone.completeNumber);
          },

          onSaved: (phone) {
            if (textEditController != null) {
              textEditController!.text = phone?.completeNumber ?? '';
            }
          },
        )





      ],
    );
  }
}
