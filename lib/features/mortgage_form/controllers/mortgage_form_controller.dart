import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:financial_wellbeing/features/my_product_details/views/my_product_details_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../core/components/dropdown/customDropdown.dart';
import '../../../core/components/snackbar/app_snackbar.dart';
import '../../../core/constant/enum.dart';
import '../../../core/network/network_manager.dart';
import '../../../core/routes/route_constant.dart';
import '../../../data/models/mortgageModel.dart';
import '../../sign_up/views/widgets/textfeild.dart';

class MortgageFormController extends GetxController {
  MortgageFormController();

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
  var isManualGiven = true.obs;
  var wantsToEnterManually = false.obs;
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
  // final formKey = GlobalKey<FormState>();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  var selectedRating = 0.obs; // Default rating

  void updateRating(int index) {
    selectedRating.value = index; // Update the rating
  }
  void regenerateFormKey() {
    formKey = GlobalKey<FormState>(); // Create a new instance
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
@override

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
  void getFormDataById(String formid) async {
    try {
      // Fetch the document data for the given formid
      DocumentSnapshot snapshot = await _firestore.collection('Assessments').doc(formid).get();

      if (snapshot.exists) {
        // Map the fetched data into your form fields
        var formData = snapshot.data() as Map<String, dynamic>;
        print('Fetched Data: $formData');

        // Common form fields
        mortgageNameController.text = formData['name'] ?? '';  // 'name' -> mortgageNameController
        institutionController.text = formData['Institution'] ?? '';  // 'Institution' -> institutionController
        remainingBalanceController.text = formData['remainingBalance']?.toString() ?? '';  // 'remainingBalance' -> remainingBalanceController
        creditScoreController.text = formData['creditScore']?.toString() ?? '';  // 'creditScore' -> creditScoreController
        annualIncomeController.text = formData['reportedAnnualHouseHold']?.toString() ?? '';  // 'reportedAnnualHouseHold' -> annualIncomeController
        interestRateController.text = formData['interestRate']?.toString() ?? '';  // 'interestRate' -> interestRateController
        breakFeesController.text = formData['ApproximateFees']?.toString() ?? '';  // 'ApproximateFees' -> breakFeesController
        selectedTermYear.text = formData['remainingTerm']?.split('/').last ?? '1';  // 'remainingTerm' -> selectedTermYear
        selectedTermMonth.text = formData['remainingTerm']?.split('/').first ?? '1';  // 'remainingTerm' -> selectedTermMonth
        selectedPeriodMonth.text = formData['remaingAmortizationPeriod']?.split('/').first ?? '1';  // 'remaingAmortizationPeriod' -> selectedPeriodMonth
        selectedPeriodYear.text = formData['remaingAmortizationPeriod']?.split('/').last ?? '1';  // 'remaingAmortizationPeriod' -> selectedPeriodYear

        // Loan Assessment & Auto Loan Assessment specific fields
        // if (formData['FormType'] == 'Loan Assessment' || formData['FormType'] == 'Auto Loan Assessment') {
        isOpenOrClosed.value = (formData['isOpen'] == true) ? 'Open' : 'Closed';
        isFixedVariable.value = (formData['isFixed'] == true) ? 'Fixed' : 'Variable';

        // }

        // Mortgage Assessment specific fields
        if (formData['FormType'] == 'Mortgage Assessment') {
          homeValueController.text = formData['appoximateHomeValue']?.toString() ?? '';  // 'appoximateHomeValue' -> homeValueController
          isInsuranceRequired.value = formData['isRequired'] ?? 'No';  // 'isRequired' -> isInsuranceRequired
          insurancePremiumController.text = formData['insurancePremium']?.toString() ?? '';  // 'insurancePremium' -> insurancePremiumController
          isCurrentlyEmployed.value = (formData['currentlyEmployed'] == true) ? 'Yes' : 'No';
        }

        // Credit Card Assessment specific fields
        if (formData['FormType'] == 'Credit Card Assessment') {
          homeValueController.text = formData['appoximateHomeValue']?.toString() ?? '';
          programNameController.text = formData['programName'] ?? '';  // 'programName' -> programNameController
          creditLimitController.text = formData['creditLimit']?.toString() ?? '';  // 'creditLimit' -> creditLimitController
          annualFeesController.text = formData['annualFees']?.toString() ?? '';  // 'annualFees' -> annualFeesController
          otherRewardController.text = formData['otherRecord'] ?? '';  // 'otherRecord' -> otherRewardController
          pointEarnedController.text = formData['pointEarnedSpent']?.toString() ?? '';  // 'pointEarnedSpent' -> pointSpentController
          travelPoints.value = formData['travelPoint'] ?? 'None';  // 'travelPoint' -> travelPoints
          selectedRating.value = formData['prestige'] ?? 'None';
          // 'travelPoint' -> travelPoints
          // controller.pr
        }
        // isDataFetched.value = true; // Mark data as fetched

        // update();
        // To refresh any reactive variables if using GetX
      } else {
        // Handle the case where the document is not found
        print('No document found with the given form id: $formid');
      }
    } catch (e) {
      // Handle any errors
      print('Error fetching form data: $e');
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

//Form Validation
      if (!formKey.currentState!.validate()) {
// Remove Loader
        isLoading.value = false;
        return;
      }

// Privacy Policy Check
      // Check if Home Value is Entered
      bool isHomeValueEntered = homeValueController.text.trim().isEmpty;


      // If home value is NOT entered, ensure consent or estimation is enabled
      if (wantsToEnterManually.value && isHomeValueEntered) {
        isLoading.value = false; // Remove Loader
        AppSnackBar.showSnackbar(type: SnackbarType.error,
          context: context,
          title: "Home Value Required or Give Consent",
          message: "Please enter the home value or choose an option to let us estimate it for you.",
        );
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
        model.appoximateHomeValue = int.tryParse(homeValueController.text);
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
            model.reportedAnnualHouseHold = int.tryParse(annualIncomeController.text);
            model.appoximateHomeValue = int.tryParse(homeValueController.text);

            break;

          case 'Credit Card Assessment':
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
            "${selectedTermMonth.text}+${selectedTermYear.text}";


// Use tryParse with a default value
            model.annualFees = int.tryParse(annualFeesController.text) ?? 0;
            model.interestRate = int.tryParse(interestRateController.text) ?? 0;
            model.pointEarnedSpent = double.tryParse(pointEarnedController.text) ?? 0.0;

// Retain other fields as they are
            model.travelPoint = travelPoints.value;
            model.prestige = selectedRating.value;
            model.otherRecord = otherRewardController.text;
            model.appoximateHomeValue = int.tryParse(homeValueController.text);

            break;


          default:
            print("Unknown form type.");
            return;
        }
      }

      await saveMortgageData(model,formid,context);

      // clearFormFields();
// Show Success Message
      AppSnackBar.showToast(
         // title: 'Form Submitted',
          message: 'Your mortgage form has been successfully submitted!'
      );

    } catch (e) {
      print("Error submitting form: $e");
    } finally {

// Remove Loader
//       isLoading.value = false;
    }
  }




  Future<void> saveMortgageData(MortgageModel model, String? formid, BuildContext context) async {
    try {
      isLoading.value = true;

      // Convert model to JSON and add a timestamp
      Map<String, dynamic> data = model.toJson();
      data['createdAt'] = DateTime.now(); // Add server timestamp

      DocumentReference formRef;

      if (formid != null && formid.isNotEmpty) {
        // Update existing document if formId is provided
        await _firestore.collection('Assessments').doc(formid).update(data);
        formRef = _firestore.collection('Assessments').doc(formid); // Reference the existing document
        print("${model.FormType} updated successfully. Document ID: $formid");
      } else {
        // Create a new document if formId is not provided
        formRef = await _firestore.collection('Assessments').add(data);
        formid = formRef.id; // Set formid to the newly generated document ID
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
        print("Form reference added to user's main document.$formid");

        // Navigate to the product details screen with the correct form ID
        // MortgageFormController.instance.regenerateFormKey();
        context.pushReplacementNamed(
          RouteConstants.myProductDetailsScreen,
          extra: formid, // Use the formid (either provided or newly generated)
        );

        // Clear form fields
        clearFormFields();

        // Optional: Show success message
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
    homeValueController.clear();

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
