import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/components/snackbar/app_snackbar.dart';
import '../../../data/models/mortgageModel.dart';
import '../../mortgage_form/controllers/mortgage_form_controller.dart';

class EquityController extends GetxController {
  var isEstimateEnabled = false.obs;
  var isConsentGiven = false.obs;
  var isLoading = false.obs;
  final morgageController = MortgageFormController.instance;
  final formKey = GlobalKey<FormState>();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // TextEditingController for each field
  final totalPropertiesValueController = TextEditingController();
  final totalOtherAssetsValueController = TextEditingController();
  final employmentStatusController = TextEditingController();
  final creditScoreController = TextEditingController();
  final annualHouseholdIncomeController = TextEditingController();
  final homeValueController = TextEditingController();
  RxString yesorno = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadEquityData();
    // Initialize controllers or other logic if needed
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
      if (!isEstimateEnabled.value && !isConsentGiven.value) {
        isLoading.value = false; // Remove Loader
        AppSnackBar.showError(
          context,
          title: "Accept Privacy Policy & Terms of Use",
        );
        return;
      }

      // Populate EquityModel with form data
      EquityModel model = EquityModel();
      model.FormType = "Equity Form";
      model.propertyValue = int.tryParse(totalPropertiesValueController.text);
      model.assetValue = int.tryParse(totalOtherAssetsValueController.text);
      model.currentlyEmployed = employmentStatusController.text == 'Yes';
      model.creditScore = double.tryParse(creditScoreController.text);
      model.reportedAnnualHousehold = int.tryParse(annualHouseholdIncomeController.text);
      model.approximateHomeValue = int.tryParse(homeValueController.text);
      // model.isRequired = isEstimateEnabled.value;


      // Convert model to a map for Firestore
      final data = model.toJson();
      data['createdAt'] = DateTime.now(); // Add server timestamp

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

      // Clear form fields



      clearFormFields();



      // await morgageController.saveMortgageData(model);


      // Show Success Message
      AppSnackBar.showSuccess(context, title: "Form submitted successfully");




    } catch (e) {
      print("Error submitting form: $e");
      AppSnackBar.showError(context, title: "Error submitting form");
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

        // Populate controllers
        totalPropertiesValueController.text = model.propertyValue?.toString() ?? '';
        totalOtherAssetsValueController.text = model.assetValue?.toString() ?? '';
        employmentStatusController.text = model.currentlyEmployed == true ? 'Yes' : 'No';
        creditScoreController.text = model.creditScore?.toString() ?? '';
        annualHouseholdIncomeController.text = model.reportedAnnualHousehold?.toString() ?? '';
        homeValueController.text = model.approximateHomeValue?.toString() ?? '';
        isEstimateEnabled.value = model.isRequired ?? false;

        print("Equity data loaded successfully.");
      } else {
        print("No equity data found");
      }
    } catch (e) {
      print("Error loading equity data: $e");
      AppSnackBar.showError(Get.context!, title: "Error loading equity data");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    // Dispose of controllers to prevent memory leaks
    totalPropertiesValueController.dispose();
    totalOtherAssetsValueController.dispose();
    employmentStatusController.dispose();
    creditScoreController.dispose();
    annualHouseholdIncomeController.dispose();
    homeValueController.dispose();
    super.onClose();
  }

  void clearFormFields() {
    // Equity-related fields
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
}
