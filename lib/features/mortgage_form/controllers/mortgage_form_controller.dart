import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../core/components/dropdown/customDropdown.dart';
import '../../../core/components/snackbar/app_snackbar.dart';
import '../../../core/network/network_manager.dart';
import '../../../data/models/mortgageModel.dart';
import '../../sign_up/views/widgets/textfeild.dart';

class MortgageFormController extends GetxController {
  static MortgageFormController get instance => Get.find();
  var formid = ''.obs; // Observable for formid

  // void clearFormId() {
  //   formid.value = ''; // Clear the formid
  //   print("Form ID cleared");
  // }
  // @override
  // void onClose() {
  //   clearFormId();
  //   clearFormFields();// Ensure the formid is cleared on close
  //   super.onClose();
  // }
  var isEstimateEnabled = false.obs;
  var isConsentGiven = false.obs;
// Text controllers for fields
  final TextEditingController mortgageNameController = TextEditingController();
  final TextEditingController institutionController = TextEditingController();
  final TextEditingController remainingBalanceController =
      TextEditingController();
  final TextEditingController insurancePremiumController =
      TextEditingController();
  final TextEditingController interestRateController = TextEditingController();
  final TextEditingController breakFeesController = TextEditingController();
  final TextEditingController creditScoreController = TextEditingController();
  final TextEditingController annualIncomeController = TextEditingController();
  final TextEditingController homeValueController = TextEditingController();
  final TextEditingController selectedTermMonth = TextEditingController();
  final TextEditingController selectedTermYear = TextEditingController();

  final TextEditingController selectedPeriodMonth = TextEditingController();
  final TextEditingController selectedPeriodYear = TextEditingController();

//credit
  final TextEditingController programNameController = TextEditingController();
  final TextEditingController creditLimitController = TextEditingController();
  final TextEditingController annualFeesController = TextEditingController();
  final TextEditingController pointSpentController = TextEditingController();
  final TextEditingController pointEarnedController = TextEditingController();
  final TextEditingController otherRewardController = TextEditingController();

  final RxString isCurrentlyEmployed = ''.obs;
  RxString isOpenOrClosed = ''.obs;
  final RxString isFixedVariable = ''.obs;
  final RxString isInsuranceRequired = ''.obs;
  final RxString travelPoints = ''.obs;
  var isLoading = false.obs;
  final formKey = GlobalKey<FormState>();

  var selectedRating = 0.obs; // Default rating

  void updateRating(int index) {
    selectedRating.value = index; // Update the rating
  }

  var uploadDoc = ''.obs;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  var isPopupVisible = false.obs;

  void togglePopupVisibility() {
    isPopupVisible.value = !isPopupVisible.value;
  }

  void hidePopup() {
    isPopupVisible.value = false;
  }

  void initializeForm(String formType) {
    if (formType == 'Loan Assessment' || formType == 'Auto Loan Assessment') {
      mortgageNameController.text = '';
      institutionController.text = '';
      remainingBalanceController.text = '';
      isOpenOrClosed.value = '';
      selectedTermYear.text = '';
      selectedTermMonth.text = '';
      isFixedVariable.value = '';
      interestRateController.text = '';
      selectedPeriodYear.text = '';
      selectedPeriodMonth.text = '';
      breakFeesController.text = '';
      creditScoreController.text = '';
      annualIncomeController.text = '';

      return;
    }

    switch (formType) {
      case 'Mortgage Assessment':
        mortgageNameController.text = '';
        institutionController.text = '';
        remainingBalanceController.text = '';
        isOpenOrClosed.value = '';
        selectedTermYear.text = '';
        selectedTermMonth.text = '';
        isFixedVariable.value = '';
        isInsuranceRequired.value = '';
        insurancePremiumController.text = '';
        interestRateController.text = '';
        selectedPeriodYear.text = '';
        selectedPeriodMonth.text = '';
        breakFeesController.text = '';
        isCurrentlyEmployed.value = '';
        creditScoreController.text = '';
        annualIncomeController.text = '';
        homeValueController.text = '';
        break;

      case 'Credit card Assessment':
        mortgageNameController.text = '';
        institutionController.text = '';
        programNameController.text = '';
        creditScoreController.text = '';
        remainingBalanceController.text = '';
        selectedTermYear.text = '';
        selectedTermMonth.text = '';
        annualFeesController.text = '';
        interestRateController.text = '';
        pointEarnedController.text = '';
        isCurrentlyEmployed.value = '';
        pointSpentController.text = '';
        break;
    }
  }

