import 'package:flutter/material.dart';

import '../../../../core/common/common_widget.dart';
import '../../../../theme/theme_helper.dart';
import '../../controllers/mortgage_form_controller.dart';

class NextButton extends StatelessWidget {
  NextButton({
    super.key,


    required this.CurrentForm,
  });


  final  controller = MortgageFormController.instance;
  final String CurrentForm;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        CW.commonElevatedButton(
          height: height * 0.06,
          width: width,
          child: Text(
            "Next",
            style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: width * 0.041,
                fontWeight: FontWeight.w600,
                color: theme.primaryColor),
          ),
          onPressed: () {
            controller.submitForm(CurrentForm,context);
            //   context.pushNamed(
            //       RouteConstants.mortgageDetailsScreen);
          },
        ),
        SizedBox(height: height * 0.1),
      ],
    );
  }
}