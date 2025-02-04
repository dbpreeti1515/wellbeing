import 'package:financial_wellbeing/core/constant/app_images.dart';
import 'package:financial_wellbeing/features/equity_details/controllers/equity_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:go_router/go_router.dart';

import '../../../core/common/common_widget.dart';
import '../../../core/components/appbar/inner_app_bar.dart';
import '../../../core/components/divider/common_divider.dart';
import '../../../core/components/text/heading_text.dart';
import '../../../core/constant/app_colors.dart';
import '../../../core/routes/route_constant.dart';
import '../../../theme/theme_helper.dart';
import '../../mortgage_details/views/widgets/details_row.dart';

class EquityDetailsScreen extends StatelessWidget {
   EquityDetailsScreen({super.key});

  final controller = Get.put(EquityDetailsController());
  @override
  Widget build(BuildContext context) {
   // controller.fetchEquityData();
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: theme.primaryColor,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(height * 0.08),
          child: InnerAppBar(
            title: 'Equity',
            isBack: false,
          ),
        ),

        body: Obx((){
          return Padding(
            padding: EdgeInsets.symmetric(
                horizontal: width * 0.06,
                vertical: height* 0.01
            ),
            child:controller.isEquityAvailable.value==false?
            Container(
              width: width,
              height: height,
              decoration: BoxDecoration(image: DecorationImage(
                  alignment: Alignment.topCenter,
                  image: AssetImage(AppImage.no_equity))),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text('No Equity',style: theme.textTheme.headlineSmall?.copyWith(
                      fontSize: width * 0.051
                  ),) ,
                  SizedBox(height: height * 0.02),
                  Text('It seems you haven’t added any equity details yet.Equity information helps us provide tailored insights and recommendations for your financial well-being.',style: theme.textTheme.bodyMedium?.copyWith(
                      fontSize: width * 0.036
                  ),
                    textAlign: TextAlign.center,),
                  SizedBox(height: height * 0.1),

                  CW.commonElevatedButton(
                    height: height * 0.06,
                    width: width * 0.9,
                    onPressed: () {
                      final timestamp = DateTime.now();
                      context.pushNamed(RouteConstants
                          .equityDetailsScreen,extra: controller.formId,  );
                    },
                    child: Text(
                      'Edit Equity Details',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontSize: width * 0.041,
                        color: AppColor.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.05),
                ],
              ),
            ):
            SingleChildScrollView(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                SizedBox(height: height * 0.02),
                Container(
                    width: width,
                    padding: EdgeInsets.all(width * 0.05),
                    decoration: BoxDecoration(
                        color: AppColor.secondary,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColor.borderColor)),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Total available equity',
                            style: theme.textTheme.bodyMedium?.copyWith(
                                fontSize: width * 0.036
                            ),),

                          Text(
                            '\$${controller.totalEquityValue.toString()}',
                            style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: width * 0.071),
                          ),
                          SizedBox(height: height * 0.01),

                          CommonDivider(
                            color: AppColor.borderColor,
                          ),
                          SizedBox(height: height * 0.005),

                          DetailsRow(
                            label: 'Total Value of all Properties Owned:',
                            value: "\$${controller.propertyValue.toString()}",
                            fontWeight: FontWeight.w300,
                            color: Colors.white,
                          ),
                          DetailsRow(
                            label: 'Total Value of all Other Assests:',
                            value: "\$${controller.assetValue.toString()}",
                            fontWeight: FontWeight.w300,
                            color: Colors.white,
                          ),
                          // DetailsRow(
                          //   label: 'Total Value of all Mortgages:',
                          //   value: "\$${controller.totalMortagagesValue.toString()}",
                          //   fontWeight: FontWeight.w300,
                          //   color: Colors.white,
                          // ),
                          DetailsRow(
                            label: 'Credit Score:',
                            value: "${controller.creditScore.toString()}",
                            fontWeight: FontWeight.w300,
                            color: Colors.white,
                          ),
                          DetailsRow(
                            label: 'Annual Household Income:',
                            value: "\$${controller.reportedAnnualHousehold.toString()}",
                            fontWeight: FontWeight.w300,
                            color: Colors.white,
                          ),
                          DetailsRow(
                            label: 'Total Value of all Mortgages:',
                            value: '\$${controller.totalMortagagesValue}',
                            fontWeight: FontWeight.w300,
                            color: Colors.white,
                          ),

                        ])),
                SizedBox(height: height * 0.03),

                CW.commonElevatedButton(
                  height: height * 0.06,
                  width: width * 0.9,
                  onPressed: () {
                    context.pushNamed(RouteConstants
                        .equityDetailsScreen,extra: controller.formId);

                  },
                  child: Text(
                    'Edit Equity Details',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontSize: width * 0.041,
                      color: AppColor.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: height * 0.1),
              ]),
            ),
          );
        })
    );
  }
}
