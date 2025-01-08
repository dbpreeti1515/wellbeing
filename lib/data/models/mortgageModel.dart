import 'package:cloud_firestore/cloud_firestore.dart';

class MortgageModel {
  String?FormType;
  String? name;
  String? institution;
  double? remainingBalance;
  bool? isOpen;
  String? remainingTerm;
  bool? isFixed;
  bool? isRequired;
  double? insurancePremium;
  int? interestRate;
  String? remaingAmortizationPeriod;
  int? approximateFees;
  bool? currentlyEmployed;
  double? creditScore;
  int? reportedAnnualHouseHold;
  int? appoximateHomeValue;
  String? programName;
  int? creditLimit;
  int? annualFees;
  double? pointEarnedSpent;
  int? prestige;
  String? otherRecord;
  String? travelPoint;
  int? propertyValue;
  int? assetValue;

  MortgageModel({
    this.name,
    this.FormType,
    this.institution,
    this.remainingBalance,
    this.isOpen,
    this.remainingTerm,
    this.isFixed,
    this.isRequired,
    this.insurancePremium,
    this.interestRate,
    this.remaingAmortizationPeriod,
    this.approximateFees,
    this.currentlyEmployed,
    this.creditScore,
    this.reportedAnnualHouseHold,
    this.appoximateHomeValue,
    this.programName,
    this.creditLimit,
    this.annualFees,
    this.pointEarnedSpent,
    this.prestige,
    this.otherRecord,
    this.travelPoint,
    this.propertyValue,
    this.assetValue,
  });

  // Convert from JSON
  MortgageModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    FormType = json['FormType'];
    institution = json['Institution'];
    remainingBalance = json['remainingBalance']?.toDouble();
    isOpen = json['isOpen'];
    remainingTerm = json['remainingTerm'];
    isFixed = json['isFixed'];
    isRequired = json['isRequired'];
    insurancePremium = json['insurancePremium']?.toDouble();
    interestRate = json['interestRate']?.toInt();
    remaingAmortizationPeriod = json['remaingAmortizationPeriod'];
    approximateFees = json['ApproximateFees']?.toInt();
    currentlyEmployed = json['currentlyEmployed'];
    creditScore = json['creditScore']?.toDouble();
    reportedAnnualHouseHold = json['reportedAnnualHouseHold']?.toInt();
    appoximateHomeValue = json['appoximateHomeValue']?.toInt();
    programName = json['programName'];
    creditLimit = json['creditLimit']?.toInt();
    annualFees = json['annualFees']?.toInt();
    pointEarnedSpent = json['pointEarnedSpent']?.toDouble();
    prestige = json['prestige']?.toInt();
    otherRecord = json['otherRecord'];
    travelPoint = json['travelPoint'];
    propertyValue = json['propertyValue']?.toInt();
    assetValue = json['assetValue']?.toInt();
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['name'] = name;
    data['FormType'] = FormType;
    data['Institution'] = institution;
    data['remainingBalance'] = remainingBalance;
    data['isOpen'] = isOpen;
    data['remainingTerm'] = remainingTerm;
    data['isFixed'] = isFixed;
    data['isRequired'] = isRequired;
    data['insurancePremium'] = insurancePremium;
    data['interestRate'] = interestRate;
    data['remaingAmortizationPeriod'] = remaingAmortizationPeriod;
    data['ApproximateFees'] = approximateFees;
    data['currentlyEmployed'] = currentlyEmployed;
    data['creditScore'] = creditScore;
    data['reportedAnnualHouseHold'] = reportedAnnualHouseHold;
    data['appoximateHomeValue'] = appoximateHomeValue;
    data['programName'] = programName;
    data['creditLimit'] = creditLimit;
    data['annualFees'] = annualFees;
    data['pointEarnedSpent'] = pointEarnedSpent;
    data['prestige'] = prestige;
    data['otherRecord'] = otherRecord;
    data['travelPoint'] = travelPoint;
    data['propertyValue'] = propertyValue;
    data['assetValue'] = assetValue;
    return data;
  }

  // Create an empty MortgageModel
  factory MortgageModel.empty() => MortgageModel(
    name: '',
    FormType: '',
    institution: '',
    remainingBalance: 0.0,
    isOpen: false,
    remainingTerm: '',
    isFixed: false,
    isRequired: false,
    insurancePremium: 0.0,
    interestRate: 0,
    remaingAmortizationPeriod: '',
    approximateFees: 0,
    currentlyEmployed: false,
    creditScore: 0.0,
    reportedAnnualHouseHold: 0,
    appoximateHomeValue: 0,
    programName: '',
    creditLimit: 0,
    annualFees: 0,
    pointEarnedSpent: 0.0,
    prestige: 0,
    otherRecord: '',
    travelPoint: '',
    propertyValue: 0,
    assetValue: 0,
  );

  // Convert from Firestore DocumentSnapshot
  factory MortgageModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document) {
    try {
      final data = document.data();
      if (data != null) {
        return MortgageModel.fromJson(data);
      }
    } catch (e, stackTrace) {
      print('Error in MortgageModel.fromSnapshot: $e');
      print('Stack Trace: $stackTrace');
    }
    return MortgageModel.empty();
  }

}
