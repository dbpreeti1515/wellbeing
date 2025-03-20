import "dart:developer";

import "package:financial_wellbeing/core/components/dropdown/customDropdown.dart";
import "package:financial_wellbeing/core/components/snackbar/app_snackbar.dart";
import "package:financial_wellbeing/core/constant/app_text.dart";
import "package:financial_wellbeing/features/home_screen/controllers/home_screen_controller.dart";
import "package:financial_wellbeing/features/navigation%20menu/controller/navigation_menu_controller.dart";
import "package:financial_wellbeing/features/settings/setting_screen.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:get/get.dart";
import "package:get_storage/get_storage.dart";
import "package:go_router/go_router.dart";
import "package:showcaseview/showcaseview.dart";
import "../../../../core/common/common_method.dart";
import "../../../../core/common/common_widget.dart";
import "../../../../core/components/Showpopup/showpopup.dart";
import "../../../../core/components/dialog/dailogs.dart";
import "../../../../core/components/progress_indicator/progess_indicator.dart";
import "../../../../core/constant/app_colors.dart";
import "../../../../core/constant/app_images.dart";
import "../../../../core/constant/app_list.dart";
import "../../../../core/routes/route_constant.dart";
import "../../../../core/utils/size_utils.dart";
import "../../../../theme/theme_helper.dart";
import "../../../equity_details/views/equity_details_screen.dart";
import "../../../navigation menu/view/screen/navigation_menu_screen.dart";
import "../../../navigation menu/view/widget/navigation_menu_widget.dart";
import "../widgets/drawer.dart";