  Future<void> pickDocument(String section) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );
    if (result != null && result.files.single.path != null) {
      String selectedFile = result.files.single.path!;
      if (section == 'Upload Documents') {
        uploadDoc.value = selectedFile;
      }

      print("sucess , doc upload");
    } else {
      Get.snackbar("Error", "No document selected");
    }
  }

  void clearFile(String section) {
    if (section == 'Upload Documents') {
      uploadDoc.value = '';
    }
    print("clear");
  }

  void submitForm(String formType, BuildContext context,formid) async {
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
             title:
             "Accept Privacy Policy & Terms of Use",);

        return;
      }
      MortgageModel model = MortgageModel();

      if (formType == 'Loan Assessment' || formType == 'Auto Loan Assessment') {
        model.name = mortgageNameController.text;
        model.FormType = formType.toString();

        model.institution = institutionController.text;
        model.remainingBalance =
            double.tryParse(remainingBalanceController.text);
        model.isOpen = isOpenOrClosed == 'Open' ? true : false;
        model.remainingTerm =
            "${selectedTermMonth.text}/${selectedTermYear.text}";
        model.isFixed = isFixedVariable.value == 'Fixed' ? true : false;

        model.interestRate = int.tryParse(interestRateController.text);
        model.remaingAmortizationPeriod =
            "${selectedPeriodMonth.text}/${selectedPeriodYear.text}";
        model.approximateFees = int.tryParse(breakFeesController.text);

        model.creditScore = double.tryParse(creditScoreController.text);
        model.reportedAnnualHouseHold = int.tryParse(annualIncomeController.text);
      } else {
        switch (formType) {
          case 'Mortgage Assessment':
            model.name = mortgageNameController.text;
            model.FormType = formType.toString();
            model.institution = institutionController.text;
            model.remainingBalance =
                double.tryParse(remainingBalanceController.text);
            model.isOpen = isOpenOrClosed == 'Open' ? true : false;
            model.remainingTerm =
                "${selectedTermMonth.text}/${selectedTermYear.text}";
            model.isFixed = isFixedVariable.value == 'Fixed' ? true : false;
            model.isRequired == 'Yes' ? true : false;
            model.insurancePremium =
                double.tryParse(insurancePremiumController.text);
            model.interestRate = int.tryParse(interestRateController.text);
            model.remaingAmortizationPeriod =
                "${selectedPeriodMonth.text}/${selectedPeriodYear.text}";
            model.approximateFees = int.tryParse(breakFeesController.text);
            model.currentlyEmployed =
                isCurrentlyEmployed == 'Yes' ? true : false;
            model.creditScore = double.tryParse(creditScoreController.text);
            model.annualFees = int.tryParse(annualIncomeController.text);
            model.appoximateHomeValue = int.tryParse(homeValueController.text);
            break;

          case 'Credit card Assessment':
            model.FormType = formType.toString();
            model.name = mortgageNameController.text;
            model.institution = institutionController.text;
            model.programName = programNameController.text;

// Use tryParse to avoid exceptions
            model.creditLimit = int.tryParse(creditLimitController.text) ?? 0;
            model.remainingBalance =
                double.tryParse(remainingBalanceController.text) ?? 0.0;

// Proper formatting for remaining term
            model.remainingTerm =
            "${selectedTermMonth.value}+${selectedTermYear.value}";

// Use tryParse with a default value
            model.annualFees = int.tryParse(annualFeesController.text) ?? 0;
            model.interestRate = int.tryParse(interestRateController.text) ?? 0;
            model.pointEarnedSpent = double.tryParse(pointEarnedController.text) ?? 0.0;

// Retain other fields as they are
            model.travelPoint = travelPoints.value;
            model.prestige = selectedRating.value;
            model.otherRecord = otherRewardController.text;

            break;

          default:
            print("Unknown form type.");
            return;
        }
      }


      await saveMortgageData(model,formid);

      // clearFormFields();
