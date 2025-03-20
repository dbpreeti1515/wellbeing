import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../theme/theme_helper.dart';
import '../../constant/app_colors.dart';
import '../../constant/app_list.dart';

class CustomDatePicker extends StatelessWidget {
  final Function(DateTime) onDateSelected;

  CustomDatePicker({
    super.key,
    required this.onDateSelected,
    required this.selectedMonthIndex,
    required this.selectedDayIndex,
    required this.selectedYearIndex, required this.selectedDate,
  });
  final RxInt selectedMonthIndex;
  final RxInt selectedDayIndex;
  final RxInt selectedYearIndex;
  final DateTime  selectedDate;



  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;
    var pickerWidth = width * 0.28;
    var pickerHeight = height * 0.1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildPickerContainer(
              width: pickerWidth,
              height: pickerHeight,
              items: AppList.months,
              selectedIndex: selectedMonthIndex,
              onSelectedItemChanged: (index) {
                selectedMonthIndex.value = index;
                onDateSelected(selectedDate);
              },
            ),
            _buildPickerContainer(
                width: pickerWidth,
              height: pickerHeight,
              items: AppList.days,
              selectedIndex: selectedDayIndex,
              onSelectedItemChanged: (index) {
                selectedDayIndex.value = index;
                onDateSelected(selectedDate);
              },
            ),
            _buildPickerContainer(
              width: pickerWidth,
              height: pickerHeight,
              items: AppList.years,
              selectedIndex: selectedYearIndex,
              onSelectedItemChanged: (index) {
                selectedYearIndex.value = index;
                onDateSelected(selectedDate);
              },
            ),
          ],
        ),
        SizedBox(height: 10),
        // Display the error message
      ],
    );
  }

  Widget _buildPickerContainer({
    required double width,
    required double height,
    required List<String> items,
    required RxInt selectedIndex,
    required ValueChanged<int> onSelectedItemChanged,
  }) {
    return Obx(
      () => Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: AppColor.primary,
        ),
        child: CupertinoPicker(
          scrollController:
              FixedExtentScrollController(initialItem: selectedIndex.value),
          itemExtent: 35,
          onSelectedItemChanged: onSelectedItemChanged,
          magnification: 1.2,
          useMagnifier: true,
          backgroundColor: AppColor.secondary,
          children: items
              .map((item) => Center(
                    child: Text(
                      item,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: 14,

                      ),
                    ),
                  ))
              .toList(),
        ),
      ),

    );
  }
}
