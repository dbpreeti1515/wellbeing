import 'package:financial_wellbeing/core/constant/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/get_rx.dart';

import '../../features/navigation menu/model/navigation_menu_model.dart';
import '../../features/product/model/product_details_model.dart';
import '../../features/settings/model/setting_model.dart';
import 'app_svg.dart';

class AppList {
  static List<BottomBarItemModel> bottomBarItems = [
    BottomBarItemModel(
      title: "Home",
      selectedIcon: AppSvg.home,
      unselectedIcon: AppSvg.homeActive,
      description: ''

    ),
    BottomBarItemModel(
      title: "My Products",
      selectedIcon: AppSvg.wallet,
      unselectedIcon: AppSvg.walletActive,
      description: "Explore your products! View the details of the products you're currently using."
    ),
    BottomBarItemModel(
      title: "Equity",
      selectedIcon: AppSvg.chart,
      unselectedIcon: AppSvg.chartActive,
      description: "Review your equity position! Access detailed information about your assets and liabilities."
    ),
    BottomBarItemModel(
      title: "Settings",
      selectedIcon: AppSvg.setting,
      unselectedIcon: AppSvg.settingActive,
      description: ''
    ),
  ];

  static List<dynamic> listdata = <dynamic>[
    {
      "heading": "Potential Saving Opportunity",
      "name": "Mortgage Assessment",
      "details":
          "For personalized AI analysis and better insights, share a few details.  In the meantime, check out these product options.",
    },
    {
      "heading": "Good",
      "name": "Credit Card Assessment",
      "details":
          "For personalized AI analysis and better insights, share a few details.  In the meantime, check out these product options.",
    },
    {
      "heading": "Potential Saving Opportunity",
      "name": "Loan Assessment",
      "details":
          "For personalized AI analysis and better insights, share a few details.  In the meantime, check out these product options.",
    },
    {
      "heading": "Good",
      "name": "Equity Assessment",
      "details":
          "For personalized AI analysis and better insights, share a few details.  In the meantime, check out these product options.",
    },
    {
      "heading": "Potential Saving Opportunity",
      "name": "Equity Assessment",
      "details":
          "For personalized AI analysis and better insights, share a few details.  In the meantime, check out these product options.",
    },
  ];

  static Color getProgressColor(int score) {
    if (score <= 0) {
      return AppColor.progressGrey; // 0-200
    } else if (score >= 1 && score <= 199) {
      return AppColor.red; // 1-200
    } else if (score > 200 && score <= 399) {
      return AppColor.orange; // 200-400
    } else if (score > 400 && score <= 499) {
      return AppColor.yellow; // 400-600
    } else if (score > 500 && score <= 799) {
      return AppColor.lightGreen; // 600-800
    } else if (score > 800 && score <= 900) {
      return AppColor.green; // 800-1000
    } else {
      return AppColor.red; // Default or out-of-range
    }
  }

  static var products = [
    ProductDetailsModal(
      institution: "ABC Bank",
      productName: 'Product 1',
      interestRate: "4.25%",
      term: "30 Years",
      savingsOpportunity:
          "Save up to \$10,000 over the life of the loan due to lower interest rates.",
      remainingLoanBalance: "\$200,000",
      openOrClosed: "Open",
      fixedOrVariable: "Fixed",
      amortizationPeriod: "25 Years",
      feesToBreakMortgage: "\$5,000",
    ),
    ProductDetailsModal(
      productName: 'Product 2',
      institution: "XYZ Bank",
      interestRate: "8.25%",
      term: "36 Years",
      savingsOpportunity:
          "Save up to \$10,000 over the life of the loan due to lower interest rates.",
      remainingLoanBalance: "\$200,000",
      openOrClosed: "Open",
      fixedOrVariable: "Fixed",
      amortizationPeriod: "25 Years",
      feesToBreakMortgage: "\$5,000",
    ),
  ].obs;

  static final benefits = [
    "Unlock Savings: Save approximately \$3,000 net after switching—\$5,500 in interest savings over 38 months minus \$2,500 in breakage and legal fees.",
    "Variable Rate: Enjoy the flexibility of a variable interest rate, with the potential to save more as rates fluctuate.",
    "Lock into Fixed Rate Anytime: With this variable mortgage, you can lock into a fixed-rate option at any time, without penalty.",
    "No Prepayment Penalties: Make extra payments without incurring penalties, allowing you to pay down your mortgage faster.",
    "Flexible Payment Options: Adjust your payment schedule to fit your financial situation, with the ability to increase payments or make lump-sum contributions.",
  ];

  static List<String> openClosedList = ["Open", "Closed"];
  static List<String> fixedVariable = ["Fixed", "Variable"];
  static List<String> yesNo = ["Yes", "No"];
  static List<String> monthList = [
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
    '10',
    '11',
    '12'
  ];

  static List<String> yearList = [
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
    '10',
    '11',
    '12',
    '13',
    '14',
    '15',
    '16',
    '17',
    '18',
    '19',
    '20',
    ];


  static List FEImages = [
    'assets/images/financial_education_images/image1.png',
    // 'assets/images/financial_education_images/image1.png',
    // 'assets/images/financial_education_images/image1.png',
    // 'assets/images/financial_education_images/image1.png',
    'assets/images/financial_education_images/Frame 237820 (1).png',
    'assets/images/financial_education_images/Frame 237820 (2).png',
    'assets/images/financial_education_images/Frame 237820 (3).png',
    'assets/images/financial_education_images/Frame 237820 (4).png',
  ];
  static List FETitle = [
    'How to Get Started with Investing',
    'How to Get Started with Investing',
    'How to Get Started with Investing',
    'How to Get Started with Investing',
    'How to Get Started with Investing',
  ];
  static List FESubTitle = [
    'Article , 5 min read',
    'Article , 5 min',
    'Article , 5 min read',
    'Article , 5 min read',
    'Article , 5 min',
  ];

  static List fEvideoImages = [
    'assets/images/financial_education_images/Frame 237820.png',
    'assets/images/financial_education_images/Frame 237820.png',
    'assets/images/financial_education_images/Frame 237820 (4).png',
    'assets/images/financial_education_images/Frame 237820 (4).png',
  ];
  static List fEvideoTitle = [
    'How to Get Started with Investing',
    'How to Get Started with Investing',
    'How to Get Started with Investing',
    'How to Get Started with Investing',
  ];
  static List fEvideoSubTitle = [
    'video , 5 min read',
    'Video , 5 min',
    'video , 5 min read',
    'video , 5 min read',
  ];

  static List<String> travelPointsList = [
    'Platinum',
    'Gold',
    'Silver',
    'Bronze',
    'Copper'

  ];
  static List<String> assessmentList = [
    "Mortgage Assessment",
    "Credit Card Assessment",
    "Loan Assessment",
    "Auto Loan Assessment",

  ];
  static final months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  static final days = List.generate(31, (index) => (index + 1).toString());
  static final years =
  List.generate(100, (index) => (DateTime.now().year - index).toString());
}
