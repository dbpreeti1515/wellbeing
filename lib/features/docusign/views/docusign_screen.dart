import 'package:financial_wellbeing/core/components/appbar/inner_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:signature/signature.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../core/components/dialog/bottomsheets.dart';
import '../../../core/routes/route_constant.dart';
import '../../../core/common/common_widget.dart';
import '../../../core/constant/app_colors.dart';
import '../../../theme/theme_helper.dart';

class DocusignScreen extends StatefulWidget {
  const DocusignScreen({super.key});

  @override
  State<DocusignScreen> createState() => _DocusignScreenState();
}

class _DocusignScreenState extends State<DocusignScreen> {
  late SignatureController _signatureController;

  @override
  void initState() {
    super.initState();
    _signatureController = SignatureController(
      penStrokeWidth: 3,
      penColor: Colors.black,
      exportBackgroundColor: Colors.white,
    );
  }

  @override
  void dispose() {
    _signatureController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: theme.primaryColor, // Dark background color
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height * 0.06),
        child: InnerAppBar(
          title: "docusign",
          onTap: () {
            context.pop();
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Mortgage Broker Agreement",
              style: TextStyle(
                fontSize: width * 0.07,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: height * 0.02),
            Text(
              "By signing this agreement, you authorize Wellbeing Financial and its affiliated mortgage brokers to access, review, and process your financial information for the purpose of identifying and securing the most suitable mortgage products for your needs. This includes evaluating your credit profile, current mortgage, and financial goals to provide tailored recommendations. All data will be handled securely and confidentially in accordance with our privacy policy.\nThis agreement does not obligate you to accept any mortgage offers presented but confirms your consent to proceed with assessments and communications related to your mortgage options. You may withdraw your authorization at any time by providing written notice. By signing below, you agree to the terms outlined above and acknowledge that you have read and understood this agreement.",
               style: theme.textTheme.bodySmall?.copyWith(color: AppColor.lightGrey, fontSize: width * 0.031),
            ),
            SizedBox(height: height * 0.05),
            Text(
              "Signature:",
              style: TextStyle(
                fontSize: width * 0.05,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: height * 0.02),
            Container(
              height: height * 0.3,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Signature(
                controller: _signatureController,
                backgroundColor: Colors.white,
              ),
            ),
            SizedBox(height: height * 0.02),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CW.commonElevatedButton(
                    height: height * 0.06,
                    width: width * 0.3,
                    child: Text(
                        "Clear",
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontSize: width * 0.041,
                          fontWeight: FontWeight.w600,
                          color: theme.primaryColor,
                        ),
                    ),
                    onPressed: () {
                        _signatureController.clear();
                        // context.pushNamed(RouteConstants.equityDetailsScreen);
                    },
                ),
                
                CW.commonElevatedButton(
                    height: height * 0.06,
                    width: width * 0.3,
                    child: Text(
                        "Submit",
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontSize: width * 0.041,
                          fontWeight: FontWeight.w600,
                          color: theme.primaryColor,
                        ),
                    ),
                    onPressed: () async {
                        if (_signatureController.isNotEmpty) {
                            final signatureImage = await _signatureController.toPngBytes();
                            if (signatureImage != null) {
                                // Save or process the signature here
                                ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("Signature saved successfully!")),
                                );

                                await Future.delayed(const Duration(seconds: 1));
                                BottomSheets.showContactBottomSheet(context);

                                // GoRouter.of(context).pushNamed(RouteConstants.mortgageAssessmentScreen);
                            }
                        } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Please provide a signature!")),
                            );
                        }
                    }
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
