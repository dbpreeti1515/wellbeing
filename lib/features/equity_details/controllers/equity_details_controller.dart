import 'package:get/get.dart';

class EquityDetailsController extends GetxController {
  RxBool isEquityAvailable = false.obs;

  @override
  void onInit() async {
    super.onInit(); // Call the superclass onInit first

    Future.delayed(const Duration(milliseconds: 2500), () {
      isEquityAvailable.value = true; // Corrected: added a semicolon
    });
  }
}
