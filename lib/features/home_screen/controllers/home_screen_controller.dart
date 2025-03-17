  import 'package:cloud_firestore/cloud_firestore.dart';
  import 'package:financial_wellbeing/data/repositories/auth/auth_repository.dart';
import 'package:flutter/cupertino.dart';
  import 'package:get/get.dart';
import 'package:showcaseview/showcaseview.dart';

  import '../../../core/components/snackbar/app_snackbar.dart';
import '../../../core/constant/app_images.dart';
import '../../../core/constant/app_text.dart';
import '../../../data/models/mortgageModel.dart';
import '../../../data/models/user_modal.dart';
  import '../../../data/repositories/auth/user_repository.dart';

  class HomeScreenController extends GetxController {
    static HomeScreenController get instance=> Get.find();
    var currentAssessment = ''.obs;
    RxBool isLoading = false.obs;
    Rx<UserModal> user = UserModal.empty().obs;
    final userRepository = Get.put(UserRepository());
    var hasEquityForm = false.obs; // Observable for Equity Form presence
    RxBool isProfileImageLoading = false.obs;
    final FirebaseFirestore _db = FirebaseFirestore.instance;

    List<DrawerImageTextModel> drawerList = <DrawerImageTextModel>[
      DrawerImageTextModel(title: AppText.uploaddoc, image: AppImage.uploadLogo),
      DrawerImageTextModel(title: AppText.financialeducation, image: AppImage.financial2Logo),
      DrawerImageTextModel(title: AppText.chat, image: AppImage.chatLogo),

    ];
    final GlobalKey two = GlobalKey();
    final GlobalKey three = GlobalKey();
    final GlobalKey four = GlobalKey();

    RxString aiShowcase = "AI powered Assessments".obs;// var assessmentScore = 785.obs;

    var assessmentScore = <Map<String, int>>[
      {"data1": 0},
      {"data1": 0},
      {"data1":0},
      {"data1": 0},

    ].obs;
    var isPopupVisible = false.obs;

    void togglePopupVisibility() {
      isPopupVisible.value = !isPopupVisible.value;
    }

    void hidePopup() {
      isPopupVisible.value = false;
    }
    void onInit() async {

      print("Home Screen Controller called ");




      await fetchUserRecord();
      // await fetchUserAssessment();
      super.onInit();
    }

    Future<void> fetchUserRecord() async {
      try {
        isLoading.value = true;
        final user = await userRepository.fetchUserDetails();
        this.user(user);
        print("home screen user ${user.id} and ${user.firstName} and ${user.email}");


        // Check if Equity Form is present
        hasEquityForm.value = user.equityForm != null && user.equityForm!.isNotEmpty;


      } catch (e) {
        print("Error fetching user record: $e");
      } finally {
        isLoading.value = false;
      }
    }


  }
  class DrawerImageTextModel{
    final String title;
    final String image;
    DrawerImageTextModel({required this.title,required this.image});
  }