import "dart:developer";

import "package:financial_wellbeing/core/components/dropdown/customDropdown.dart";
import "package:financial_wellbeing/core/constant/app_text.dart";
import "package:financial_wellbeing/features/home_screen/controllers/home_screen_controller.dart";
import "package:financial_wellbeing/features/navigation%20menu/controller/navigation_menu_controller.dart";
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

final GlobalKey _firstShowcaseWidget = GlobalKey();

/// Global key for the last showcase widget
final GlobalKey _lastShowcaseWidget = GlobalKey();
final List<GlobalKey> listOfShowcaseKeys = <GlobalKey>[];

class ShowCaseWidard extends StatefulWidget {
  const ShowCaseWidard({super.key});

  @override
  State<ShowCaseWidard> createState() => _ShowCaseWidardState();
}

class _ShowCaseWidardState extends State<ShowCaseWidard> {
  final deviceStorage = GetStorage();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // setState(() {
    //   isFirstTime = deviceStorage.read("isFirstTime") ;
    // });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: ShowCaseWidget(
        onFinish: () {},
        // autoPlay: true,
        // enableShowcase: true,

        hideFloatingActionWidgetForShowcase: [_lastShowcaseWidget],
        // globalFloatingActionWidget: (showcaseContext) => FloatingActionWidget(
        //   left: 16,
        //   bottom: 16,
        //   child: Padding(
        //     padding:  EdgeInsets.all(16.0),
        //     child: ElevatedButton(
        //       onPressed: ShowCaseWidget.of(showcaseContext).dismiss,
        //       style: ElevatedButton.styleFrom(
        //         backgroundColor: const Color(0xffEE5366),
        //       ),
        //       child: const Text(
        //         'Skip',
        //         style: TextStyle(
        //           color: Colors.white,
        //           fontSize: 15,
        //         ),
        //       ),
        //     ),
        //   ),
        // ),
        onStart: (index, key) {
          log('onStart: $index, $key');
        },
        onComplete: (index, key) {
          log('onComplete: $index, $key');
          // deviceStorage.write("isFirstTime", false);
          // isFirstTime = false;
          // print(["isFirstTimeHomeScreen",deviceStorage.read("isFirstTime"),isFirstTime]);
          if (index == 4) {
            SystemChrome.setSystemUIOverlayStyle(
              SystemUiOverlayStyle.light.copyWith(
                statusBarIconBrightness: Brightness.dark,
                statusBarColor: Colors.white,
              ),
            );
          }
        },
        blurValue: 1,
        autoPlayDelay: const Duration(seconds: 3),
        // builder: (context) => MailPage(),

        builder: (context) => HomeScreen(),

