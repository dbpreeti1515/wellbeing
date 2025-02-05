import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../core/components/snackbar/app_snackbar.dart';
import '../../../core/routes/route_constant.dart';
import '../../../data/models/mortgageModel.dart';
import '../../mortgage_form/controllers/mortgage_form_controller.dart';

class EquityController extends GetxController {
  var isEstimateEnabled = false.obs;
  var isConsentGiven = false.obs;
  var isLoading = false.obs;
  int totalEquity = 0;
  final morgageController = MortgageFormController.instance;
  final formKey = GlobalKey<FormState>();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // TextEditingController for each field
  final totalPropertiesValueController = TextEditingController();
  final totalOtherAssetsValueController = TextEditingController();
  final totalMortagagesValueController = TextEditingController();
  final employmentStatusController = TextEditingController();
  final creditScoreController = TextEditingController();
  final annualHouseholdIncomeController = TextEditingController();
  final homeValueController = TextEditingController();
  RxString yesorno = ''.obs;
  String? currentUserId;
  final FirebaseAuth _auth = FirebaseAuth.instance; // Firebase Auth instance

  @override
  void onInit() {
    super.onInit();
    loadEquityData();
    fetchCurrentUser(); // Fetch current user ID during initialization

    // Initialize controllers or other logic if needed
  }

  Future<void> fetchCurrentUser() async {
    currentUserId = _auth.currentUser?.uid;
    print("Current User ID: $currentUserId");
    if (currentUserId == null) {
      // AppSnackBar.showError(Get.context!, title: "User not logged in");
    }
  }
  void onSubmitted(BuildContext context, String? formid) async {
    try {
      // Start Loading
      isLoading.value = true;

      // Form Validation
      if (!formKey.currentState!.validate()) {
        isLoading.value = false; // Remove Loader
        return;
      }

      // Privacy Policy Check
      // if (!isEstimateEnabled.value && !isConsentGiven.value) {
      //   isLoading.value = false; // Remove Loader
      //   AppSnackBar.showSnackbar(
      //     context:
      //     context,
      //     title: "Accept Privacy Policy & Terms of Use",
      //   );
      //   return;
      // }

      // Populate EquityModel with form data
      EquityModel model = EquityModel();
      model.Userid = currentUserId;
      model.FormType = "Equity Form";
      model.mortgageValue = int.tryParse(totalMortagagesValueController.text);
      model.propertyValue = int.tryParse(totalPropertiesValueController.text);
      model.assetValue = int.tryParse(totalOtherAssetsValueController.text);
      model.currentlyEmployed = yesorno.value == 'Yes';
      model.creditScore = double.tryParse(creditScoreController.text);
      model.reportedAnnualHousehold =
          int.tryParse(annualHouseholdIncomeController.text);
      model.approximateHomeValue = int.tryParse(homeValueController.text);

      // Calculate Total Equity
      int totalAssets = (model.propertyValue ?? 0) +
          (model.assetValue ?? 0) +
          (model.reportedAnnualHousehold ?? 0);
      totalEquity = totalAssets - (model.mortgageValue ?? 0);

      // Add Total Equity to model
      model.totalEquityValue = totalEquity;

      // Convert model to a map for Firestore
      final data = model.toJson();
      data['createdAt'] = DateTime.now(); // Add server timestamp
      data['totalEquity'] = totalEquity; // Save calculated equity

      // Reference to the Equity collection
      final equityCollection = _firestore.collection('Equity');

      if (formid != null && formid.isNotEmpty) {
        // Update existing document if formId is provided
        await equityCollection.doc(formid).set(data, SetOptions(merge: true));
        print("${model.FormType} updated successfully. Document ID: $formid");
      } else {
        // Create a new document if formId is not provided
        DocumentReference formRef = await equityCollection.add(data);
        formid = formRef.id; // Set formid to the newly generated document ID
        print("${model.FormType} data saved successfully. Document ID: ${formRef.id}");
      }

      final user = FirebaseAuth.instance.currentUser;

      if (user != null) {
        // Update the user's document with the form details in the `forms` array
        await _firestore.collection('Users').doc(user.uid).update({
          'Equity Form': {
            'formId': formid,
            'createdAt': DateTime.now(), // Add a timestamp for the latest update
            'totalEquity': totalEquity, // Save total equity in the user's document
          },
        });
        print("Form reference added to user's main document. Form ID: $formid");

        // Navigate to the next screen
        //context.pushReplacementNamed(RouteConstants.bottomNavigation);
        GoRouter.of(context).go('/home_screen?index=2');
        // Clear form fields
        clearFormFields();

        // Optional: Show success message
        AppSnackBar.showToast(message: "Form submitted successfully!");
      } else {
        print("No user is logged in. Cannot update user data with form reference.");
      }
    } catch (e) {
      print("Error submitting form: $e");
      AppSnackBar.showSnackbar(context: context, title: "Error submitting form");
    } finally {
      // Remove Loader
      isLoading.value = false;
    }
  }

  Future<void> loadEquityData() async {
    try {
      isLoading.value = true;
      final doc = await _firestore.collection('Equity').doc().get();

      if (doc.exists) {
        // Map data to EquityModel
        EquityModel model = EquityModel.fromJson(doc.data()!);
        print(model.toJson());

        // Populate controllers
        totalEquity = model.totalEquityValue ?? 0;
        totalMortagagesValueController.text = model.mortgageValue?.toString() ?? '';
        totalPropertiesValueController.text = model.propertyValue?.toString() ?? '';
        totalOtherAssetsValueController.text = model.assetValue?.toString() ?? '';
        yesorno.value = model.currentlyEmployed == true ? 'Yes' : 'No';
        creditScoreController.text = model.creditScore?.toString() ?? '';
        annualHouseholdIncomeController.text = model.reportedAnnualHousehold?.toString() ?? '';
        homeValueController.text = model.approximateHomeValue?.toString() ?? '';
        isEstimateEnabled.value = model.isRequired ?? false;

        print("Equity data loaded successfully.model.toJson()");
      } else {
        print("No equity data found");
      }
    } catch (e) {
      print("Error loading equity data: $e");
      AppSnackBar.showToast(message:  "Error loading equity data");
    } finally {
      isLoading.value = false;
    }
  }
  void clearFormFields() {
    // Equity-related fields

    totalMortagagesValueController.clear();
    totalPropertiesValueController.clear();
    totalOtherAssetsValueController.clear();
    employmentStatusController.clear();
    creditScoreController.clear();
    annualHouseholdIncomeController.clear();
    homeValueController.clear();
    isEstimateEnabled.value = false;
    isConsentGiven.value = false;
    print("All form fields and state variables have been cleared.");
  }

  @override
  void onClose() {
    // Dispose of controllers to prevent memory leaks
    totalMortagagesValueController.dispose();
    totalPropertiesValueController.dispose();
    totalOtherAssetsValueController.dispose();
    employmentStatusController.dispose();
    creditScoreController.dispose();
    annualHouseholdIncomeController.dispose();
    homeValueController.dispose();
    super.onClose();
  }




}
