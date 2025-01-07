import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../core/components/dropdown/customDropdown.dart';
import '../../../core/components/snackbar/app_snackbar.dart';
import '../../../core/network/network_manager.dart';
import '../../../data/models/mortgageModel.dart';
import '../../sign_up/views/widgets/textfeild.dart';

class MortgageFormController extends GetxController {
  static MortgageFormController get instance => Get.find();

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

  void submitForm(String formType, BuildContext context) async {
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
        model.annualFees = int.tryParse(annualIncomeController.text);
      } else {
        switch (formType) {
          case 'Mortgage Assessment':
            model.name = mortgageNameController.text;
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
            model.name = mortgageNameController.text;
            model.institution = institutionController.text;
            model.programName = programNameController.text;
            model.creditLimit = int.tryParse(creditLimitController.text);
            model.remainingBalance =
                double.parse(remainingBalanceController.text);

            model.remainingTerm =
                "${selectedTermMonth.value}+${selectedTermYear.value}";
            model.annualFees = int.parse(annualFeesController.text);
            model.interestRate = int.tryParse(interestRateController.text);
            model.pointEarnedSpent = double.parse(pointEarnedController.text);
            model.travelPoint = travelPoints.value;
            model.prestige = selectedRating.value;
            model.otherRecord = otherRewardController.text;

            break;

          default:
            print("Unknown form type.");
            return;
        }
      }

      await saveMortgageData(model);

      // clearFormFields();
// Show Success Message
      AppSnackBar.showSuccess(title: "Form submitted successfully", context);
    } catch (e) {
      print("Error submitting form: $e");
    } finally {
// Remove Loader
      isLoading.value = false;
    }
  }

  Future<void> saveMortgageData(MortgageModel model) async {
    try {
      Map<String, dynamic> data = model.toJson();
      await _firestore.collection('Assessments').add(data);
      print("Mortgage data saved successfully.");
    } catch (e) {
      print("Error saving mortgage data: $e");
    }
  }

  void clearFormFields() {
    mortgageNameController.clear();
    institutionController.clear();
    remainingBalanceController.clear();
    insurancePremiumController.clear();
    interestRateController.clear();
    breakFeesController.clear();
    creditScoreController.clear();
    annualIncomeController.clear();
    homeValueController.clear();
  }

  @override
  void dispose() {
    mortgageNameController.dispose();
    institutionController.dispose();
    remainingBalanceController.dispose();
    insurancePremiumController.dispose();
    interestRateController.dispose();
    breakFeesController.dispose();
    creditScoreController.dispose();
    annualIncomeController.dispose();
    homeValueController.dispose();
    super.dispose();
  }
}
