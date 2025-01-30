import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../features/home_screen/views/screen/home_screen.dart';
import '../../../theme/theme_helper.dart';
import '../../constant/app_colors.dart';
import '../../constant/app_list.dart';

class ProgessIndicator extends StatelessWidget {
  const ProgessIndicator({
    super.key,
    required this.assessmentScore,
  });
  final RxInt assessmentScore;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Obx(() => Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              height: height * 0.052,
              width: height * 0.052,
              child: CircularProgressIndicator(
                value: assessmentScore.value <= 0
                    ? 900
                    : assessmentScore.value / 900,
                strokeAlign: 2,
                strokeCap: StrokeCap.round,
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppList.getProgressColor(assessmentScore.value),
                ),
                backgroundColor: AppColor.secondary,
                color: AppColor.secondary,
              ),
            ),
            Text(
              assessmentScore <= 0 ? '!' : assessmentScore.toString(),
              style: theme.textTheme.bodyLarge?.copyWith(
                  fontSize: width * 0.041, fontWeight: FontWeight.bold),
            )
          ],
        ));
  }
}

RxInt progress = 0.obs;

class ProgressController extends GetxController {
  // RxInt to hold progress value
  var shouldAnimate = false.obs; // RxBool to control animation condition

  void startAnimation() {
    if (shouldAnimate.value) {
      progress.value = 900; // Animate from 0 to 900 (you can change this value)
    }
  }

  void setAnimationCondition(bool value) {
    shouldAnimate.value = value; // Set condition for when to animate
  }
}

class ProgressWizard extends StatelessWidget {
  final GlobalKey homeKey2;
  final int index;

  ProgressWizard({
    required this.homeKey2,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProgressController()); // Put the controller
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    // Apply the condition for starting the animation
    if (controller.shouldAnimate.value) {
      controller.startAnimation();
    }

    return Obx(() {
      // Obx to reactively rebuild widget when progress changes
      return Center(
        child: TweenAnimationBuilder<int>(
          tween: IntTween(begin: 0, end: progress.value),
          duration: Duration(seconds: 3), // Fast animation
          builder: (context, value, child) {
            return CustomPaint(
              painter: ProgressPainter(value),
              child: SizedBox(
                height: height * 0.06,
                width: height * 0.06,

                  child: Center(
                    child: Text(
                      "$value",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: Colors.white,
                        fontSize: width * 0.041,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

            );
          },
        ),
      );
    });
  }
}

class ProgressPainter extends CustomPainter {
  final int progress;
  ProgressPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    Paint backgroundPaint = Paint()
      ..color = Colors.grey[300]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0;

    Paint progressPaint = Paint()
      ..color = AppList.getProgressColor(progress)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0
      ..strokeCap = StrokeCap.round;

    double radius = size.width / 2;
    Offset center = Offset(size.width / 2, size.height / 2);

    canvas.drawCircle(center, radius, backgroundPaint);

    double sweepAngle = (progress / 900) * 360 * (3.14159 / 180); // Convert to radians

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -90 * (3.14159 / 180), // Start from top
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}



// class ProgressWizard extends StatefulWidget {
//   final GlobalKey homeKey2;
//   final int index;
//
//
//   ProgressWizard({
//     required this.homeKey2,
//     required this.index,
//
//   });
//
//   @override
//   _ProgressWizardState createState() => _ProgressWizardState();
// }
//
// class _ProgressWizardState extends State<ProgressWizard> {
//   int _progress = 0;
//   bool _shouldAnimate = false;
//
//   @override
//   void initState() {
//     super.initState();
//
//     // Apply the condition before starting the animation
//     _shouldAnimate =
//         (widget.homeKey2 == widget.key || widget.index == 1);
//
//     if (_shouldAnimate) {
//       _startAnimation();
//     }
//
//     log("ProgressWizard initialized! $_shouldAnimate , $_progress , ${widget.homeKey2 == homeKey2 }, ${widget.index }");
//   }
//
//   void _startAnimation() {
//     Future.delayed(Duration(milliseconds: 400), () {
//       setState(() {
//         _progress = 900; // Animate from 0 to 1000
//       });
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     return Center(
//       child: TweenAnimationBuilder<int>(
//         tween: IntTween(begin: 0, end: _progress),
//         duration: Duration(seconds: 3), // Fast animation
//         builder: (context, value, child) {
//           return CustomPaint(
//             painter: ProgressPainter(value),
//             child: SizedBox(
//               height: height * 0.06,
//               width: height * 0.06,
//               child: Center(
//                 child: Padding(
//                   padding: const EdgeInsets.all(5.0),
//                   child: Text(
//                     "$value",
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                       fontSize: width * 0.036,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
//
//
// class ProgressPainter extends CustomPainter {
//   final int progress;
//   ProgressPainter(this.progress);
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     Paint backgroundPaint = Paint()
//       ..color = Colors.grey[300]!
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 4.0;
//
//     Paint progressPaint = Paint()
//       ..color = AppList.getProgressColor(progress)
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 4.0
//       ..strokeCap = StrokeCap.round;
//
//     double radius = size.width / 2;
//     Offset center = Offset(size.width / 2, size.height / 2);
//
//     canvas.drawCircle(center, radius, backgroundPaint);
//
//     double sweepAngle = (progress / 900) * 360 * (3.14159 / 180);
//
//     canvas.drawArc(
//       Rect.fromCircle(center: center, radius: radius),
//       -90 * (3.14159 / 180),
//       sweepAngle,
//       false,
//       progressPaint,
//     );
//   }
//
//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// }




