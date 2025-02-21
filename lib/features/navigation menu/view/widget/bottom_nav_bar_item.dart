import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:showcaseview/showcaseview.dart';

import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_list.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/navigation_menu_controller.dart';
import 'navigation_menu_widget.dart';

class BottomNavBarItem extends StatefulWidget {
  final int index;

  final GlobalKey? showcaseKey;
  final Function(int) onTap;

  BottomNavBarItem({
    Key? key,
    required this.index,
    required this.onTap,
    this.showcaseKey,
  }) : super(key: key);
  @override
  State<BottomNavBarItem> createState() => _BottomNavBarItemState();
}

class _BottomNavBarItemState extends State<BottomNavBarItem> {
  final controller = NavigationMenuController.instance;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Obx(() {
      print(
          "showcase key ${widget.showcaseKey}, index ${widget.index} ${controller.selectedIndex.value}");
      final isSelected = isFirstTime
          ? controller.selectedIndex.value == widget.index ||
              controller.activeShowcaseKey.value == widget.showcaseKey &&
                  widget.showcaseKey != null
          : controller.selectedIndex.value == widget.index;

      final itemContent = Column(
        children: [
          SvgPicture.asset(
            // isFirstTime && widget.showcaseKey != null && widget.showcaseKey == bottomNavKey3|| widget.showcaseKey == bottomNavKey2
            //     ? AppList.bottomBarItems[widget.index].unselectedIcon
            //     :
            isSelected
                ? AppList.bottomBarItems[widget.index].unselectedIcon
                : AppList.bottomBarItems[widget.index].selectedIcon,
            height: height * 0.03,
            placeholderBuilder: (context) => SizedBox(
              height: height * 0.02,
              width: height * 0.02,
              child: const CircularProgressIndicator(),
            ),
          ),
          SizedBox(height: height * 0.004),
          Text(
            AppList.bottomBarItems[widget.index].title,
            style: theme.textTheme.labelMedium?.copyWith(
              fontSize: width * 0.031,
              fontWeight: FontWeight.w400,
              color: isFirstTime && widget.showcaseKey != null
                  ? AppColor.white
                  : isSelected
                      ? AppColor.white
                      : AppColor.grey,
            ),
          ),
          // if (isSelected)
          //   Container(
          //     width: width * 0.15,
          //     height: 3,
          //     color: AppColor.white,
          //   ),
        ],
      );

      // isFirstTime && widget.
      return InkWell(
          onTap: () {
            controller.onItemTapped(widget.index);
            controller.setActiveShowcaseKey(widget.showcaseKey);
          },
          child: isFirstTime && widget.showcaseKey != null
              ? Showcase(
                  key: widget.showcaseKey!,
                  description: AppList.bottomBarItems[widget.index].description,
                  overlayColor: AppColor.black,
                  overlayOpacity: 0.35,
                  targetPadding: EdgeInsets.zero,
                  tooltipBackgroundColor: AppColor.borderColor,
                  textColor: Colors.white,
                  disableBarrierInteraction: true,
                  tooltipActionConfig: TooltipActionConfig(
                    alignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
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
                      onTap: () {
                        ShowCaseWidget.of(context)
                            ?.hideFloatingActionWidgetForKeys([]);

                        if (widget.showcaseKey == bottomNavKey1) {
                          // Move from bottomNavKey1 to bottomNavKey2
                          controller.setActiveShowcaseKey(bottomNavKey2);

                          Future.delayed(Duration(milliseconds: 300), () {
                            ShowCaseWidget.of(context)?.next();
                          });
                        } else if (widget.showcaseKey == bottomNavKey2) {
                          // Move from bottomNavKey2 to bottomNavKey3
                          controller.setActiveShowcaseKey(bottomNavKey3);

                          Future.delayed(Duration(milliseconds: 300), () {
                            ShowCaseWidget.of(context)?.next();
                          });
                        } else if (widget.showcaseKey == bottomNavKey3) {
                          // Last step: Disable showcase & update storage
                          deviceStorage.write("isFirstTime", false);

                          setState(() {
                            isFirstTime = false;
                            controller.setActiveShowcaseKey(null);
                          });

                          ShowCaseWidget.of(context)?.next();
                        }
                      },

                      // Disable action for other keys
                      type: TooltipDefaultActionType.next,

                      backgroundColor: AppColor.gold,
                      textStyle: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColor.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                  child: itemContent,
                )
              : itemContent);
    });

    // Obx(() => itemContent);
  }
}
