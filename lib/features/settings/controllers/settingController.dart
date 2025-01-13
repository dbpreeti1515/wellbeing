import 'package:get/get.dart';

class SettingController extends GetxController{
  static SettingController get instance =>Get.find();
  RxBool isLoading = false.obs;
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  void updateUserProfile(){
     onInit();
  }
}