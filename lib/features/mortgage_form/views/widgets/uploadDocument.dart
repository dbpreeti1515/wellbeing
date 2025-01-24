
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_svg.dart';

class UploadDocument extends StatelessWidget {
  const UploadDocument({
    super.key,
    required this.docText,
    required this.filePath,
    this.onTap,
    required this.onClear,
  });
  final String docText;
  final GestureTapCallback? onTap;
  //---------var to display file path---------
  final RxString filePath;
  final VoidCallback onClear; // To handle file removal
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Obx(() {
          return InkWell(
            onTap: filePath.isEmpty
                ? onTap
                : null, // Disable picking if a file is selected
            child: Container(
              margin: EdgeInsets.symmetric(
                  horizontal: width * 0.03, vertical: height * 0.010),
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColor.gradiantColor1,
                    AppColor.gradiantColor2,
                    AppColor.gradiantColor3,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.secondary,
                  borderRadius: BorderRadius.circular(30),
                ),
                height: height * 0.135,
                width: width,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    if (filePath.isEmpty)
                      SvgPicture.asset(
                        AppSvg.document,
                      ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: SizedBox(
                            width: width * 0.6,
                            child: Text(
                              filePath.isNotEmpty
                                  ? filePath
                                  .split('/')
                                  .last // Display only the file name
                                  : docText,
                              maxLines: 2,
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                              style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: AppColor.lightGrey,
                                fontSize: width * 0.035,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        // Show clear icon if a file is selected
                        if (filePath.isNotEmpty)
                          IconButton(
                            icon: const Icon(Icons.cancel, color: Colors.grey),
                            onPressed: onClear,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}