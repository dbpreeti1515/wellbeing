  import 'package:cloud_firestore/cloud_firestore.dart';
  import 'package:financial_wellbeing/data/repositories/auth/auth_repository.dart';
  import 'package:get/get.dart';

  import '../../../core/components/snackbar/app_snackbar.dart';
import '../../../data/models/mortgageModel.dart';
import '../../../data/models/user_modal.dart';
  import '../../../data/repositories/auth/user_repository.dart';

  class HomeScreenController extends GetxController {
    static HomeScreenController get instance=> Get.find();
    var currentAssessment = ''.obs;
    RxBool isLoading = false.obs;
    final userRepository = Get.put(UserRepository());
    var hasEquityForm = false.obs; // Observable for Equity Form presence

    final FirebaseFirestore _db = FirebaseFirestore.instance;
    UserModal user = UserModal.empty();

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
        user = await userRepository.fetchUserDetails();

        // Check if Equity Form is present
        hasEquityForm.value = user.equityForm != null && user.equityForm!.isNotEmpty;

        print('User email: ${user.userImage}');
        print('User Equity Form: ${user.equityForm}');
        print('Equity Form presence: ${hasEquityForm.value}');
      } catch (e) {
        print("Error fetching user record: $e");
      } finally {
        isLoading.value = false;
      }
    }


  }