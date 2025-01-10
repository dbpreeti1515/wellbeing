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
    // Initialize controllers or other logic if needed
  }


  void onSubmitted(BuildContext context,String? formid) async{
    try {
// Start Loading
      isLoading.value = true;

// Check Internet connectivity
//       final isConnected = await NetworkManager.instance.isConnected();
//       if (!isConnected) {
//         AppSnackBar.showNoInternetSnackbar(context);
// // Remove Loader
//         isLoading.value = false;
//         return;
//       }

// Form Validation
      if (!formKey.currentState!.validate()) {
// Remove Loader
        isLoading.value = false;
        return;
      }

// Privacy Policy Check
      if (!isEstimateEnabled.value && !isConsentGiven.value) {
// Remove Loader
        isLoading.value = false;
        AppSnackBar.showError(
          context,
            title: "Accept Privacy Policy & Terms of Use");

        return;
      }
      MortgageModel model = MortgageModel();
      model.propertyValue = int.tryParse(totalPropertiesValueController.text);
            model.assetValue = int.tryParse(totalOtherAssetsValueController.text);
            model.currentlyEmployed =
                employmentStatusController.text== 'Yes' ? true : false;
            model.creditScore = double.tryParse(creditScoreController.text);
            model.reportedAnnualHouseHold =
            int.tryParse(annualHouseholdIncomeController.text);
            model.appoximateHomeValue = int.tryParse(homeValueController.text);
            model.isRequired == 'Yes' ? true : false;


       await morgageController.saveMortgageData(model,formid,context);
      clearFormFields();


      // await morgageController.saveMortgageData(model);


      // clearFormFields();
// Show Success Message
      AppSnackBar.showSuccess(context, title: "Form submitted successfully",);
    } catch (e) {
      print("Error submitting form: $e");
    } finally {
// Remove Loader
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
