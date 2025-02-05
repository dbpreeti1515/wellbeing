import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:financial_wellbeing/core/components/text/heading_text.dart';
import 'package:financial_wellbeing/core/components/text/subheading_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../core/components/dropdown/customDropdown.dart';
import '../../../core/constant/app_colors.dart';
import '../../../core/constant/app_list.dart';
import '../../../core/constant/app_svg.dart';
import '../../../core/validator/validator.dart';
import '../../../theme/theme_helper.dart';
import '../../sign_up/views/widgets/textfeild.dart';
import '../views/screen/mortgage_form_screen.dart';
import '../views/widgets/customMonthYearDropDown.dart';
import '../views/widgets/formCondition.dart';
import 'mortgage_form_controller.dart';

class MortgageController extends GetxController {
  String? formid;
  // bool wantsToEnterManually = false;
  var wantsToEnterManually = false.obs;

  MortgageController({this.formid});
  // String FormID = "";
  // Function to update consent selection
  void updateConsent(bool value) {
    wantsToEnterManually.value = value;
  }
  final controller = MortgageFormController.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  var isDataFetched = false.obs;  // Track if data has been fetched
  @override
  void onInit() {
    super.onInit();

    // Check if formid is not null before calling the method
    // print(["121212121",formid]);
    if (formid != null) {
      // getFormDataById(formid!); // Use the non-null formid by using the '!' operator
      // print("Fetching data for formid: $formid");
    } else {
      print("No formid provided");
    }
  }
  @override
  // void dispose() {
  //   // TODO: implement dispose
  //   formid = null;
  //   super.dispose();
  // }
  List<Widget> getFieldsForForm(String formType, BuildContext context,formid) {
    print(formType);
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    if (formType == 'Loan Assessment' || formType == 'Auto Loan Assessment') {
      return [
        CustomeTextFeild(

          controller: controller.mortgageNameController,
          label: "Name of Assessment ",
          hintText: "Enter assessment name(eg My Loan)",
          keyboardType: TextInputType.name,
          validator: (value) => Validator.isNameValid(value: value),
        ),
        SizedBox(height: height * 0.025),
        CustomeTextFeild(
          controller: controller.institutionController,
          label: "Loan Institution",
          hintText: "Enter institution name",
          keyboardType: TextInputType.name,
          validator: (value) => Validator.isNameValid(value: value),
        ),
        SizedBox(height: height * 0.025),
        CustomeTextFeild(
          controller: controller.remainingBalanceController,
          label: "Remaining Loan Balance",
          hintText: "Enter remaining balance ",

          keyboardType: TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$')),
          ],
          validator: (value) =>
              Validator.isValid(value: value, title: 'enter loan balance'),
        ),
        SizedBox(height: height * 0.025),
        CustomDropDown(
          label: "Open or closed",
          options: AppList.openClosedList,
          selected: controller.isOpenOrClosed,
        ),
        SizedBox(height: height * 0.025),
        Text(
          "Remaining Term",
          style: theme.textTheme.bodyMedium?.copyWith(
            fontSize: width * 0.041,
          ),
        ),
        CustomDropDownMonth(
          label1: "Select Year and Month",
          selected1: TextEditingController(),
          selected2: TextEditingController(),
          options1: List.generate(30, (index) => (index + 1).toString()), // Years 1-30
          options2: List.generate(12, (index) => (index + 1).toString()), // Months 1-12
        ),

        SizedBox(height: height * 0.025),
        CustomDropDown(
          label: "Fixed or Variable",
          options: AppList.fixedVariable,
          selected: controller.isFixedVariable,
        ),
        SizedBox(height: height * 0.025),
        CustomeTextFeild(
          controller: controller.interestRateController,
          label: "Current Interest Rate",
          hintText: "Enter the interest rate",
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$')),
          ],
          validator: (value) =>
              Validator.isValid(value: value, title: 'enter interest rate'),
        ),
        // SizedBox(height: height * 0.025),
        //
        //
        //
        // CustomDropDownMonth(
        //   label1: "Select Year and Month",
        //   selected1: TextEditingController(),
        //   selected2: TextEditingController(),
        //   options1: List.generate(30, (index) => (index + 1).toString()), // Years 1-30
        //   options2: List.generate(12, (index) => (index + 1).toString()), // Months 1-12
        // ),

        SizedBox(height: height * 0.025),
        CustomeTextFeild(
          controller: controller.breakFeesController,
          label: "Approximate Fees to Break Mortgage",
          hintText: "Enter an amount",
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$')),
          ],
          validator: (value) =>
              Validator.isValid(value: value, title: 'enter fees to break mortgage'),
        ),
        SizedBox(height: height * 0.025),
        CustomeTextFeild(
          controller: controller.creditScoreController,
          label: "Credit Score",
          hintText: "Enter credit score",
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$')),
          ],
          validator: (value) =>
              Validator.isValid(value: value, title: 'enter credit score'),
        ),
        SizedBox(height: height * 0.025),
        CustomeTextFeild(
          controller: controller.annualIncomeController,
          label: "Reported Annual Household Income",
          hintText: "Enter Reported Annual Household Income",
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$')),
          ],
          validator: (value) =>
              Validator.isValid(value: value, title: 'enter household income'),
        ),
      ];
    }

    switch (formType) {
      case 'Mortgage Assessment':
        return [
          CustomeTextFeild(
            controller: controller.mortgageNameController,
            label: "Name of Mortgage",
            hintText: "Enter mortgage name (eg. My Home)",
            keyboardType: TextInputType.name,
            validator: (value) => Validator.isNameValid(value: value),
          ),
          SizedBox(height: height * 0.025),
          CustomeTextFeild(
            controller: controller.institutionController,
            label: "Mortgage Institution",
            hintText: "Enter institution name",
            keyboardType: TextInputType.name,
            validator: (value) => Validator.isNameValid(value: value),
          ),
          SizedBox(height: height * 0.025),
          CustomeTextFeild(
            controller: controller.remainingBalanceController,
            label: "Remaining Mortgage Balance",
            hintText: "Enter remaining balance",
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$')),
            ],
            validator: (value) =>
                Validator.isValid(value: value, title: 'enter mortgage balance'),
          ),
          SizedBox(height: height * 0.025),
          CustomDropDown(
            label: "Open or closed",
            options: AppList.openClosedList,
            selected: controller.isOpenOrClosed,
          ),
          SizedBox(height: height * 0.025),
          Text(
            "Remaining Mortgage Term",
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: width * 0.041,
            ),
          ),
          CustomDropDownMonth(
            label1: "Select Year and Month",
            selected1: TextEditingController(),
            selected2: TextEditingController(),
            options1: List.generate(30, (index) => (index + 1).toString()), // Years 1-30
            options2: List.generate(12, (index) => (index + 1).toString()), // Months 1-12
          ),

          SizedBox(height: height * 0.025),
          CustomDropDown(
            label: "Fixed or Variable",
            options: AppList.fixedVariable,
            selected: controller.isFixedVariable,
          ),
          SizedBox(height: height * 0.025),
          CustomDropDown(
            label: "CMHC Insurance Required:",
            options: AppList.yesNo,
            selected: controller.isInsuranceRequired,
          ),
          SizedBox(height: height * 0.025),
          CustomeTextFeild(
            controller: controller.insurancePremiumController,
            label: "CMHC Insurance Premium:",
            hintText: "Enter CMHC Insurance Premium (in%)",
            validator: (value) =>
                Validator.isValid(value: value, title: 'enter insurance premium'),
            keyboardType: TextInputType.number,
          ),
          SizedBox(height: height * 0.025),
          CustomeTextFeild(
            controller: controller.interestRateController,
            label: "Interest Rate",
            hintText: "Enter the interest rate",
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            validator: (value) =>
                Validator.isValid(value: value, title: 'enter interest rate'),
          ),
          // SizedBox(height: height * 0.025),
          // CustomDropDownMonth(
          //   label1: "Select Year and Month",
          //   selected1: TextEditingController(),
          //   selected2: TextEditingController(),
          //   options1: List.generate(30, (index) => (index + 1).toString()), // Years 1-30
          //   options2: List.generate(12, (index) => (index + 1).toString()), // Months 1-12
          // ),

          SizedBox(height: height * 0.025),
          CustomeTextFeild(
            controller: controller.breakFeesController,
            label: "Approximate Fees to Break Mortgage",
            hintText: "Enter an amount",
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$')),
            ],
            validator: (value) =>
                Validator.isValid(value: value, title: 'enter fees for break mortgage'),
          ),
          SizedBox(height: height * 0.025),
          CustomDropDown(
            label: "Are you currently employed?",
            options: AppList.yesNo,
            selected: controller.isCurrentlyEmployed,
          ),
          SizedBox(height: height * 0.025),
          CustomeTextFeild(
            controller: controller.creditScoreController,
            label: "Credit Score",
            hintText: "Enter credit score",
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$')),
            ],
            validator: (value) =>
                Validator.isValid(value: value, title: 'enter credit score'),
          ),
          SizedBox(height: height * 0.025),
          CustomeTextFeild(
            controller: controller.annualIncomeController,
            label: "Reported Annual Household Income",
            hintText: "Enter Reported Annual Household Income",
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$'),

              ),

            ],
            validator: (value) =>
                Validator.isValid(value: value, title: 'enter household income'),
          ),
          SizedBox(height: height * 0.025),
          // CustomeTextFeild(
          //   controller: controller.homeValueController,
          //   label: "Approximate Value Of Your Home",
          //   hintText: "Enter Reported Approximate Home Value",
          //   keyboardType: TextInputType.numberWithOptions(decimal: true),
          //   inputFormatters: [
          //     FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$')),
          //   ],
          //   validator: (value) =>
          //       Validator.isValid(value: value, title: 'enter home value'),
          // ),


        ];

      case 'Credit Card Assessment':
        return [
          CustomeTextFeild(
            controller: controller.mortgageNameController,
            label: "Name your assessment",
            hintText: "Enter assessment name(eg.MyCreditCard)",
            keyboardType: TextInputType.name,
            validator: (value) => Validator.isNameValid(value: value),
          ),
          SizedBox(height: height * 0.025),
          CustomeTextFeild(
            controller: controller.institutionController,
            label: "Institution Name",
            hintText: "Enter institution name",
            keyboardType: TextInputType.name,
            validator: (value) => Validator.isNameValid(value: value),
          ),
          SizedBox(height: height * 0.025),
          CustomeTextFeild(
            controller: controller.programNameController,
            label: "Program Name",
            hintText: "i.e, Aventura, Avion , etc. ",
            keyboardType: TextInputType.name,
            validator: (value) => Validator.isNameValid(value: value),
          ),
          SizedBox(height: height * 0.025),
          CustomeTextFeild(
            controller: controller.creditLimitController,
            label: "Credit Limit",
            hintText: "Enter card limit ",
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$')),

            ],
            validator: (value) =>
                Validator.isValid(value: value, title: 'enter card limit'),
          ),
          SizedBox(height: height * 0.025),
          CustomeTextFeild(
            controller: controller.remainingBalanceController,
            label: "Remaining  Balance",
            hintText: "Enter Remaining  Balance ",
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$')),
            ],
            validator: (value) =>
                Validator.isValid(value: value, title: 'enter balance'),
          ),
          SizedBox(height: height * 0.025),
          Text(
            "Remaining Term",
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: width * 0.041,
            ),
          ),
          CustomDropDownMonth(
            label1: "Select Year and Month",
            selected1: TextEditingController(),
            selected2: TextEditingController(),
            options1: List.generate(20, (index) => (index + 1).toString()), // Years 1-30
            options2: List.generate(12, (index) => (index + 1).toString()), // Months 1-12
          ),

          SizedBox(height: height * 0.025),
          CustomeTextFeild(
            controller: controller.annualFeesController,
            label: "Annual Fee",
            hintText: "Enter annual fee",
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$')),
            ],
            validator: (value) =>
                Validator.isValid(value: value, title: 'enter fees'),
          ),
          SizedBox(height: height * 0.025),
          CustomeTextFeild(
            controller: controller.interestRateController,
            label: "Interest Rate",
            hintText: "Enter interest rate",
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$')),
            ],
            validator: (value) =>
                Validator.isValid(value: value, title: 'enter interest rate'),
          ),
          SizedBox(height: height * 0.025),
          Text(
            'Now we just need to know some of your personal preferences.',
            style: theme.textTheme.headlineMedium?.copyWith(
                fontSize: width * 0.061, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: height * 0.025),
          CustomDropDown(

            label: "Travel Points",
            options: AppList.travelPointsList,
            selected: controller.travelPoints,
          ),
          SizedBox(height: height * 0.025),
          Text(
            'Prestige',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: width * 0.036,
            ),
            textAlign: TextAlign.start,
          ),
          SizedBox(height: height * 0.015),
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: List.generate(5, (index) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.01),
                  child: InkWell(
                    onTap: () {
                      controller.updateRating(index + 1);
                    },
                    child: SvgPicture.asset(
                      AppSvg.star,
                      width: width * 0.09,
                      color: index < controller.selectedRating.value
                          ? AppColor.gold
                          : AppColor.lightGrey,
                      height: width * 0.1,
                    ),
                  ),
                );

                //   IconButton(
                //   padding: EdgeInsets.symmetric(horizontal: width * 0.01),
                //   onPressed: () {
                //     ratingController.updateRating(index + 1);
                //   },
                //   icon: Icon(
                //     Icons.star,
                //     color: index < ratingController.selectedRating.value
                //         ? Colors.black
                //         : AppColor.lightGrey,
                //     size: width * 0.11,
                //   ),
                // );
              }),
            ),
          ),
          SizedBox(height: height * 0.03),
          CustomeTextFeild(
            controller: controller.otherRewardController,
            label: "Other Rewards",
            hintText: "e.g, cashback, specific discounts, etc.",
            keyboardType: TextInputType.text,
            validator: (value) =>
                Validator.isValid(value: value, title: 'enter rewards'),
          ),
          SizedBox(height: height * 0.025),
          CustomeTextFeild(
            controller: controller.pointEarnedController,
            label: "Points Earned Per Dollar Spent",
            hintText: "Enter points (eg . 1, 1.5, 2 etc.)",
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$'),
              ),
            ],
            validator: (value) =>
                Validator.isValid(value: value, title: 'enter points'),
          ),
        ];

      default:
        return [const Text("Unknown form type.")];
    }
  }
}
