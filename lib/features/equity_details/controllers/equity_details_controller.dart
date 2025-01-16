import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:financial_wellbeing/core/components/snackbar/app_snackbar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../data/models/mortgageModel.dart';

class EquityDetailsController extends GetxController {
  RxBool isEquityAvailable = false.obs;
  RxBool isLoading = false.obs;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Observable fields for UI binding
  RxString formType = ''.obs;
  RxInt propertyValue = 0.obs;
  RxInt assetValue = 0.obs;
  RxBool currentlyEmployed = false.obs;
  RxDouble creditScore = 0.0.obs;
  RxInt reportedAnnualHousehold = 0.obs;
  RxInt totalMortagagesValue = 0.obs;
  RxInt totalEquityValue = 0.obs;
  RxInt approximateHomeValue = 0.obs;
  RxBool isRequired = false.obs;
  String? currentUserId;
  final FirebaseAuth _auth = FirebaseAuth.instance; // Firebase Auth instance

// Variable to store the form ID
  String formId = '';

  @override
  void onInit() {
    super.onInit();
    fetchCurrentUser(); // Fetch current user ID during initialization
    fetchEquityData(); // Fetch data when the controller is initialized
  }

  Future<void> fetchCurrentUser() async {
    currentUserId = _auth.currentUser?.uid;
    print("Current User ID: $currentUserId");
    if (currentUserId == null) {
      // AppSnackBar.showError(Get.context!, title: "User not logged in");
    }
  }

  Future<void> fetchEquityData() async {
    try {
      isLoading.value = true;

      // Query the Equity collection and get the first document
      final querySnapshot = await _firestore
          .collection('Equity')
          .where('Userid', isEqualTo: currentUserId)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        // Get the first document
        final doc = querySnapshot.docs.first;
        formId = doc.id;
        // Convert Firestore document to EquityModel
        EquityModel model = EquityModel.fromJson(doc.data());

        // Update observable fields
        totalEquityValue.value = model.totalEquityValue ?? 0;
        totalMortagagesValue.value = model.mortgageValue ?? 0;
        formType.value = model.FormType ?? '';
        propertyValue.value = model.propertyValue ?? 0;
        assetValue.value = model.assetValue ?? 0;
        currentlyEmployed.value = model.currentlyEmployed ?? false;
        creditScore.value = model.creditScore ?? 0.0;
        reportedAnnualHousehold.value = model.reportedAnnualHousehold ?? 0;
        approximateHomeValue.value = model.approximateHomeValue ?? 0;
        isRequired.value = model.isRequired ?? false;

        isEquityAvailable.value = true;
        print("Equity data loaded successfully.");
      } else {
        isEquityAvailable.value = false;
        print("No equity data found in the collection.");
      }
    } catch (e) {
      print("Error loading equity data: $e");
      AppSnackBar.showError(Get.context!, title: "Error loading equity data");
    } finally {
      isLoading.value = false;
    }
  }
}
