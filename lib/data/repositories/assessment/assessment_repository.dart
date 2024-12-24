import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';


import '../../exceptions/firebase_exception.dart';
import '../../exceptions/format_exception.dart';
import '../../exceptions/platform_exception_handler.dart';
import '../../models/mortgageModel.dart';

class AssessmentRepository extends GetxController{
  static AssessmentRepository get instance =>Get.find();
  final _db = FirebaseFirestore.instance;

  Future<List<MortgageModel>> getAllAssessments()async{
    try{
      final snapshot = await _db.collection('Assessments').get();
      final list = snapshot.docs.map((document)=>MortgageModel.fromSnapshot(document) ).toList();

      return list;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e,stackTrace) {
      print('Error: $e and stackTrace $stackTrace');
      throw 'Something wen wrong. Please try again';
    }
  }
}