// Show Success Message
//       AppSnackBar.showSuccess(
//           title: 'Form Submitted',
//           message: 'Your mortgage form has been successfully submitted!'
//       );

    } catch (e) {
      print("Error submitting form: $e");
    } finally {
      clearFormFields();
// Remove Loader
//       isLoading.value = false;
    }
  }




  Future<void> saveMortgageData(MortgageModel model, String? formid) async {

    try {
      isLoading.value = true;

      // Convert model to JSON and add timestamp
      Map<String, dynamic> data = model.toJson();
      data['createdAt'] = DateTime.now(); // Add server timestamp

      DocumentReference formRef;

      if (formid != null && formid.isNotEmpty) {
        // If formid is provided, update the existing document
        await _firestore.collection('Assessments').doc(formid).update(data);
        formRef = _firestore.collection('Assessments').doc(formid); // Use the provided formid to get the reference
        print("${model.FormType} updated successfully. Document ID: $formid");
      } else {
        // If formid is null or empty, create a new document
        formRef = await _firestore.collection('Assessments').add(data);
        print("${model.FormType} data saved successfully. Document ID: ${formRef.id}");
      }

      // Get the current user's UID
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        // Update the user's document with the form details in the `forms` array
        await _firestore.collection('Users').doc(user.uid).update({
          'forms': FieldValue.arrayUnion([
            {
              'formId': formRef.id,
              'createdAt': DateTime.now(), // Add timestamp here too
            }
          ]),
        });
        print("Form reference added to user's main document.");


        // Optional: Show success message if needed
        // AppSnackBar.showSuccess(
        //   message: 'Your mortgage form has been successfully submitted!',
        // );


      } else {
        print("No user is logged in. Cannot update user data with form reference.");
      }

    } catch (e) {
      print("Error saving mortgage data: $e");
    } finally {
      isLoading.value = false; // Ensure loading state is reset after operation
    }
  }

  // void clearFormFields() {
  //   // Mortgage-related fields
  //   mortgageNameController.clear();
  //   institutionController.clear();
  //   remainingBalanceController.clear();
  //   insurancePremiumController.clear();
  //   interestRateController.clear();
  //   breakFeesController.clear();
  //   creditScoreController.clear();
  //   annualIncomeController.clear();
  //   homeValueController.clear();
  //   selectedTermMonth.clear();
  //   selectedTermYear.clear();
  //   selectedPeriodMonth.clear();
  //   selectedPeriodYear.clear();
  //
  //   // Credit-related fields
  //   programNameController.clear();
  //   creditLimitController.clear();
  //   annualFeesController.clear();
  //   pointSpentController.clear();
  //   pointEarnedController.clear();
  //   otherRewardController.clear();
  //
  //   // Reset dropdown and observable fields
  //   isCurrentlyEmployed.value = '';
  //   isOpenOrClosed.value = '';
  //   isFixedVariable.value = '';
  //   isInsuranceRequired.value = '';
  //   travelPoints.value = '';
  //   selectedRating.value = 0; // Reset rating to default
  //   uploadDoc.value = ''; // Clear uploaded document path
  //
  //   // Optional: Reset other state variables if needed
  //   isEstimateEnabled.value = false;
  //   isConsentGiven.value = false;
  //   isPopupVisible.value = false;
  //
  //   print("All form fields have been cleared.");
  // }
  //
  // @override
  // void dispose() {
  //   mortgageNameController.dispose();
  //   institutionController.dispose();
  //   remainingBalanceController.dispose();
  //   insurancePremiumController.dispose();
  //   interestRateController.dispose();
  //   breakFeesController.dispose();
  //   creditScoreController.dispose();
  //   annualIncomeController.dispose();
  //   homeValueController.dispose();
  //
  //   super.dispose();
  // }
// Clear all fields
  void clearFormFields() {
    // Mortgage-related fields
    mortgageNameController.clear();
    institutionController.clear();
    remainingBalanceController.clear();
    insurancePremiumController.clear();
    interestRateController.clear();
    breakFeesController.clear();
    creditScoreController.clear();
    annualIncomeController.clear();
    homeValueController.clear();
    selectedTermMonth.clear();
    selectedTermYear.clear();
    selectedPeriodMonth.clear();
    selectedPeriodYear.clear();

    // Credit-related fields
    programNameController.clear();
    creditLimitController.clear();
    annualFeesController.clear();
    pointSpentController.clear();
    pointEarnedController.clear();
    otherRewardController.clear();

    // Reset observables
    isCurrentlyEmployed.value = '';
    isOpenOrClosed.value = '';
    isFixedVariable.value = '';
    isInsuranceRequired.value = '';
    travelPoints.value = '';
    selectedRating.value = 0; // Reset rating
    uploadDoc.value = ''; // Clear uploaded document path
    isEstimateEnabled.value = false;
    isConsentGiven.value = false;
    isPopupVisible.value = false;

    print("All form fields and state variables have been cleared.");
  }

  // Clear form ID
  void clearFormId() {
    formid.value = '';
    print("Form ID cleared.");
  }

  @override
  void onClose() {
    clearFormFields(); // Clear fields
    clearFormId(); // Clear form ID
    super.onClose();
  }

  @override
  void dispose() {
    // Dispose text controllers
    mortgageNameController.dispose();
    institutionController.dispose();
    remainingBalanceController.dispose();
    insurancePremiumController.dispose();
    interestRateController.dispose();
    breakFeesController.dispose();
    creditScoreController.dispose();
    annualIncomeController.dispose();
    homeValueController.dispose();
    selectedTermMonth.dispose();
    selectedTermYear.dispose();
    selectedPeriodMonth.dispose();
    selectedPeriodYear.dispose();
    programNameController.dispose();
    creditLimitController.dispose();
    annualFeesController.dispose();
    pointSpentController.dispose();
    pointEarnedController.dispose();
    otherRewardController.dispose();
    super.dispose();
  }
}
