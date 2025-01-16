import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../core/components/appbar/inner_app_bar.dart';
import '../../../core/constant/app_colors.dart';
import '../../../core/routes/route_constant.dart';
import '../../../theme/theme_helper.dart';
import '../controllers/history_screen_controller.dart';

class HistoryScreen extends StatelessWidget {
  HistoryScreen({super.key});

  final controller = Get.put(HistoryScreenController());

  @override
  Widget build(BuildContext context) {
    controller.fetchHistoryProducts();
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: theme.primaryColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height * 0.08),
        child: InnerAppBar(
          onTap: () {
            context.go('/home_screen?index=3');
          },
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.07,
              vertical: height * 0.00,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'History ',
                  style: theme.textTheme.headlineLarge?.copyWith(
                    fontSize: width * 0.081,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: height * 0.04),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            width: MediaQuery.of(context).size.width,
            color: AppColor.secondary,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              child: Row(
                children: [
                  Text(
                    "Form Name",
                    style: theme.textTheme.headlineLarge?.copyWith(
                      fontSize: width * 0.040,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: width * 0.25,),
                  // const Spacer(),
                  Text(
                    "Date Filled",
                    style: theme.textTheme.headlineLarge?.copyWith(
                      fontSize: width * 0.040,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),


                ],
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.historyProducts.isEmpty) {
                return Center(
                  child: Text(
                    'No history found.',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.white,
                      fontSize: width * 0.045,
                    ),
                  ),
                );
              }

              return ListView.builder(
                itemCount: controller.historyProducts.length,
                itemBuilder: (context, index) {
                  final product = controller.historyProducts[index];

                  return Column(
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width,
                        color: AppColor.primary,
                        child: Padding(
                          padding:  EdgeInsets.symmetric(
                              horizontal: width * 0.06, vertical: height * 0.005),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: 180,
                                child: Text(
                                  product['name'] ?? 'Unknown Form',
                                  style: theme.textTheme.headlineLarge?.copyWith(
                                    fontSize: width * 0.035,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Text(
                                product['createdAt'] ?? 'N/A',
                                style: theme.textTheme.headlineLarge?.copyWith(
                                  fontSize: width * 0.035,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.remove_red_eye),
                                color: AppColor.gold,
                                iconSize: width * 0.06,
                                onPressed: () {
                                  context.pushNamed(
                                    RouteConstants.myProductDetailsScreen,
                                    extra: product['id'],
                                  );
                                  // Navigate to detail page with the product ID
                                  // context.push(
                                  //   '/detail_page',
                                  //   extra: product['id'],
                                  // );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Commondivider(),
                    ],
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}

class Commondivider extends StatelessWidget {
  const Commondivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      color: AppColor.lightGrey,
    );
  }
}
