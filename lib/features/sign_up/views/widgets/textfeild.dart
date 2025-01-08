import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/common/common_widget.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../theme/theme_helper.dart';

class CustomeTextFeild extends StatelessWidget {
  CustomeTextFeild(
      {super.key,
        required this.label,
        required this.hintText,
        this.suffixIcon,
        this.focusNode,
        this.inputFormatters,
        this.onChanged,
        this.keyboardType,
        this.maxLines,
        this.obscureText,
        this.validator,
        this.controller,
        this.readOnly,
        this.textInputAction,
        this.onFieldSubmitted,
        this.onTap,
        this.initialValue}); // Add initialValue parameter

  final String label, hintText;
  final String? initialValue; // Optional initial value
  Widget? suffixIcon;
  FormFieldValidator<String>? validator;
  bool? obscureText;
  ValueChanged<String>? onChanged;
  TextInputType? keyboardType;
  List<TextInputFormatter>? inputFormatters;
  TextEditingController? controller;
  bool? readOnly;
  int? maxLines;
  TextInputAction? textInputAction;
  ValueChanged<String>? onFieldSubmitted;
  FocusNode? focusNode;
  GestureTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    // If controller is not passed, initialize it with the initial value
    final TextEditingController effectiveController = controller ?? TextEditingController(text: initialValue);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontSize: width * 0.036,
          ),
        ),
        SizedBox(height: height * 0.015),
        CW.commonTextField(
            textInputAction: textInputAction,
            onFieldSubmitted: onFieldSubmitted,
            focusNode: focusNode,
            onTap: onTap,
            maxLines: maxLines,
            obscureText: obscureText,
            readOnly: readOnly ?? false,
            controller: effectiveController, // Use effective controller
            suffixIcon: suffixIcon,
            style: theme.textTheme.bodyMedium?.copyWith(fontSize: width * 0.036),
            hintText: hintText,
            hintStyle: theme.textTheme.bodyMedium
                ?.copyWith(fontSize: width * 0.036, color: AppColor.darkGrey),
            fillColor: theme.colorScheme.secondary,
            validator: validator,
            keyboardType: keyboardType,
            inputFormatters: inputFormatters,
            onChanged: onChanged),
      ],
    );
  }
}
