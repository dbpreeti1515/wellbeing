  import 'package:cloud_firestore/cloud_firestore.dart';
  import 'package:financial_wellbeing/data/repositories/auth/auth_repository.dart';
  import 'package:get/get.dart';

  import '../../../data/models/user_modal.dart';
  import '../../../data/repositories/auth/user_repository.dart';

  class HomeScreenController extends GetxController {
    var currentAssessment = ''.obs;
    RxBool isLoading = false.obs;
    final userRepository = Get.put(UserRepository());
    Rx<UserModal> user = UserModal.empty().obs;
    final FirebaseFirestore _db = FirebaseFirestore.instance;

    // var assessmentScore = 785.obs;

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
      await fetchUserRecord();
      // await fetchUserAssessment();
      super.onInit();
    }

    Future<void> fetchUserRecord() async {
      try {
        isLoading.value = true;
        final fetchedUser = await userRepository.fetchUserDetails();
        user(fetchedUser);

        // Only update userImageUrl if it's different to avoid reloading the image unnecessarily
      print(
        'this user ${fetchedUser.email}'
      );  print(
        'this user ${fetchedUser.forms}'
      );

        isLoading.value = false;
      } catch (e) {
        print(e.toString());
        user(UserModal.empty());
      } finally {
        isLoading.value = false;
      }
    }


  }