        globalTooltipActionConfig: const TooltipActionConfig(
          position: TooltipActionPosition.inside,
          alignment: MainAxisAlignment.spaceBetween,
          actionGap: 20,
        ),
        globalTooltipActions: [
          // Here we don't need previous action for the first showcase widget
          // so we hide this action for the first showcase widget
          TooltipActionButton(
            type: TooltipDefaultActionType.previous,
            textStyle: const TextStyle(
              color: Colors.white,
            ),
            hideActionWidgetForShowcase: [_firstShowcaseWidget],
          ),
          // Here we don't need next action for the last showcase widget so we
          // hide this action for the last showcase widget
          TooltipActionButton(
            type: TooltipDefaultActionType.next,
            textStyle: const TextStyle(
              color: Colors.white,
            ),
            hideActionWidgetForShowcase: [_lastShowcaseWidget],
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey _two = GlobalKey();
  final GlobalKey _three = GlobalKey();
  final GlobalKey _four = GlobalKey();
  final deviceStorage = GetStorage();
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
    if (isFirstTime) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Future.delayed(Duration(milliseconds: 10), () {
          ShowCaseWidget.of(context).startShowCase([
            _firstShowcaseWidget,
            _two,
            _three,
            _four,
            _lastShowcaseWidget,
          ]);
        });
      });
    }
    // deviceStorage.writeIfNull("isFirstTime", false);
    // print(deviceStorage.read("isFirstTime"));

    //Start showcase view after current widget frames are drawn.
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

    var currentAssessment = ''.obs;
    final controller = Get.put(HomeScreenController());

    return Obx(() => Scaffold(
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
                  SizedBox(height: height * 0.08),
                  GestureDetector(
                    onTap: () {
                      scaffoldKey.currentState!.openDrawer();
                    },
                    child: Image.asset(
                      AppImage.burgermenuLogo,
                    ),
                  ),
                  SizedBox(height: height * 0.02),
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
                            context
                                .pushNamed(RouteConstants.notificationscreen);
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
                          SizedBox(height: height * 0.03),

                          // GestureDetector(
                          //   onTap: () {
                          //     // controller
                          //     //     .hidePopup(); // Close popup when clicking outside
                          //   },
                          //   child: Stack(
                          //     children: [
                          //       // Main Container
                          //       Container(
                          //         padding: EdgeInsets.only(
                          //           top: height * 0.004,
                          //           bottom: height * 0.005,
                          //           left: width * 0.035,
                          //           right: width * 0.035,
                          //         ),
                          //         decoration: BoxDecoration(
                          //           border:
                          //           Border.all(color: AppColor.borderColor),
                          //           borderRadius: BorderRadius.circular(12),
                          //           color: AppColor.secondary,
                          //         ),
                          //         child: Column(
                          //           children: [
                          //             Row(
                          //               mainAxisAlignment:
                          //               MainAxisAlignment.spaceBetween,
                          //               children: [
                          //                 Text(
                          //                   "Plaid Integration Pending !",
                          //                   style: theme.textTheme.headlineLarge
                          //                       ?.copyWith(
                          //                     fontSize: width * 0.040,
                          //                     color: AppColor.redColor,
                          //                     fontWeight: FontWeight.w500,
                          //                   ),
                          //                 ),
                          //                 IconButton(
                          //                   onPressed: () {
                          //                     // controller
                          //                     //     .togglePopupVisibility();
                          //                   },
                          //                   icon: Icon(
                          //                     Icons.info_outline,
                          //                     color: AppColor.darkGrey,
                          //                   ),
                          //                 ),
                          //               ],
                          //             ),
                          //             // Content
                          //             Container(
                          //               alignment: Alignment.center,
                          //               child: Text(
                          //                 "Connect your bank to unlock a complete financial experience and get personalized insights.",
                          //                 style: theme.textTheme.headlineLarge
                          //                     ?.copyWith(
                          //                   fontSize: width * 0.036,
                          //                   color: AppColor.white,
                          //                   fontWeight: FontWeight.w400,
                          //                 ),
                          //               ),
                          //             ),
                          //             InkWell(
                          //               onTap: () {
                          //                 CM.launchURL(context);
                          //               },
                          //               child: Row(
                          //                 mainAxisAlignment:
                          //                 MainAxisAlignment.end,
                          //                 children: [
                          //                   Text(
                          //                     "Connect Now",
                          //                     style: theme
                          //                         .textTheme.headlineLarge
                          //                         ?.copyWith(
                          //                       fontSize: width * 0.036,
                          //                       color: AppColor.white,
                          //                       fontWeight: FontWeight.w500,
                          //                     ),
                          //                   ),
                          //                   SizedBox(
                          //                       width: 19,
                          //                       child: Image.asset(
                          //                           AppImage.rightarrow))
                          //                 ],
                          //               ),
                          //             ),
                          //             SizedBox(height: height * 0.01),
                          //           ],
                          //         ),
                          //       ),
                          //
                          //       // Popup Overlay
                          //     ],
                          //   ),
                          // ),
                          // SizedBox(height: height * 0.03),
                          Obx(() => isFirstTime
                              ? Showcase(
                                  // disableDefaultTargetGestures:true ,
                                  disableBarrierInteraction: true,

                                  titleAlignment: Alignment.center,
                                  descriptionAlignment: Alignment.center,

                                  titleTextStyle:
                                      TextStyle(color: Colors.white),
                                  textColor: Colors.white,
                                  // disposeOnTap: false,
                                  tooltipBackgroundColor: AppColor.borderColor,
                                  overlayColor: AppColor.secondary,
                                  key: _firstShowcaseWidget,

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
                                  tooltipActionConfig:
                                      const TooltipActionConfig(
                                    alignment: MainAxisAlignment.end,
                                    position: TooltipActionPosition.outside,
                                    gapBetweenContentAndAction: 10,
                                  ),
                                  tooltipActions: [
                                    TooltipActionButton(
                                      borderRadius: BorderRadius.circular(5),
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
                                    style:
                                        theme.textTheme.headlineLarge?.copyWith(
                                      fontSize: width * 0.040,
                                      color: AppColor.white,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                )
                              : Text(
                                  controller.aiShowcase.value,
                                  //   "AI powered Assessments",
                                  style:
                                      theme.textTheme.headlineLarge?.copyWith(
                                    fontSize: width * 0.040,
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
                                              if (assessmentScore[index]
                                                      ['data1'] ==
                                                  0) {
                                                // Check if the assessment type is "Equity Assessment"
                                                if (AppList.listdata[index]
                                                        ['name'] ==
                                                    "Equity Assessment") {
                                                  if (controller
                                                      .hasEquityForm.value) {
                                                    // If Equity Form exists, navigate to the navbar screen with index 2
                                                    context.go(
                                                        '/home_screen?index=2');
                                                  } else {
                                                    // If Equity Form doesn't exist, navigate to the Equity Form details screen
                                                    context.pushNamed(
                                                        RouteConstants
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
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 22,
                                                      horizontal: 18),
                                              decoration: BoxDecoration(
                                                  border: Border.all(
                                                      color:
                                                          AppColor.borderColor),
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
                                                        alignment:
                                                            Alignment.center,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: AppColor.gold
                                                              .withOpacity(0.2),
                                                          // AppList.getProgressColor(
                                                          //   assessmentScore[
                                                          //       index]['data1']!,
                                                          // ).withOpacity(0.2),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(20),
                                                        ),
                                                        child: Text(
                                                          'Approve your score',
                                                          // AppList.listdata[index]
                                                          //     ["heading"],
                                                          style: theme.textTheme
                                                              .headlineLarge
                                                              ?.copyWith(
                                                            fontSize:
                                                                width * 0.026,
                                                            color:
                                                                AppColor.gold,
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
                                                  SizedBox(
                                                      height: height * 0.01),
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
                                                            AppList.listdata[
                                                                index]["name"],
                                                            style: theme
                                                                .textTheme
                                                                .headlineLarge
                                                                ?.copyWith(
                                                              fontSize:
                                                                  width * 0.041,
                                                              color: AppColor
                                                                  .white,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            height:
                                                                height * 0.005,
                                                          ),
                                                          SizedBox(
                                                            width: width * 0.6,
                                                            child: Text(
                                                              AppList.listdata[
                                                                      index]
                                                                  ["details"],
                                                              style: theme
                                                                  .textTheme
                                                                  .headlineLarge
                                                                  ?.copyWith(
                                                                fontSize:
                                                                    width *
                                                                        0.031,
                                                                color: AppColor
                                                                    .white,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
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
                                                              key: _two,
                                                              overlayColor:
                                                                  AppColor
                                                                      .secondary,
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
                                                                //  TooltipActionButton(
                                                                //    borderRadius: BorderRadius.circular(5),
                                                                //   backgroundColor:
                                                                //   AppColor.borderColor,
                                                                //   type:
                                                                //   TooltipDefaultActionType
                                                                //       .previous,
                                                                //   padding:
                                                                //   EdgeInsets.symmetric(
                                                                //     vertical: height* 0.005,
                                                                //     horizontal: width* 0.05
                                                                //   ),
                                                                //
                                                                //
                                                                //   textStyle: theme.textTheme.bodyMedium?.copyWith(
                                                                //     color: Colors.white,
                                                                //     fontWeight: FontWeight.w600
                                                                //
                                                                //   ),
                                                                // ),
                                                                TooltipActionButton(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              5),
                                                                  padding:
                                                                      EdgeInsets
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
                                                                      AppColor
                                                                          .gold,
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
                                                                width: 45,
                                                                height: 45,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  shape: BoxShape
                                                                      .circle,
                                                                  color: Theme.of(
                                                                          context)
                                                                      .primaryColor,
                                                                ),
                                                                child:
                                                                    ProgessIndicator(
                                                                  assessmentScore:
                                                                      RxInt(0),
                                                                ),
                                                              ),
                                                            )
                                                          : Padding(
                                                              padding: EdgeInsets
                                                                  .only(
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
                                              if (assessmentScore[index]
                                                      ['data1'] ==
                                                  0) {
                                                // Check if the assessment type is "Equity Assessment"

                                                if (AppList.listdata[index]
                                                        ['name'] ==
                                                    "Equity Assessment") {
                                                  if (controller
                                                      .hasEquityForm.value) {
                                                    // If Equity Form exists, navigate to the navbar screen with index 2
                                                    final timestamp = DateTime.now().millisecondsSinceEpoch;
                                                    context.go('/home_screen?index=2&timestamp=$timestamp');
                                                  } else {
                                                    // If Equity Form doesn't exist, navigate to the Equity Form details screen
                                                    context.pushNamed(
                                                        RouteConstants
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
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 22,
                                                      horizontal: 18),
                                              decoration: BoxDecoration(
                                                  border: Border.all(
                                                      color:
                                                          AppColor.borderColor),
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
                                                        alignment:
                                                            Alignment.center,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: AppColor.gold
                                                              .withOpacity(0.2),
                                                          // AppList.getProgressColor(
                                                          //   assessmentScore[
                                                          //       index]['data1']!,
                                                          // ).withOpacity(0.2),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(20),
                                                        ),
                                                        child: Text(
                                                          'Approve your score',
                                                          // AppList.listdata[index]
                                                          //     ["heading"],
                                                          style: theme.textTheme
                                                              .headlineLarge
                                                              ?.copyWith(
                                                            fontSize:
                                                                width * 0.026,
                                                            color:
                                                                AppColor.gold,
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
                                                  SizedBox(
                                                      height: height * 0.01),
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
                                                            AppList.listdata[
                                                                index]["name"],
                                                            style: theme
                                                                .textTheme
                                                                .headlineLarge
                                                                ?.copyWith(
                                                              fontSize:
                                                                  width * 0.041,
                                                              color: AppColor
                                                                  .white,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            height:
                                                                height * 0.005,
                                                          ),
                                                          SizedBox(
                                                            width: width * 0.6,
                                                            child: Text(
                                                              AppList.listdata[
                                                                      index]
                                                                  ["details"],
                                                              style: theme
                                                                  .textTheme
                                                                  .headlineLarge
                                                                  ?.copyWith(
                                                                fontSize:
                                                                    width *
                                                                        0.031,
                                                                color: AppColor
                                                                    .white,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      if (index != 3)
                                                        Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                                  right: width *
                                                                      0.015),
                                                          child: Obx(() {
                                                            return ProgessIndicator(
                                                              assessmentScore: RxInt(
                                                                  assessmentScore[
                                                                          index]
                                                                      [
                                                                      'data1']!),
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

                          SizedBox(height: height * 0.02),
                          Container(
                            child: CW.commonElevatedButton(
                                onPressed: () {
                                  context.pushNamed(
                                      RouteConstants.mortgageFormScreen,
                                      extra: [currentAssessment.value, ""]);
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
        ));
  }
}

class MailPage extends StatefulWidget {
  const MailPage({Key? key}) : super(key: key);

  @override
  State<MailPage> createState() => _MailPageState();
}

class _MailPageState extends State<MailPage> {
  final GlobalKey _two = GlobalKey();
  final GlobalKey _three = GlobalKey();
  final GlobalKey _four = GlobalKey();
  List<Mail> mails = [];

  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    //Start showcase view after current widget frames are drawn.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => ShowCaseWidget.of(context).startShowCase(
          [_firstShowcaseWidget, _two, _three, _four, _lastShowcaseWidget]),
    );
    mails = [
      Mail(
        sender: 'Medium',
        sub: 'Showcase View',
        msg: 'Check new showcase View',
        date: '1 May',
        isUnread: false,
      ),
      Mail(
        sender: 'Quora',
        sub: 'New Question for you',
        msg: 'Hi, There is new question for you',
        date: '2 May',
        isUnread: true,
      ),
      Mail(
        sender: 'Google',
        sub: 'Flutter 1.5',
        msg: 'We have launched Flutter 1.5',
        date: '3 May',
        isUnread: false,
      ),
      Mail(
        sender: 'Github',
        sub: 'Showcase View',
        msg: 'New star on your showcase view.',
        date: '4 May ',
        isUnread: true,
      ),
      Mail(
        sender: 'Simform',
        sub: 'Credit card Plugin',
        msg: 'Check out our credit card plugin',
        date: '5 May',
        isUnread: false,
      ),
      Mail(
        sender: 'Flutter',
        sub: 'Flutter is Future',
        msg: 'Flutter launched for Web',
        date: '6 May',
        isUnread: true,
      ),
      Mail(
        sender: 'Medium',
        sub: 'Showcase View',
        msg: 'Check new showcase View',
        date: '7 May ',
        isUnread: false,
      ),
      Mail(
        sender: 'Simform',
        sub: 'Credit card Plugin',
        msg: 'Check out our credit card plugin',
        date: '8 May',
        isUnread: true,
      ),
      Mail(
        sender: 'Flutter',
        sub: 'Flutter is Future',
        msg: 'Flutter launched for Web',
        date: '9 May',
        isUnread: false,
      ),
    ];
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: <Widget>[
            const SizedBox(
              height: 20,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.only(left: 10, right: 8),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xffF9F9F9),
                            border: Border.all(
                              color: const Color(0xffF3F3F3),
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: <Widget>[
                              Expanded(
                                child: Row(
                                  children: <Widget>[
                                    Showcase(
                                      key: _firstShowcaseWidget,
                                      description: 'Tap to see menu options',
                                      onBarrierClick: () {
                                        debugPrint('Barrier clicked');
                                        debugPrint(
                                          'Floating Action widget for first '
                                          'showcase is now hidden',
                                        );
                                        ShowCaseWidget.of(context)
                                            .hideFloatingActionWidgetForKeys([
                                          _firstShowcaseWidget,
                                          _lastShowcaseWidget
                                        ]);
                                      },
                                      tooltipActionConfig:
                                          const TooltipActionConfig(
                                        alignment: MainAxisAlignment.end,
                                        position: TooltipActionPosition.outside,
                                        gapBetweenContentAndAction: 10,
                                      ),
                                      tooltipActions: [],
                                      child: GestureDetector(
                                        onTap: () =>
                                            debugPrint('menu button clicked'),
                                        child: Icon(
                                          Icons.menu,
                                          color: Theme.of(context).primaryColor,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    const Text(
                                      'Search email',
                                      style: TextStyle(
                                        color: Colors.black45,
                                        fontSize: 16,
                                        letterSpacing: 0.4,
                                      ),
                                    ),
                                    const Spacer(),
                                    const Icon(
                                      Icons.search,
                                      color: Color(0xffADADAD),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Showcase(
                      targetPadding: const EdgeInsets.all(5),
                      key: _two,
                      title: 'Profile',
                      description:
                          "Tap to see profile which contains user's name, profile picture, mobile number and country",
                      tooltipBackgroundColor: Theme.of(context).primaryColor,
                      textColor: Colors.white,
                      floatingActionWidget: FloatingActionWidget(
                        left: 16,
                        bottom: 16,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xffEE5366),
                            ),
                            onPressed: ShowCaseWidget.of(context).dismiss,
                            child: const Text(
                              'Close Showcase',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ),
                      ),
                      targetShapeBorder: const CircleBorder(),
                      tooltipActionConfig: const TooltipActionConfig(
                        alignment: MainAxisAlignment.spaceBetween,
                        gapBetweenContentAndAction: 10,
                        position: TooltipActionPosition.outside,
                      ),
                      tooltipActions: const [
                        TooltipActionButton(
                          backgroundColor: Colors.transparent,
                          type: TooltipDefaultActionType.previous,
                          padding: EdgeInsets.symmetric(
                            vertical: 4,
                          ),
                          textStyle: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                        TooltipActionButton(
                          type: TooltipDefaultActionType.next,
                          backgroundColor: Colors.white,
                          textStyle: TextStyle(
                            color: Colors.pinkAccent,
                          ),
                        ),
                      ],
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(context).primaryColor,
                        ),
                        child: Image.asset('assets/simform.png'),
                      ),
                    ),
                    const SizedBox(
                      width: 12,
                    )
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 16, top: 4),
                  child: const Text(
                    'PRIMARY',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const Padding(padding: EdgeInsets.only(top: 8)),
            Expanded(
              child: ListView.builder(
                controller: scrollController,
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return showcaseMailTile(_three, true, context, mails.first);
                  }
                  return MailTile(
                    mail: mails[index % mails.length],
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Showcase(
        key: _lastShowcaseWidget,
        title: 'Compose Mail',
        description: 'Click here to compose mail',
        targetBorderRadius: const BorderRadius.all(Radius.circular(16)),
        showArrow: false,
        tooltipActions: [
          TooltipActionButton(
              type: TooltipDefaultActionType.previous,
              name: 'Back',
              onTap: () {
                // Write your code on button tap
                ShowCaseWidget.of(context).previous();
              },
              backgroundColor: Colors.pink.shade50,
              textStyle: const TextStyle(
                color: Colors.pink,
              )),
          const TooltipActionButton(
            type: TooltipDefaultActionType.skip,
            name: 'Close',
            textStyle: TextStyle(
              color: Colors.white,
            ),
            tailIcon: ActionButtonIcon(
              icon: Icon(
                Icons.close,
                color: Colors.white,
                size: 15,
              ),
            ),
          ),
        ],
        child: FloatingActionButton(
          backgroundColor: Theme.of(context).primaryColor,
          onPressed: () {
            setState(() {
              /* reset ListView to ensure that the showcased widgets are
               * currently rendered so the showcased keys are available in the
               * render tree. */
              scrollController.jumpTo(0);
              ShowCaseWidget.of(context).startShowCase([
                _firstShowcaseWidget,
                _two,
                _three,
                _four,
                _lastShowcaseWidget
              ]);
            });
          },
          child: const Icon(
            Icons.add,
          ),
        ),
      ),
    );
  }

  GestureDetector showcaseMailTile(GlobalKey<State<StatefulWidget>> key,
      bool showCaseDetail, BuildContext context, Mail mail) {
    return GestureDetector(
      onTap: () {
        // Navigator.push<void>(
        //   context,
        //   MaterialPageRoute<void>(
        //     builder: (_) =>  Detail(),
        //   ),
        // );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Showcase(
          key: key,
          description: 'Tap to check mail',
          disposeOnTap: true,
          onTargetClick: () {
            // Navigator.push<void>(
            //   context,
            //   MaterialPageRoute<void>(
            //     builder: (_) => const Detail(),
            //   ),
            // ).then((_) {
            //   setState(() {
            //     ShowCaseWidget.of(context)
            //         .startShowCase([_four, _lastShowcaseWidget]);
            //   });
            // });
          },
          tooltipActionConfig: const TooltipActionConfig(
            alignment: MainAxisAlignment.spaceBetween,
            actionGap: 16,
            position: TooltipActionPosition.outside,
            gapBetweenContentAndAction: 16,
          ),
          tooltipActions: [
            TooltipActionButton(
              type: TooltipDefaultActionType.previous,
              name: 'Back',
              onTap: () {
                // Write your code on button tap
                ShowCaseWidget.of(context).previous();
              },
              backgroundColor: Colors.pink.shade50,
              textStyle: const TextStyle(
                color: Colors.pink,
              ),
            ),
            const TooltipActionButton(
              type: TooltipDefaultActionType.skip,
              name: 'Close',
              textStyle: TextStyle(
                color: Colors.white,
              ),
              tailIcon: ActionButtonIcon(
                icon: Icon(
                  Icons.close,
                  color: Colors.white,
                  size: 15,
                ),
              ),
            ),
          ],
          child: MailTile(
            mail: mail,
            showCaseKey: _four,
            showCaseDetail: showCaseDetail,
          ),
        ),
      ),
    );
  }
}

class SAvatarExampleChild extends StatelessWidget {
  const SAvatarExampleChild({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      child: Container(
        width: 45,
        height: 45,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xffFCD8DC),
        ),
        child: Center(
          child: Text(
            'S',
            style: TextStyle(
              color: Theme.of(context).primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}

class Mail {
  Mail({
    required this.sender,
    required this.sub,
    required this.msg,
    required this.date,
    required this.isUnread,
  });

  String sender;
  String sub;
  String msg;
  String date;
  bool isUnread;
}

class MailTile extends StatelessWidget {
  const MailTile(
      {required this.mail,
      this.showCaseDetail = false,
      this.showCaseKey,
      Key? key})
      : super(key: key);
  final bool showCaseDetail;
  final GlobalKey<State<StatefulWidget>>? showCaseKey;
  final Mail mail;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 6, right: 16, top: 8, bottom: 8),
      color: mail.isUnread ? const Color(0xffFFF6F7) : Colors.white,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                if (showCaseDetail)
                  Showcase.withWidget(
                    key: showCaseKey!,
                    height: 50,
                    width: 150,
                    tooltipActionConfig: const TooltipActionConfig(
                      alignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      actionGap: 16,
                    ),
                    tooltipActions: const [
                      TooltipActionButton(
                        type: TooltipDefaultActionType.previous,
                        name: 'Back',
                        textStyle: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                      TooltipActionButton(
                        type: TooltipDefaultActionType.skip,
                        name: 'Close',
                        textStyle: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ],
                    targetShapeBorder: const CircleBorder(),
                    targetBorderRadius: const BorderRadius.all(
                      Radius.circular(150),
                    ),
                    container: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.all(
                          Radius.circular(15),
                        ),
                      ),
                      width: 150,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                            width: 45,
                            height: 45,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xffFCD8DC),
                            ),
                            child: Center(
                              child: Text(
                                'S',
                                style: TextStyle(
                                  color: Theme.of(context).primaryColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const Text(
                            "Your sender's profile",
                          )
                        ],
                      ),
                    ),
                    child: const SAvatarExampleChild(),
                  )
                else
                  const SAvatarExampleChild(),
                const Padding(padding: EdgeInsets.only(left: 8)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        mail.sender,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: mail.isUnread
                              ? FontWeight.bold
                              : FontWeight.normal,
                          fontSize: 17,
                        ),
                      ),
                      Text(
                        mail.sub,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.normal,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        mail.msg,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.normal,
                          color: mail.isUnread
                              ? Theme.of(context).primaryColor
                              : Colors.black,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          SizedBox(
            width: 50,
            child: Column(
              children: <Widget>[
                const SizedBox(
                  height: 5,
                ),
                Text(
                  mail.date,
                  style: const TextStyle(
                    fontWeight: FontWeight.normal,
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Icon(
                  mail.isUnread ? Icons.star : Icons.star_border,
                  color: mail.isUnread ? const Color(0xffFBC800) : Colors.grey,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
// ignore: must_be_immutable
// class HomeScreen extends StatelessWidget {
//   HomeScreen({super.key});
//
//   final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
// //CONTROLLER USING GETX
//   final controller = Get.put(HomeScreenController());
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     ShowPopup showPopup = ShowPopup();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final showcase = ShowCaseWidget.of(context);
//       if (showcase != null) {
//         showcase.startShowCase([controller.two, controller.three]);
//       } else {
//         print("ShowCaseWidget is not initialized yet!");
//       }
//     });
//
//     return Scaffold(
//       key: scaffoldKey,
//       backgroundColor: theme.primaryColor,
//       drawer: DrawerWidget(),
//       body: Padding(
//         padding: EdgeInsets.symmetric(
//             horizontal: width * 0.07, vertical: height * 0.00),
//         child: GestureDetector(
//           onTap: () {
//             controller.hidePopup();
//           },
//           child: Stack(
//             children: [
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   SizedBox(height: height * 0.08),
//                   GestureDetector(
//                     onTap: () {
//                       scaffoldKey.currentState!.openDrawer();
//                     },
//                     child: Image.asset(
//                       AppImage.burgermenuLogo,
//                     ),
//                   ),
//                   SizedBox(height: height * 0.02),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         'Dashboard',
//                         style: theme.textTheme.headlineLarge?.copyWith(
//                           fontSize: width * 0.081,
//                           color: Colors.white,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                       GestureDetector(
//                           onTap: () {
//                             context
//                                 .pushNamed(RouteConstants.notificationscreen);
//                           },
//                           child: Image.asset(AppImage.notificationlogo))
//                     ],
//                   ),
//                   Expanded(
//                     child: SingleChildScrollView(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           SizedBox(height: height * 0.01),
//                           Text(
//                             'Profile created!',
//                             style: theme.textTheme.headlineLarge?.copyWith(
//                               fontSize: width * 0.050,
//                               color: Colors.white,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                           SizedBox(height: height * 0.01),
//                           Text(
//                             "Now, let's get to the good part—",
//                             style: theme.textTheme.headlineLarge?.copyWith(
//                               fontSize: width * 0.035,
//                               color: Colors.white,
//                               fontWeight: FontWeight.w400,
//                             ),
//                           ),
//                           Text(
//                             "Select a product below, and our AI will start looking for savings opportunities.",
//                             style: theme.textTheme.headlineLarge?.copyWith(
//                               fontSize: width * 0.035,
//                               color: Colors.white,
//                               fontWeight: FontWeight.w400,
//                             ),
//                           ),
//                           SizedBox(height: height * 0.03),
//
//                           GestureDetector(
//                             onTap: () {
//                               controller
//                                   .hidePopup(); // Close popup when clicking outside
//                             },
//                             child: Stack(
//                               children: [
//                                 // Main Container
//                                 Container(
//                                   padding: EdgeInsets.only(
//                                     top: height * 0.004,
//                                     bottom: height * 0.005,
//                                     left: width * 0.035,
//                                     right: width * 0.035,
//                                   ),
//                                   decoration: BoxDecoration(
//                                     border:
//                                         Border.all(color: AppColor.borderColor),
//                                     borderRadius: BorderRadius.circular(12),
//                                     color: AppColor.secondary,
//                                   ),
//                                   child: Column(
//                                     children: [
//                                       Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.spaceBetween,
//                                         children: [
//                                           Text(
//                                             "Plaid Integration Pending !",
//                                             style: theme.textTheme.headlineLarge
//                                                 ?.copyWith(
//                                               fontSize: width * 0.040,
//                                               color: AppColor.redColor,
//                                               fontWeight: FontWeight.w500,
//                                             ),
//                                           ),
//                                           IconButton(
//                                             onPressed: () {
//                                               controller
//                                                   .togglePopupVisibility();
//                                             },
//                                             icon: Icon(
//                                               Icons.info_outline,
//                                               color: AppColor.darkGrey,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                       // Content
//                                       Container(
//                                         alignment: Alignment.center,
//                                         child: Text(
//                                           "Connect your bank to unlock a complete financial experience and get personalized insights.",
//                                           style: theme.textTheme.headlineLarge
//                                               ?.copyWith(
//                                             fontSize: width * 0.036,
//                                             color: AppColor.white,
//                                             fontWeight: FontWeight.w400,
//                                           ),
//                                         ),
//                                       ),
//                                       InkWell(
//                                         onTap: () {
//                                           CM.launchURL(context);
//                                         },
//                                         child: Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.end,
//                                           children: [
//                                             Text(
//                                               "Connect Now",
//                                               style: theme
//                                                   .textTheme.headlineLarge
//                                                   ?.copyWith(
//                                                 fontSize: width * 0.036,
//                                                 color: AppColor.white,
//                                                 fontWeight: FontWeight.w500,
//                                               ),
//                                             ),
//                                             SizedBox(
//                                                 width: 19,
//                                                 child: Image.asset(
//                                                     AppImage.rightarrow))
//                                           ],
//                                         ),
//                                       ),
//                                       SizedBox(height: height * 0.01),
//                                     ],
//                                   ),
//                                 ),
//
//                                 // Popup Overlay
//                               ],
//                             ),
//                           ),
//                           SizedBox(height: height * 0.03),
//                           Showcase(
//                               key: _firstShowcaseWidget,
//                               description: 'Tap to see menu options',
//                               onBarrierClick: () {
//                                 debugPrint('Barrier clicked');
//                                 debugPrint(
//                                   'Floating Action widget for first '
//                                   'showcase is now hidden',
//                                 );
//                                 ShowCaseWidget.of(context)
//                                     .hideFloatingActionWidgetForKeys([
//                                   _firstShowcaseWidget,
//                                   _lastShowcaseWidget
//                                 ]);
//                               },
//                               tooltipActionConfig: const TooltipActionConfig(
//                                 alignment: MainAxisAlignment.end,
//                                 position: TooltipActionPosition.outside,
//                                 gapBetweenContentAndAction: 10,
//                               ),
//                               child: Text(
//                                 "AI powered Assessments",
//                                 style: theme.textTheme.headlineLarge?.copyWith(
//                                   fontSize: width * 0.040,
//                                   color: AppColor.white,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               )),
//                           SizedBox(height: height * 0.01),
//
//                           //---- LIST ---
//                           Wrap(
//                             children: [
//                               ...List.generate(
//                                 controller.assessmentScore.length,
//                                 (index) => Column(
//                                   children: [
//                                     InkWell(
//                                       onTap: () {
//                                         if (controller.assessmentScore[index]
//                                                 ['data1'] ==
//                                             0) {
//                                           // Check if the assessment type is "Equity Assessment"
//                                           if (AppList.listdata[index]['name'] ==
//                                               "Equity Assessment") {
//                                             if (controller
//                                                 .hasEquityForm.value) {
//                                               // If Equity Form exists, navigate to the navbar screen with index 2
//                                               context
//                                                   .go('/home_screen?index=2');
//                                             } else {
//                                               // If Equity Form doesn't exist, navigate to the Equity Form details screen
//                                               context.pushNamed(RouteConstants
//                                                   .equityDetailsScreen);
//                                             }
//                                           } else {
//                                             // If the assessment type is not "Equity Assessment", show a dialog
//                                             Dialogs.showAlertDialog(
//                                                 context,
//                                                 AppList.listdata[index]
//                                                     ["name"]);
//                                             print(AppList.listdata[index]
//                                                 ["name"]);
//                                           }
//                                         } else {
//                                           // If the score is not 0, navigate to the mortgage details screen
//                                           context.pushNamed(
//                                             RouteConstants
//                                                 .mortgageDetailsScreen,
//                                             extra: AppList.listdata[index]
//                                                 ["name"],
//                                           );
//                                         }
//                                       },
//                                       child: Container(
//                                         padding: const EdgeInsets.symmetric(
//                                             vertical: 22, horizontal: 18),
//                                         decoration: BoxDecoration(
//                                             border: Border.all(
//                                                 color: AppColor.borderColor),
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             color: AppColor.secondary),
//                                         child: Column(
//                                           children: [
//                                             Row(
//                                               children: [
//                                                 Container(
//                                                   padding: EdgeInsets.symmetric(
//                                                       horizontal: width * 0.025,
//                                                       vertical: height *
//                                                           0.005), // Add padding for spacing
//                                                   alignment: Alignment.center,
//                                                   decoration: BoxDecoration(
//                                                     color: AppColor.gold
//                                                         .withOpacity(0.2),
//                                                     // AppList
//                                                     //     .getProgressColor(
//                                                     //   controller
//                                                     //           .assessmentScore[
//                                                     //       index]['data1']!,
//                                                     // ).withOpacity(0.2),
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                             20),
//                                                   ),
//                                                   child: Text(
//                                                     'Approve your score',
//                                                     // AppList.listdata[index]
//                                                     //     ["heading"],
//                                                     style: theme
//                                                         .textTheme.headlineLarge
//                                                         ?.copyWith(
//                                                       fontSize: width * 0.026,
//                                                       color: AppColor.gold,
//                                                       // AppList
//                                                       //     .getProgressColor(
//                                                       //   controller
//                                                       //           .assessmentScore[
//                                                       //       index]['data1']!,
//                                                       // ),
//                                                       fontWeight:
//                                                           FontWeight.w500,
//                                                     ),
//                                                   ),
//                                                 )
//                                               ],
//                                             ),
//                                             SizedBox(height: height * 0.01),
//                                             Row(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment
//                                                       .spaceBetween,
//                                               children: [
//                                                 Column(
//                                                   crossAxisAlignment:
//                                                       CrossAxisAlignment.start,
//                                                   children: [
//                                                     Text(
//                                                       AppList.listdata[index]
//                                                           ["name"],
//                                                       style: theme.textTheme
//                                                           .headlineLarge
//                                                           ?.copyWith(
//                                                         fontSize: width * 0.041,
//                                                         color: AppColor.white,
//                                                         fontWeight:
//                                                             FontWeight.w500,
//                                                       ),
//                                                     ),
//                                                     SizedBox(
//                                                       height: height * 0.005,
//                                                     ),
//                                                     SizedBox(
//                                                       width: width * 0.6,
//                                                       child: Text(
//                                                         AppList.listdata[index]
//                                                             ["details"],
//                                                         style: theme.textTheme
//                                                             .headlineLarge
//                                                             ?.copyWith(
//                                                           fontSize:
//                                                               width * 0.031,
//                                                           color: AppColor.white,
//                                                           fontWeight:
//                                                               FontWeight.w400,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                                 if (index != 3)
//                                                   Showcase(
//                                                       key: controller.three,
//                                                       description:
//                                                           'Track your progress! This circle shows your assessment score based on your financial data.',
//                                                       child: Padding(
//                                                         padding:
//                                                             EdgeInsets.only(
//                                                                 right: width *
//                                                                     0.015),
//                                                         child: Obx(() {
//                                                           return ProgessIndicator(
//                                                             assessmentScore:
//                                                                 RxInt(controller
//                                                                             .assessmentScore[
//                                                                         index]
//                                                                     ['data1']!),
//                                                           );
//                                                         }),
//                                                       )),
//                                               ],
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(height: height * 0.02),
//                                   ],
//                                 ),
//                               )
//                             ],
//                           ),
//                           SizedBox(height: height * 0.01),
//                           CustomDropDown(
//                             label: "New Assessments",
//                             options: AppList.assessmentList,
//                             selected: controller.currentAssessment,
//                             labelStyle: theme.textTheme.titleMedium
//                                 ?.copyWith(fontSize: width * 0.041),
//                             hintText: 'Select a Assessment',
//                           ),
//
//                           SizedBox(height: height * 0.02),
//                           Container(
//                             child: CW.commonElevatedButton(
//                                 onPressed: () {
//                                   context.pushNamed(
//                                       RouteConstants.mortgageFormScreen,
//                                       extra: [
//                                         controller.currentAssessment.value,
//                                         ""
//                                       ]);
//                                 },
//                                 height: height * 0.06,
//                                 width: width * 0.90,
//                                 child: Text(
//                                   'Begin Assessment',
//                                   style: theme.textTheme.bodyLarge?.copyWith(
//                                     color: theme.primaryColor,
//                                     fontWeight: FontWeight.w600,
//                                     fontSize: width * 0.041,
//                                   ),
//                                 )),
//                           ),
//                           SizedBox(height: height * 0.04),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
