import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/common/common_widget.dart';
import '../../../../core/routes/route_constant.dart';
import '../../../../theme/theme_helper.dart';
import '../../controllers/mortgage_form_controller.dart';

class NextButton extends StatelessWidget {
  NextButton({
    super.key,


    required this.CurrentForm,
    this.formid,
  });


  final  controller = MortgageFormController.instance;
  final String CurrentForm;
  final String? formid;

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

            controller.submitForm(CurrentForm,context,formid);
            if(formid != null){
              print(formid);
              // context.pushNamed(
              //     RouteConstants.productDetailsScreen,  extra: formid);
            }else{
              print("Form Id is null ");
            }


          },
        ),
        SizedBox(height: height * 0.1),
      ],
    );
  }
}