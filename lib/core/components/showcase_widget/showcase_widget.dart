import 'package:flutter/material.dart';
import 'package:showcaseview/showcaseview.dart';

class ShowcaseManager {
  static final ShowcaseManager _instance = ShowcaseManager._internal();

  factory ShowcaseManager() {
    return _instance;
  }

  ShowcaseManager._internal();

  bool isShowcaseStarted = false;

  void startShowcase(BuildContext context, List<GlobalKey> showcaseKeys) {
    if (!isShowcaseStarted) {
      isShowcaseStarted = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ShowCaseWidget.of(context).startShowCase(showcaseKeys);
      });
    }
  }

  void resetShowcase() {
    isShowcaseStarted = false;
  }
}



