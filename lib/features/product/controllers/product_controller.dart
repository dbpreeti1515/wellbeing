import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:intl/intl.dart';

class Product {
  final String id;
  final String name;
  final double? approximateFees;
  final String? formType;
  final String? institution;
  final double? annualFees;
  final double? appoximateHomeValue;
  final dynamic assetValue;
  final DateTime? createdAt;
  final dynamic creditLimit;
  final dynamic creditScore;
  final bool? currentlyEmployed;
  final double? insurancePremium;
  final double? interestRate;
  final bool? isFixed;
  final bool? isOpen;
  final dynamic isRequired;
  final dynamic otherRecord;
  final dynamic pointEarnedSpent;
  final dynamic prestige;
  final dynamic programName;
  final dynamic propertyValue;
  final String? remaingAmortizationPeriod;
  final double? remainingBalance;
  final String? remainingTerm;
  final dynamic reportedAnnualHouseHold;
  final dynamic travelPoint;
  final String renewalDate;
  final String renewalStatus;


  Product({
    required this.id,
    required this.name,
    this.approximateFees,
    this.formType,
    this.institution,
    this.annualFees,
    this.appoximateHomeValue,
    this.assetValue,
    this.createdAt,
    this.creditLimit,
    this.creditScore,
    this.currentlyEmployed,
    this.insurancePremium,
    this.interestRate,
    this.isFixed,
    this.isOpen,
    this.isRequired,
    this.otherRecord,
    this.pointEarnedSpent,
    this.prestige,
    this.programName,
    this.propertyValue,
    this.remaingAmortizationPeriod,
    this.remainingBalance,
    this.remainingTerm,
    this.reportedAnnualHouseHold,
    this.travelPoint,
    required this.renewalDate,
    required this.renewalStatus,
  });
}


class MortgageModel {
  String? FormType;
  String? docid;  // This should be the product ID or document ID
  bool? isOpen;
  DateTime? renewalDate;
  DateTime? createdAt;

  MortgageModel({
    this.FormType,
    this.isOpen,
    this.renewalDate,
    this.docid,
    this.createdAt,
  });

  static MortgageModel fromSnapshot(DocumentSnapshot<Map<String, dynamic>> doc) {
    return MortgageModel(
      FormType: doc.data()?['FormType'],
      docid: doc.id,  // Store the document ID as the product ID
      isOpen: doc.data()?['isOpen'],
      renewalDate: (doc.data()?['createdAt'] as Timestamp?)?.toDate(),
      createdAt: (doc.data()?['createdAt'] as Timestamp?)?.toDate(),
    );
  }
}

class ProductController extends GetxController {
  static ProductController get instance=> Get.find();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final products = <Product>[].obs;
  var currentAssessment = ''.obs;


  ProductController() {
    fetchAndSetProducts();
  }

  Future<void> fetchAndSetProducts() async {
    try {
      // Fetch the current user's ID
      final userId = FirebaseAuth.instance.currentUser?.uid;

      if (userId == null) {
        print('No user is logged in.');
        return;
      }

      // Fetch user forms
      DocumentSnapshot<Map<String, dynamic>> userDoc =
      await _firestore.collection('Users').doc(userId).get();

      // Extract form IDs safely
      List<dynamic> userForms = userDoc.data()?['forms'] ?? [];
      List<String> formIds = userForms
          .where((form) => form is Map && form['formId'] is String) // Ensure it's a Map with a valid 'formId'
          .map((form) => form['formId'] as String)
          .toList();

      print('Valid Form IDs: $formIds');

      if (formIds.isEmpty) {
        print('No valid form IDs found for the user.');
        return;
      }

      // Split formIds into chunks of 30
      List<List<String>> chunks = chunkList(formIds, 30);

      List<MortgageModel> allAssessments = [];

      for (var chunk in chunks) {
        // Query Assessments collection for each chunk
        QuerySnapshot<Map<String, dynamic>> snapshot = await _firestore
            .collection('Assessments')
            .where(FieldPath.documentId, whereIn: chunk)
            .get();

        allAssessments.addAll(
          snapshot.docs.map((doc) => MortgageModel.fromSnapshot(doc)).toList(),
        );
      }

      // Map the fetched assessments to Product objects
      products.value = allAssessments.map(( assessment) {
        // Format renewalDate if available
        String formattedDate = 'N/A'; // Default value if renewalDate is null
        if (assessment.renewalDate != null) {
          // Convert DateTime to formatted string
          formattedDate = DateFormat('dd MMM yyyy').format(assessment.renewalDate!);
        }

        return Product(
          name: assessment.FormType ?? 'Unknown Form',
          renewalDate: formattedDate, // Pass the formatted date string
          renewalStatus: assessment.isOpen == true ? 'Open' : 'Closed',
          id: assessment.docid ?? "",
          createdAt: assessment.createdAt,
        );
      }).toList();

      print('Fetched products: ${products.value}');
    } catch (e) {
      print('Error fetching assessments: $e');
    }
  }

  List<List<String>> chunkList(List<String> list, int chunkSize) {
    List<List<String>> chunks = [];
    for (var i = 0; i < list.length; i += chunkSize) {
      chunks.add(list.sublist(
        i,
        i + chunkSize > list.length ? list.length : i + chunkSize,
      ));
    }
    return chunks;
  }


}
