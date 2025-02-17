import 'package:financial_wellbeing/features/settings/setting_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/common/common_widget.dart';
import '../../../../core/components/divider/common_divider.dart';
import '../../../../core/components/dropdown/customDropdown.dart';
import '../../../../core/components/snackbar/app_snackbar.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_images.dart';
import '../../../../core/constant/app_list.dart';
import '../../../../core/routes/route_constant.dart';
import '../../../../theme/theme_helper.dart';
import '../../controllers/product_controller.dart';

class ProductsScreen extends StatelessWidget {
  final ProductController controller = Get.put(ProductController());

  ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    controller.fetchAndSetProducts();
    return Scaffold(
      backgroundColor: theme.primaryColor,
      appBar: AppBar(
        title: Text("My Products"),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.07, vertical: height * 0.00),
        child: Obx(
              () {
            if (controller.products.isEmpty) {
              // Empty state UI
              return Container(
                width: width,
                height: height,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    alignment: Alignment.topCenter,
                    image: AssetImage(AppImage.no_equity),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'No Product',
                      style: theme.textTheme.headlineSmall
                          ?.copyWith(fontSize: width * 0.051),
                    ),
                    SizedBox(height: height * 0.02),
                    Text(
                      'You haven\'t added any financial products yet. Add a product to get personalized insights and recommendations.',
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(fontSize: width * 0.036),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: height * 0.01),
                    CustomDropDown(
                      label: "New Assessments",
                      options: AppList.assessmentList,
                      selected: controller.currentAssessment,
                      labelStyle: theme.textTheme.titleMedium
                          ?.copyWith(fontSize: width * 0.041),
                      hintText: 'Select an Assessment',
                    ),
                    SizedBox(height: height * 0.02),
                    Container(
                      child: CW.commonElevatedButton(
                        onPressed: () {
                          if(controller.currentAssessment!=null &&controller.currentAssessment!=""){
                            context.pushNamed(
                                RouteConstants.mortgageFormScreen,
                                extra: [controller.currentAssessment.value, ""]);
                          }else{
                            AppSnackBar.showSnackbar(context: context, title: "Please select an assessment",);


                          }


                        },
                        height: height * 0.06,
                        width: width * 0.90,
                        child: Text(
                          'Begin Assessment',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.primaryColor,
                            fontWeight: FontWeight.w600,
                            fontSize: width * 0.041,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: height * 0.05),
                  ],
                ),
              );
            } else {
              // List of products
              return ListView.builder(
                itemCount: controller.products.length,
                itemBuilder: (context, index) {
                  final product = controller.products[index];
                  return ProductCard(product: product);
                },
              );
            }
          },
        )
        ,
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    Color statusColor;

    // Set color based on renewal status
    switch (product.renewalStatus) {
      case "Upcoming":
        statusColor = AppColor.warningColor;
        break;
      case "Expired":
        statusColor = AppColor.errorColor;
        break;
      case "Renewed":
        statusColor = AppColor.successColor;
        break;
      default:
        statusColor = Colors.grey;
    }
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return InkWell(
      onTap: () {

        context.pushNamed(
          RouteConstants.myProductDetailsScreen,
          extra: product.id,
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          margin: const EdgeInsets.only(bottom: 16.0),
          padding: EdgeInsets.symmetric(
              horizontal: width * 0.05, vertical: height * 0.02),
          decoration: BoxDecoration(
              color: AppColor.secondary,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColor.borderColor)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                product.name.toString(),
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontSize: width * 0.041,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: height * 0.005),
              CommonDivider(
                color: AppColor.borderColor,
              ),
              SizedBox(height: height * 0.005),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Renewal Date:",
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColor.lightGrey,
                      fontSize: width * 0.036,
                    ),
                  ),
                  SizedBox(width: width * 0.1),
                  Text(
                    product.renewalDate,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontSize: width * 0.036,
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.016),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Renewal Status: ",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(width: width * 0.1),
                  Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: width * 0.025, vertical: 2),
                    decoration: BoxDecoration(
                        color: AppColor.successColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: statusColor)),
                    child: Text(
                      product.renewalStatus,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: statusColor,
                        fontSize: width * 0.028,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
