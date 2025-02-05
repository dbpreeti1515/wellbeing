import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:financial_wellbeing/features/equity/controllers/equity_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:go_router/go_router.dart';

import '../../../core/common/common_widget.dart';
import '../../../core/components/appbar/inner_app_bar.dart';
import '../../../core/components/dropdown/customDropdown.dart';
import '../../../core/components/text/heading_text.dart';
import '../../../core/constant/app_list.dart';
import '../../../core/routes/route_constant.dart';
import '../../../core/validator/validator.dart';
import '../../../data/models/mortgageModel.dart';
import '../../../theme/theme_helper.dart';
import '../../sign_up/views/widgets/textfeild.dart';

class EquityScreen extends StatefulWidget {
  EquityScreen({super.key,this.formid});
  final String? formid;


  @override
  State<EquityScreen> createState() => _EquityScreenState();
}

class _EquityScreenState extends State<EquityScreen> {
  final controller = Get.put(EquityController());
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  @override
  void initState() {
    super.initState();
    if (widget.formid != null) {
      fetchEquityDataById(widget.formid!);
      // controller.formid.value = widget.formid!;
    }
  }
  Future<void> fetchEquityDataById(String formid) async {
    try {
      // Fetch the document data for the given formid
      DocumentSnapshot<Map<String, dynamic>> snapshot =
      await _firestore.collection('Equity').doc(formid).get();

      if (snapshot.exists) {
        // Map the document data to EquityModel
        EquityModel model = EquityModel.fromJson(snapshot.data()!);

        // Populate the form fields using the controller

        controller.totalPropertiesValueController.text =
            model.propertyValue?.toString() ?? '';
        controller.totalOtherAssetsValueController.text =
            model.assetValue?.toString() ?? '';
        controller.totalMortagagesValueController.text =
            model.mortgageValue?.toString() ?? '';
        controller.yesorno.value =
        model.currentlyEmployed == true ? 'Yes' : 'No';
        controller.creditScoreController.text =
            model.creditScore?.toString() ?? '';
        controller.annualHouseholdIncomeController.text =
            model.reportedAnnualHousehold?.toString() ?? '';
        controller.homeValueController.text =
            model.approximateHomeValue?.toString() ?? '';
        controller.isEstimateEnabled.value = model.isRequired ?? false;
      } else {
        print('No document found with the given form ID: $formid');
      }
    } catch (e) {
      print('Error fetching equity data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height * 0.06),
        child: InnerAppBar(
          onTap: () {
            controller.clearFormFields();
            final timestamp = DateTime.now();

           GoRouter.of(context).pop(timestamp);
           // context.go('/home_screen?index=2');
          },
        ),
      ),
      backgroundColor: theme.primaryColor,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: width * 0.06),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),
              const HeadingText(text: 'Equity Details'),
              SizedBox(height: height * 0.02),
              CustomeTextFeild(
                label: "Total Value of all Properties Owned",
                hintText: "Enter total value of all properties owned",
                controller: controller.totalPropertiesValueController,
                keyboardType: TextInputType.number,
                validator: (value) => Validator.isValid(value: value,title: "Total Value of all Properties Owned"),
              ),
              SizedBox(height: height * 0.025),
              CustomeTextFeild(
                label: "Total Value of Other Assets",
                hintText: "Enter the total value of other assets",
                controller: controller.totalOtherAssetsValueController,
                keyboardType: TextInputType.number,
                validator: (value) => Validator.isValid(value: value, title: 'Total Value of Other Assets'),
              ),
              SizedBox(height: height * 0.025),
              CustomeTextFeild(
                label: "Total Value of all Mortagages",
                hintText: "Enter the total value of all mortagages",
                controller: controller.totalMortagagesValueController,
                keyboardType: TextInputType.number,
                validator: (value) => Validator.isValid(value: value, title: 'Total Value of all Mortagages'),
              ),
              SizedBox(height: height * 0.025),
              CustomDropDown(
                label: "Are you Currently Employed",
                options: AppList.yesNo,
                selected: controller.yesorno,
              ),
              SizedBox(height: height * 0.025),
              CustomeTextFeild(
                label: "Credit Score",
                hintText: "Enter credit score",
                keyboardType: TextInputType.number,
                controller: controller.creditScoreController,
                validator: (value) => Validator.isValid(value: value, title: 'Credit Score'),

              ),
              SizedBox(height: height * 0.025),
              CustomeTextFeild(
                label: "Reported Annual Household Income",
                hintText: "Enter Reported Annual Household Income",
                keyboardType: TextInputType.number,
                controller: controller.annualHouseholdIncomeController,
                validator: (value) => Validator.isValid(value: value, title: 'Reported Annual Household Income'),

              ),
              SizedBox(height: height * 0.025),
              // CustomeTextFeild(
              //   label: "Approximate Value Of Your Home",
              //   hintText: "Enter Reported Approximate Home Value",
              //   keyboardType: TextInputType.phone,
              //   controller: controller.homeValueController,
              //   validator: (value) => Validator.isValid(value: value, title: 'Approximate Value Of Your Home'),
              //
              //
              // ),
              // SizedBox(height: height * 0.025),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.start,
              //   crossAxisAlignment: CrossAxisAlignment.start,
              //   children: [
              //     Obx(() => CW.commonCheckBox(
              //           onChanged: (value) {
              //             controller.isEstimateEnabled.value = value ?? false;
              //           },
              //           changeValue: controller.isEstimateEnabled.value,
              //         )),
              //     SizedBox(width: width * 0.01),
              //     SizedBox(
              //       width: width * 0.75,
              //       child: Text(
              //         'We can estimate the value of your assets for you ',
              //         style: theme.textTheme.bodyLarge?.copyWith(
              //           fontSize: width * 0.041,
              //           fontWeight: FontWeight.w500,
              //         ),
              //         maxLines: 3,
              //       ),
              //     ),
              //   ],
              // ),
              // SizedBox(height: height * 0.02),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.start,
              //   crossAxisAlignment: CrossAxisAlignment.start,
              //   children: [
              //     Obx(() => CW.commonCheckBox(
              //           onChanged: (value) {
              //             controller.isConsentGiven.value = value ?? false;
              //           },
              //           changeValue: controller.isConsentGiven.value,
              //         )),
              //     SizedBox(width: width * 0.01),
              //     SizedBox(
              //       width: width * 0.75,
              //       child: Text(
              //         'I consent to Wellbeing Financial generating an estimated value of my home ',
              //         style: theme.textTheme.bodyLarge?.copyWith(
              //           fontSize: width * 0.041,
              //           fontWeight: FontWeight.w500,
              //         ),
              //         maxLines: 3,
              //       ),
              //     ),
              //   ],
              // ),
              SizedBox(height: height * 0.025),
              Obx(() => controller.isLoading.value
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  : CW.commonElevatedButton(
                      height: height * 0.06,
                      width: width,
                      child: Text(
                        "Submit Details",
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontSize: width * 0.041,
                          fontWeight: FontWeight.w600,
                          color: theme.primaryColor,
                        ),
                      ),
                      onPressed: () {
                        controller.onSubmitted(context,widget.formid);
                        // context.pushNamed(RouteConstants.equityDetailsScreen);
                      },
                    )),
              SizedBox(height: height * 0.05),
            ],
          ),
        ),
      ),
    );
  }
}
