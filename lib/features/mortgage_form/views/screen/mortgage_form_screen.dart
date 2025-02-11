import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:financial_wellbeing/core/components/text/heading_text.dart';
import 'package:financial_wellbeing/core/routes/route_constant.dart';
import 'package:financial_wellbeing/features/mortgage_form/controllers/mortgage_form_controller.dart';
import 'package:financial_wellbeing/features/mortgage_form/views/widgets/orText.dart';
import 'package:financial_wellbeing/features/sign_up/views/widgets/textfeild.dart';
import 'package:financial_wellbeing/features/upload_document/views/upload_document_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../../../core/common/common_method.dart';
import '../../../../core/common/common_widget.dart';
import '../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../core/components/checkbox/custom_checkbox.dart';
import '../../../../core/components/dropdown/customDropdown.dart';
import '../../../../core/components/image/upload_document.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_list.dart';
import '../../../../core/constant/app_svg.dart';
import '../../../../core/validator/validator.dart';
import '../../../../theme/theme_helper.dart';

import '../../../../core/constant/app_text.dart';
import '../../../../theme/theme_helper.dart';
import '../../../sign_up/views/screen/signup_screen.dart';
import '../../../sign_up/views/widgets/or_text_widget.dart';
import '../../controllers/form_controller.dart';
import '../widgets/formCondition.dart';
import '../widgets/nextButton.dart';
import '../widgets/orText.dart';
import '../widgets/uploadDocument.dart';

class MortgageFormScreen extends StatefulWidget {
  MortgageFormScreen({super.key, required this.CurrentForm, this.formid});
  // final Map<String, String?>? formDetails;
  final String CurrentForm;
  final String? formid;

  @override
  State<MortgageFormScreen> createState() => _MortgageFormScreenState();
}

class _MortgageFormScreenState extends State<MortgageFormScreen> {
  final controller = Get.put(MortgageFormController());

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  @override
  void initState() {
    super.initState(); // Always call super.initState() first

    // Check if formid is not null and not empty
    if (widget.formid != null && widget.formid != "") {
      print("Form ID provided: ${widget.formid}");
      controller.getFormDataById(widget.formid!);
    } else {
      print("No Form ID provided.");
    }
  }