final GlobalKey homeKey1 = GlobalKey();
final GlobalKey homeKey2 = GlobalKey();
final GlobalKey homeKey3 = GlobalKey();

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isShowcaseStarted = false;
  final controller = Get.put(HomeScreenController());
  final scrollController = ScrollController();
  static final assessmentScore = <Map<String, int>>[
    {"data1": 0},
    {"data1": 0},
    {"data1": 0},
    {"data1": 0},
  ].obs;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!isShowcaseStarted) {
        Future.delayed(Duration(milliseconds: 500), () {
          if (!mounted) return; // ✅ Check if widget is still in the widget tree
          ShowCaseWidget.of(context)
              .startShowCase([homeKey1, homeKey2, homeKey3]);
        });
        isShowcaseStarted = true;
      }
    });
    controller.fetchUserRecord();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

    var currentAssessment = ''.obs;

    return Scaffold(
      key: scaffoldKey,
      primary: true,
      backgroundColor: theme.primaryColor,
      drawer: DrawerWidget(),
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.07, vertical: height * 0.00),
        child: GestureDetector(
          onTap: () {
            // controller.hidePopup();
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(height: height * 0.06),
              GestureDetector(
                onTap: () {
                  scaffoldKey.currentState!.openDrawer();
                },
                child: Image.asset(
                  AppImage.burgermenuLogo,
                ),
              ),
              SizedBox(height: height * 0.015),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Dashboard',
                    style: theme.textTheme.headlineLarge?.copyWith(
                      fontSize: width * 0.081,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  GestureDetector(
                      onTap: () {
                        context.pushNamed(RouteConstants.notificationscreen);
                      },
                      child: Image.asset(AppImage.notificationlogo))
                ],
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: height * 0.01),
                      Text(
                        'Profile created!',
                        style: theme.textTheme.headlineLarge?.copyWith(
                          fontSize: width * 0.050,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: height * 0.01),
                      Text(
                        "Now, let's get to the good part—",
                        style: theme.textTheme.headlineLarge?.copyWith(
                          fontSize: width * 0.035,
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        "Select a product below, and our AI will start looking for savings opportunities.",
                        style: theme.textTheme.headlineLarge?.copyWith(
                          fontSize: width * 0.035,
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: height * 0.025),

                      GestureDetector(
                        onTap: () {
                          // controller
                          //     .hidePopup(); // Close popup when clicking outside
                        },
                        child: Stack(
                          children: [
                            // Main Container
                            Container(
                              padding: EdgeInsets.only(
                                top: height * 0.004,
                                bottom: height * 0.005,
                                left: width * 0.035,
                                right: width * 0.035,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColor.borderColor),
                                borderRadius: BorderRadius.circular(12),
                                color: AppColor.secondary,
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Connect With Your Bank",
                                        style: theme.textTheme.headlineLarge
                                            ?.copyWith(
                                          fontSize: width * 0.040,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () {
                                          context.pushNamed(RouteConstants
                                              .plaidConnectScreen);
                                        },
                                        icon: Icon(
                                          Icons.info_outline,
                                          color: AppColor.darkGrey,
                                        ),
                                      ),
                                    ],
                                  ),
                                  // Content
                                  Container(
                                    alignment: Alignment.center,
                                    child: Text(
                                      "Connect your bank to unlock a complete financial experience and get personalized insights.",
                                      style: theme.textTheme.headlineLarge
                                          ?.copyWith(
                                        fontSize: width * 0.036,
                                        color: AppColor.white,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      context.pushNamed(
                                          RouteConstants.plaidConnectScreen);
                                    },
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.end,
                                      children: [
                                        Showcase(
                                          targetPadding: const EdgeInsets.all(10),
                                          toolTipMargin: width * 0.15,

                                          overlayColor: AppColor.black,
                                          overlayOpacity: 0.35,
                                          disableBarrierInteraction: true,
                                          description:
                                          "Connect your accounts securely with Plaid for immediate access to your mortgages, loans, and credit cards. It’s fast, safe, and puts you in control—plus you’ll unlock personalized insights without lifting a finger",
                                          tooltipBackgroundColor:
                                          AppColor.borderColor,
                                          textColor: Colors.white,
                                          targetShapeBorder: const CircleBorder(),
                                          tooltipActionConfig:
                                          const TooltipActionConfig(
                                            alignment: MainAxisAlignment.spaceBetween,
                                            gapBetweenContentAndAction: 10,
                                            position: TooltipActionPosition.outside,
                                          ),
                                          tooltipActions: [
                                            TooltipActionButton(
                                              borderRadius: BorderRadius.circular(5),
                                              padding: EdgeInsets.symmetric(
                                                vertical: height * 0.005,
                                                horizontal: width * 0.05,
                                              ),

                                              type: TooltipDefaultActionType
                                                  .next, // Default action type (next)
                                              backgroundColor: AppColor.gold,
                                              textStyle: theme.textTheme.bodyMedium
                                                  ?.copyWith(
                                                color: AppColor.primary,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                          descriptionAlignment: Alignment.center,
                                          titleTextStyle:
                                          TextStyle(color: Colors.white),
                                          key: homeKey3,

                                          child: Text(
                                            "Connect Now",
                                            style: theme.textTheme.headlineLarge
                                                ?.copyWith(
                                              fontSize: width * 0.036,
                                              color: AppColor.white,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                            width: 19,
                                            child: Image.asset(
                                                AppImage.rightarrow))
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: height * 0.01),
                                ],
                              ),
                            ),

                            // Popup Overlay
                          ],
                        ),
                      ),
                      SizedBox(height: height * 0.02),
                      Obx(() => isFirstTime
                          ? Showcase(
                              toolTipMargin: width * 0.05,
                              // disableDefaultTargetGestures:true ,
                              disableBarrierInteraction: true,

                              titleAlignment: Alignment.center,
                              descriptionAlignment: Alignment.center,

                              titleTextStyle: TextStyle(color: Colors.white),
                              textColor: Colors.white,
                              // disposeOnTap: false,
                              tooltipBackgroundColor: AppColor.borderColor,
                              overlayColor: AppColor.black,
                              overlayOpacity: 0.35,

                              key: homeKey1,

                              // onTargetClick: () {
                              //   setState(() {});
                              //
                              // },
                              description:
                                  'Get personalized insights with AI-driven assessments to enhance your financial well-being.',
                              // onBarrierClick: () {
                              //   debugPrint('Barrier clicked');
                              //   debugPrint(
                              //     'Floating Action widget for first '
                              //         'showcase is now hidden',
                              //   );
                              //   ShowCaseWidget.of(context)
                              //       .hideFloatingActionWidgetForKeys([
                              //     _firstShowcaseWidget,
                              //     _lastShowcaseWidget
                              //   ]);
                              // },
                              descriptionPadding: EdgeInsets.symmetric(
                                  vertical: height * 0.005,
                                  horizontal: width * 0.005),
                              //  textColor: AppColor.white,
                              tooltipActionConfig: TooltipActionConfig(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                alignment: MainAxisAlignment.end,
                                position: TooltipActionPosition.outside,
                                gapBetweenContentAndAction: 10,
                              ),
                              tooltipPosition: TooltipPosition.bottom,
                              tooltipActions: [
                                TooltipActionButton(
                                  borderRadius: BorderRadius.circular(5),
                                  onTap: () {
                                    log("Next button clicked");
                                    progress.value = 900;
                                    print("Progress value: ${progress.value}");

                                    ShowCaseWidget.of(context)?.next();
                                    // Hide the floating action widget after button click
                                    ShowCaseWidget.of(context)
                                        ?.hideFloatingActionWidgetForKeys([]);

                                    // Continue with the next steps after clicking (e.g., show the next part of the UI)
                                    // You can trigger other UI changes or logic here
                                  },
                                  padding: EdgeInsets.symmetric(
                                      vertical: height * 0.005,
                                      horizontal: width * 0.05),
                                  type: TooltipDefaultActionType.next,
                                  backgroundColor: AppColor.gold,
                                  textStyle: theme.textTheme.bodyMedium
                                      ?.copyWith(
                                          color: AppColor.primary,
                                          fontWeight: FontWeight.w600),
                                ),
                              ],
                              child: Text(
                                controller.aiShowcase.value,
                                //   "AI powered Assessments",
                                style: theme.textTheme.headlineLarge?.copyWith(
                                  fontSize: width * 0.040,
                                  color: AppColor.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            )
                          : Text(
                              controller.aiShowcase.value,
                              //   "AI powered Assessments",
                              style: theme.textTheme.headlineLarge?.copyWith(
                                fontSize: width * 0.041,
                                color: AppColor.white,
                                fontWeight: FontWeight.w500,
                              ),
                            )),
                      SizedBox(height: height * 0.01),

                      //---- LIST ---
                      Wrap(
                        children: [
                          ...List.generate(assessmentScore.length, (index) {
                            return index == 0
                                ? Column(
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          if (assessmentScore[index]['data1'] ==
                                              0) {
                                            // Check if the assessment type is "Equity Assessment"
                                            if (AppList.listdata[index]
                                                    ['name'] ==
                                                "Equity Assessment") {
                                              if (controller
                                                  .hasEquityForm.value) {
                                                // If Equity Form exists, navigate to the navbar screen with index 2
                                                context
                                                    .go('/home_screen?index=2');
                                              } else {
                                                // If Equity Form doesn't exist, navigate to the Equity Form details screen
                                                context.pushNamed(RouteConstants
                                                    .equityDetailsScreen);
                                              }
                                            } else {
                                              // If the assessment type is not "Equity Assessment", show a dialog
                                              Dialogs.showAssessmentDialog(
                                                  context,
                                                  AppList.listdata[index]
                                                      ["name"]);
                                              print(AppList.listdata[index]
                                                  ["name"]);
                                            }
                                          } else {
                                            // If the score is not 0, navigate to the mortgage details screen
                                            context.pushNamed(
                                              RouteConstants
                                                  .mortgageDetailsScreen,
                                              extra: AppList.listdata[index]
                                                  ["name"],
                                            );
                                          }
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 22, horizontal: 18),
                                          decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: AppColor.borderColor),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              color: AppColor.secondary),
                                          child: Column(
                                            children: [
                                              Row(
                                                children: [
                                                  Container(
                                                    padding: EdgeInsets.symmetric(
                                                        horizontal:
                                                            width * 0.025,
                                                        vertical: height *
                                                            0.005), // Add padding for spacing
                                                    alignment: Alignment.center,
                                                    decoration: BoxDecoration(
                                                      color: AppColor.gold
                                                          .withOpacity(0.2),
                                                      // AppList.getProgressColor(
                                                      //   assessmentScore[
                                                      //       index]['data1']!,
                                                      // ).withOpacity(0.2),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20),
                                                    ),
                                                    child: Text(
                                                      'No assessment to score',
                                                      // AppList.listdata[index]
                                                      //     ["heading"],
                                                      style: theme.textTheme
                                                          .headlineLarge
                                                          ?.copyWith(
                                                        fontSize: width * 0.026,
                                                        color: AppColor.gold,
                                                        // AppList
                                                        //     .getProgressColor(
                                                        //   controller
                                                        //           .assessmentScore[
                                                        //       index]['data1']!,
                                                        // ),
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                              SizedBox(height: height * 0.01),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        AppList.listdata[index]
                                                            ["name"],
                                                        style: theme.textTheme
                                                            .headlineLarge
                                                            ?.copyWith(
                                                          fontSize:
                                                              width * 0.041,
                                                          color: AppColor.white,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height: height * 0.005,
                                                      ),
                                                      SizedBox(
                                                        width: width * 0.6,
                                                        child: Text(
                                                          AppList.listdata[
                                                              index]["details"],
                                                          style: theme.textTheme
                                                              .headlineLarge
                                                              ?.copyWith(
                                                            fontSize:
                                                                width * 0.031,
                                                            color:
                                                                AppColor.white,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  // if (index != 3)
                                                  isFirstTime
                                                      ? Showcase(
                                                          targetPadding:
                                                              const EdgeInsets
                                                                  .all(10),
                                                          toolTipMargin:
                                                              width * 0.15,
                                                          key: homeKey2,
                                                          overlayColor:
                                                              AppColor.black,
                                                          overlayOpacity: 0.35,
                                                          disableBarrierInteraction:
                                                              true,
                                                          description:
                                                              "Track your progress! This circle shows your assessment score based on your financial data.",
                                                          tooltipBackgroundColor:
                                                              AppColor
                                                                  .borderColor,
                                                          textColor:
                                                              Colors.white,
                                                          targetShapeBorder:
                                                              const CircleBorder(),
                                                          tooltipActionConfig:
                                                              const TooltipActionConfig(
                                                            alignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            gapBetweenContentAndAction:
                                                                10,
                                                            position:
                                                                TooltipActionPosition
                                                                    .outside,
                                                          ),
                                                          tooltipActions: [
                                                            TooltipActionButton(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          5),
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                vertical:
                                                                    height *
                                                                        0.005,
                                                                horizontal:
                                                                    width *
                                                                        0.05,
                                                              ),

                                                              type: TooltipDefaultActionType
                                                                  .next, // Default action type (next)
                                                              backgroundColor:
                                                                  AppColor.gold,
                                                              textStyle: theme
                                                                  .textTheme
                                                                  .bodyMedium
                                                                  ?.copyWith(
                                                                color: AppColor
                                                                    .primary,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                            ),
                                                          ],
                                                          child: Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(5),
                                                              decoration:
                                                                  BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                                color: Theme.of(
                                                                        context)
                                                                    .primaryColor,
                                                              ),
                                                              child:
                                                                  ProgressWizard(
                                                                index: 1,
                                                                homeKey2:
                                                                    homeKey2,
                                                              )
                                                              //     ProgessIndicator(
                                                              //   assessmentScore:
                                                              //       RxInt(0),
                                                              // ),
                                                              ),
                                                        )
                                                      : Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                                  right: width *
                                                                      0.015),
                                                          child:
                                                              ProgessIndicator(
                                                            assessmentScore:
                                                                RxInt(0),
                                                          )),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: height * 0.02),
                                    ],
                                  )
                                : Column(
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          if (assessmentScore[index]['data1'] ==
                                              0) {
                                            // Check if the assessment type is "Equity Assessment"

                                            if (AppList.listdata[index]
                                                    ['name'] ==
                                                "Equity Assessment") {
                                              if (controller
                                                  .hasEquityForm.value) {
                                                // If Equity Form exists, navigate to the navbar screen with index 2
                                                final timestamp = DateTime.now()
                                                    .millisecondsSinceEpoch;
                                                context.go(
                                                    '/home_screen?index=2&timestamp=$timestamp');
                                              } else {
                                                // If Equity Form doesn't exist, navigate to the Equity Form details screen
                                                context.pushNamed(RouteConstants
                                                    .equityDetailsScreen);
                                              }

                                              // If Equity Form exists, navigate to the navbar screen with index 2

                                              // context.pushNamed(  ,);
                                            } else {
                                              // If the assessment type is not "Equity Assessment", show a dialog
                                              Dialogs.showAssessmentDialog(
                                                  context,
                                                  AppList.listdata[index]
                                                      ["name"]);
                                              print(AppList.listdata[index]
                                                  ["name"]);
                                            }
                                          } else {
                                            // If the score is not 0, navigate to the mortgage details screen
                                            context.pushNamed(
                                              RouteConstants
                                                  .mortgageDetailsScreen,
                                              extra: AppList.listdata[index]
                                                  ["name"],
                                            );
                                          }
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 22, horizontal: 18),
                                          decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: AppColor.borderColor),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              color: AppColor.secondary),
                                          child: Column(
                                            children: [
                                              Row(
                                                children: [
                                                  Container(
                                                    padding: EdgeInsets.symmetric(
                                                        horizontal:
                                                            width * 0.025,
                                                        vertical: height *
                                                            0.005), // Add padding for spacing
                                                    alignment: Alignment.center,
                                                    decoration: BoxDecoration(
                                                      color: AppColor.gold
                                                          .withOpacity(0.2),
                                                      // AppList.getProgressColor(
                                                      //   assessmentScore[
                                                      //       index]['data1']!,
                                                      // ).withOpacity(0.2),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20),
                                                    ),
                                                    child: Text(
                                                      'Approve your score',
                                                      // AppList.listdata[index]
                                                      //     ["heading"],
                                                      style: theme.textTheme
                                                          .headlineLarge
                                                          ?.copyWith(
                                                        fontSize: width * 0.026,
                                                        color: AppColor.gold,
                                                        // AppList
                                                        //     .getProgressColor(
                                                        //   controller
                                                        //           .assessmentScore[
                                                        //       index]['data1']!,
                                                        // ),
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                              SizedBox(height: height * 0.01),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        AppList.listdata[index]
                                                            ["name"],
                                                        style: theme.textTheme
                                                            .headlineLarge
                                                            ?.copyWith(
                                                          fontSize:
                                                              width * 0.041,
                                                          color: AppColor.white,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height: height * 0.005,
                                                      ),
                                                      SizedBox(
                                                        width: width * 0.6,
                                                        child: Text(
                                                          AppList.listdata[
                                                              index]["details"],
                                                          style: theme.textTheme
                                                              .headlineLarge
                                                              ?.copyWith(
                                                            fontSize:
                                                                width * 0.031,
                                                            color:
                                                                AppColor.white,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  if (index != 3)
                                                    Padding(
                                                      padding: EdgeInsets.only(
                                                          right: width * 0.015),
                                                      child: Obx(() {
                                                        return ProgessIndicator(
                                                          assessmentScore: RxInt(
                                                              assessmentScore[
                                                                      index]
                                                                  ['data1']!),
                                                        );
                                                      }),
                                                    )
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: height * 0.02),
                                    ],
                                  );
                          })
                        ],
                      ),
                      SizedBox(height: height * 0.01),
                      CustomDropDown(
                        label: "New Assessments",
                        options: AppList.assessmentList,
                        selected: currentAssessment,
                        labelStyle: theme.textTheme.titleMedium
                            ?.copyWith(fontSize: width * 0.041),
                        hintText: 'Select a Assessment',
                      ),

                      SizedBox(height: height * 0.01),
                      Container(
                        child: CW.commonElevatedButton(
                            onPressed: () {
                              if (currentAssessment != null &&
                                  currentAssessment.value != "") {
                                context.pushNamed(
                                    RouteConstants.mortgageFormScreen,
                                    extra: [currentAssessment.value, ""]);
                              } else {
                                AppSnackBar.showSnackbar(
                                  context: context,
                                  title: "Please select an assessment",
                                );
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
                            )),
                      ),
                      SizedBox(height: height * 0.04),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    //   Scaffold(
    //   appBar: AppBar(title: Text("Dashboard")),
    //   body: Column(
    //     children: [
    //       Showcase(
    //         key: homeKey1,
    //         description: "Get personalized insights with AI-driven assessments.",
    //         child: Card(
    //           child: Padding(
    //             padding: EdgeInsets.all(16.0),
    //             child: Text("AI-powered Insights"),
    //           ),
    //         ),
    //       ),
    //       Showcase(
    //         key: homeKey2,
    //         description: "Explore your products! View details here.",
    //         child: ElevatedButton(
    //           onPressed: () {},
    //           child: Text("Next"),
    //         ),
    //       ),
    //     ],
    //   ),
    // );
  }
}
