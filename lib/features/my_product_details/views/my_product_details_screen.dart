import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:financial_wellbeing/core/components/appbar/inner_app_bar.dart';
import 'package:financial_wellbeing/core/routes/route_constant.dart';
import 'package:financial_wellbeing/features/settings/setting_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/common/common_widget.dart';
import '../../../core/components/buttons/sideOutlineButton.dart';
import '../../../core/components/divider/common_divider.dart';
import '../../../core/components/text/heading_text.dart';
import '../../../core/constant/app_colors.dart';
import '../../../theme/theme_helper.dart';
import '../../mortgage_details/views/widgets/details_row.dart';
import '../../product/controllers/product_controller.dart';

class MyProductDetailsScreen extends StatefulWidget {
  final String? productId;

  const MyProductDetailsScreen({super.key, this.productId});

  @override
  _MyProductDetailsScreenState createState() => _MyProductDetailsScreenState();
}

class _MyProductDetailsScreenState extends State<MyProductDetailsScreen> {
  late Future<Product> productFuture;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.productId != null) {
      productFuture = fetchProductDetails(widget.productId!);
    }
  }

  // Fetch product details method
  Future<Product> fetchProductDetails(String id) async {
    try {
      final productDoc = await FirebaseFirestore.instance
          .collection('Assessments')
          .doc(id)
          .get();

      if (productDoc.exists) {
        final productData = productDoc.data();
        return Product(
          id: id,
          name: productData?['name'] ?? 'Unknown',
          approximateFees: _convertToDouble(productData?['ApproximateFees']),
          formType: productData?['FormType'],
          institution: productData?['Institution'],
          annualFees: _convertToDouble(productData?['annualFees']),
          appoximateHomeValue:
              _convertToDouble(productData?['appoximateHomeValue']),
          assetValue: productData?['assetValue'],
          createdAt: (productData?['createdAt'] as Timestamp?)?.toDate(),
          creditLimit: productData?['creditLimit'],
          creditScore: productData?['creditScore'],
          currentlyEmployed: productData?['currentlyEmployed'],
          insurancePremium: _convertToDouble(productData?['insurancePremium']),
          interestRate: _convertToDouble(productData?['interestRate']),
          isFixed: productData?['isFixed'],
          isOpen: productData?['isOpen'],
          isRequired: productData?['isRequired'],
          otherRecord: productData?['otherRecord'],
          pointEarnedSpent: productData?['pointEarnedSpent'],
          prestige: productData?['prestige'],
          programName: productData?['programName'],
          propertyValue: productData?['propertyValue'],
          remaingAmortizationPeriod: productData?['remaingAmortizationPeriod'],
          remainingBalance: _convertToDouble(productData?['remainingBalance']),
          remainingTerm: productData?['remainingTerm'],
          reportedAnnualHouseHold: productData?['reportedAnnualHouseHold'],
          travelPoint: productData?['travelPoint'],
          renewalDate: (productData?['createdAt'] != null)
              ? DateFormat('dd MMM yyyy')
                  .format((productData?['createdAt'] as Timestamp).toDate())
              : 'N/A',
          renewalStatus: productData?['isOpen'] == true ? 'Open' : 'Closed',
        );
      } else {
        throw 'Product not found';
      }
    } catch (e) {
      throw 'Error fetching product: $e';
    }
  }

  // Helper function to handle both int and double values
  double? _convertToDouble(dynamic value) {
    if (value is int) {
      return value.toDouble();
    } else if (value is double) {
      return value;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: theme.primaryColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height * 0.06),
        child: InnerAppBar(
          onTap: () {
            final timestamp = DateTime.now();
            GoRouter.of(context).pop(timestamp);
            // context.pop();
            // context.go('/home_screen?index=1');
          },
        ),
      ),
      body: widget.productId == null
          ? const Center(child: Text('Product ID not provided.'))
          : FutureBuilder<Product>(
              future: productFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (snapshot.hasData) {
                  final product = snapshot.data!;

                  // Map to store only non-null fields
                  final Map<String, String?> productDetails = {
                    'Form Type': product.formType,
                    'Name': product.name,
                    'Institution': product.institution,
                    'Approximate Fees': product.approximateFees?.toString(),
                    'Annual Fees': product.annualFees?.toString(),
                    'Approximate Home Value':
                        product.appoximateHomeValue?.toString(),
                    'Credit Limit': product.creditLimit?.toString(),
                    'Credit Score': product.creditScore?.toString(),
                    'Currently Employed':
                        product.currentlyEmployed == true ? 'Yes' : 'No',
                    'Insurance Premium': product.insurancePremium?.toString(),
                    'Interest Rate': product.interestRate?.toString(),
                    'Remaining Balance': product.remainingBalance?.toString(),
                    'Remaining Term': product.remainingTerm,
                    // 'Remaining Amortization Period':
                    // product.remaingAmortizationPeriod,
                    'Renewal Date': product.renewalDate,
                    'Renewal Status': product.renewalStatus,
                  };

                  // Filter out null or empty fields
                  final filteredDetails = productDetails.entries
                      .where((entry) =>
                          entry.value != null && entry.value!.isNotEmpty)
                      .toList();

                  return SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: height * 0.015),
                        HeadingText(text: '${product.formType} Details'),
                        SizedBox(height: height * 0.025),
                        Container(
                          padding: EdgeInsets.all(width * 0.05),
                          decoration: BoxDecoration(
                            color: AppColor.secondary,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColor.borderColor),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// **Mortgage Name**
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Name:',
                                    style: theme.textTheme.bodyLarge?.copyWith(
                                      fontSize: width * 0.045,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    '${product.name}',
                                    style: theme.textTheme.bodyLarge?.copyWith(
                                      fontSize: width * 0.045,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(
                                  height: height * 0.012), // Adjusted spacing

                              /// **Estimated Savings Opportunity**
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Estimated Savings \nOpportunity:',
                                    style: theme.textTheme.bodyLarge?.copyWith(
                                      fontSize: width * 0.045,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    '1000',
                                    style: theme.textTheme.bodyLarge?.copyWith(
                                      fontSize: width * 0.045,
                                      fontWeight:
                                          FontWeight.w700, // Bold for emphasis
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(
                                  height: height * 0.012), // Adjusted spacing

                              /// **Date Filled**
                              Row(mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Date Filled: ',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: Colors.white70,
                                      fontSize: width * 0.035,
                                    ),
                                  ),
                                  Text(
                                    '${product.renewalDate}',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: Colors.white70,
                                      fontSize: width * 0.035,
                                    ),
                                  )
                                ],
                              ),

                              /// **Divider for Separation**
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: height * 0.015),
                                child: Divider(
                                    color: Colors.white30, thickness: 1),
                              ),

                              /// **Mortgage Details Section**
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: filteredDetails.map((entry) {
                                  return Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical:
                                            height * 0.008), // Adjusted spacing
                                    child: DetailsRow(
                                      label: entry.key,
                                      value: entry.value!,
                                      fontWeight: FontWeight
                                          .w400, // Slightly thicker font for readability
                                      color: Colors.white,
                                    ),
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: height * 0.03),
                        SideOutlineButton(
                          title: 'Edit Details',
                          buttonHeight: height * 0.035,
                          buttonWidth: width * 0.33,
                          buttonTextStyle: theme.textTheme.bodyLarge?.copyWith(
                            fontSize: width * 0.041,
                            color: AppColor.white,
                            fontWeight: FontWeight.w600,
                          ),

                          onPressed: () {
                            if (product.formType == "Equity Form") {
                              context.pushNamed(
                                  RouteConstants.equityDetailsScreen,
                                  extra: product.id);
                            } else
                              context.pushNamed(
                                RouteConstants.mortgageFormScreen,
                                extra: [product.formType, product.id],
                              );
                          },

                          //           if(controller.currentAssessment.value=='Equity Assessment'){
                          // context.pushNamed(RouteConstants.equityDetailsScreen,);
                          // }else{
                          // context.pushNamed(
                          // RouteConstants.mortgageFormScreen,extra:[controller.currentAssessment.value,""]);
                          // }
                        ),
                        SizedBox(height: height * 0.022),
                        CW.commonElevatedButton(
                          height: height * 0.06,
                          width: width * 0.9,
                          onPressed: () {
                            context.pushNamed(
                                RouteConstants.mortgageAssessmentScreen);
                            // context.pushNamed(RouteConstants.productDetailsScreen, extra: index);
                            // context.go('/home_screen?index=1');
                            //       context.pushNamed(RouteConstants.bottomNavigation,);
                            //
                            //     if(product.formType =="Equity Form"){
                            //     context.pushNamed(RouteConstants.equityDetailsScreen,extra:  product.id);
                            //   }else
                            //     context.pushNamed(RouteConstants.mortgageFormScreen , extra: [product.formType, product.id],);
                          },

                          //           if(controller.currentAssessment.value=='Equity Assessment'){
                          // context.pushNamed(RouteConstants.equityDetailsScreen,);
                          // }else{
                          // context.pushNamed(
                          // RouteConstants.mortgageFormScreen,extra:[controller.currentAssessment.value,""]);
                          // }
                          child: Text(
                            'Begin AI Assessment ',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontSize: width * 0.041,
                              color: AppColor.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(height: height * 0.1),
                      ],
                    ),
                  );
                } else {
                  return const Center(
                      child: Text('No product details available.'));
                }
              },
            ),
    );
  }
}