  @override
  Widget build(BuildContext context) {
    final mortgageController =
        Get.put(MortgageController(formid: widget.formid));

    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    // Determine the heading based on the current form type
    String headingText;
    switch (widget.CurrentForm) {
      case 'Credit Card Assessment':
        headingText = 'Your Credit \nCard Details';
        break;
      case 'Loan Assessment':
        headingText = 'Your Bank \nLoan Details';
        break;
      case 'Auto Loan Assessment':
        headingText = 'Auto Loan \nAssessment';
        break;
      default:
        headingText = 'Your Mortgage \nDetails';
    }

    // controller.initializeForm(CurrentForm, );
    return GestureDetector(
        onTap: () {
          // Unfocus any active text fields and hide the popup
          FocusScope.of(context).unfocus();
          controller.hidePopup(); // Close the popup when tapping outside
        },
        child: Scaffold(
          backgroundColor: theme.primaryColor,
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(height * 0.08),
            child: InnerAppBar(
              onTap: () {
                final timestamp = DateTime.now();

                controller.clearFormFields();

                // context.goNamed('/home_screen?index=0');
                GoRouter.of(context).pop(timestamp);
              },
            ),
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: width * 0.06),
            child: Stack(
              children: [
                GestureDetector(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // if(CurrentForm ="Cre")
                          HeadingText(text: headingText),
                          Padding(
                            padding: EdgeInsets.only(top: height * 0.015),
                            child: CW.commonElevatedButton(
                                height: height * 0.040,
                                width: width * 0.20,
                                onPressed: () {
                                  context.pushNamed(
                                      RouteConstants.plaidConnectScreen);
                                 // CM.launchURL(context);
                                },
                                child: Text(
                                  "Plaid",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        color: AppColor.black,
                                        fontSize: width * 0.035,
                                        fontWeight: FontWeight.w600,
                                      ),
                                )),
                          )
                        ],
                      ),
                      SizedBox(height: height * 0.015),
                      UploadDocument(
                        docText: 'Upload Documents',
                        onTap: () => controller.pickDocument(
                          'Upload Documents',
                        ),
                        onClear: () => controller.clearFile('Upload Documents'),
                        filePath: controller.uploadDoc,
                      ),
                      SizedBox(height: height * 0.005),
                      Center(
                        child: Text(
                          "Please upload your documents",
                          style: theme.textTheme.bodyLarge!.copyWith(
                            color: AppColor.lightGrey,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      OrText(
                        text: 'Manually fill in the details',
                      ),
                      SizedBox(height: height * 0.005),
                      Form(
                        key: controller.formKey,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ...mortgageController.getFieldsForForm(
                                widget.CurrentForm, context, widget.formid),
                            SizedBox(height: height * 0.01),
                          ],
                        ),
                      ),
                      SizedBox(height: height * 0.005),
                      // FormCondition(),
                      Text(
                        "How would you like to provide the home value?",
                        style: theme.textTheme.bodyLarge,
                      ),
                      SizedBox(height: height * 0.01),

                      Obx(() => Column(
                            children: [
                              CW.commonRadioButton(
                                value: controller.isManualGiven.value,
                                title: "Manually enter home value",
                                isSelected: controller
                                    .wantsToEnterManually.value,
                                onChanged: (value) {
                                  controller
                                      .wantsToEnterManually.value = value!;


                                  print("Manually home  ${controller.isManualGiven.value},"
                                      " ${controller.wantsToEnterManually.value}");

                                },
                              ),
                              CW.commonRadioButton(
                                value: controller.isConsentGiven.value,
                                title: "Give Consent for Automated Calculation",
                                isSelected: controller
                                    .wantsToEnterManually.value,
                                onChanged: (value) {
                                  controller
                                      .wantsToEnterManually.value = value!;

                                  print("Consent home  ${controller.isConsentGiven.value},"
                                      " ${controller.wantsToEnterManually.value}");
                                },
                              ),

                            ],
                          )),

                      SizedBox(height: height * 0.02),

                      /// **Step 2: Show Input Field if Selected**
                      Obx(() => controller.wantsToEnterManually.value
                          ? CustomeTextFeild(
                              controller: controller.homeValueController,
                              label: "Approximate Value Of Your Home",
                              hintText: "Enter Approximate Home Value",
                              keyboardType: TextInputType.numberWithOptions(
                                  decimal: true),
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                    RegExp(r'^\d+\.?\d{0,2}$')),
                              ],
                              validator: (value) => Validator.isValid(
                                  value: value, title: 'enter home value'),
                            )
                         // : FormCondition()
                        :SizedBox()
                      ),

                      SizedBox(height: height * 0.02),

                      NextButton(
                        CurrentForm: widget.CurrentForm,
                        formid: widget.formid ?? "",
                      ),
                    ],
                  ),
                ),
                // Dotted Loader
                Obx(() {
                  return controller.isLoading.value
                      ? Positioned(
                          top: height * 0.4,
                          left: width * 0.4,
                          child: LoadingAnimationWidget.twistingDots(
                            leftDotColor: const Color(0xFF1A1A3F),
                            rightDotColor: const Color(0xFFEA3799),
                            size: 30,
                          ), // Dotted loader
                        )
                      : const SizedBox.shrink();
                }),

                // Popup Overlay
                Obx(() {
                  return controller.isPopupVisible.value
                      ? Positioned(
                          bottom: height * 0.095,
                          left: width * 0.050,
                          right: width * 0.050,
                          child: GestureDetector(
                            onTap: () {
                              controller
                                  .hidePopup(); // Close popup when clicking outside
                            }, // Prevent closing when tapping on the popup
                            child: Material(
                              elevation: 4,
                              borderRadius: BorderRadius.circular(10),
                              color: AppColor.borderColor,
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Text(
                                  "By selecting this option, our system will use available market data to estimate the value of your assets. You can always review and adjust the estimates later based on your own information.",
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontSize: width * 0.035,
                                    color: AppColor.white,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                        )
                      : const SizedBox.shrink();
                }),
              ],
            ),
          ),
        ));
  }
}
