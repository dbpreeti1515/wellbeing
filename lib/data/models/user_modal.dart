import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:cloud_firestore/cloud_firestore.dart';

class UserModal {
  bool? status;
  String? id;
  String? firstName;
  String? lastName;
  String? email;
  String? phoneNumber;
  String? address;
  String? dob;
  String? createdAt;
  String? updatedAt;
  List<Map<String, dynamic>>? forms; // New optional field for forms

  UserModal(
      {this.status,
        this.id,
        this.firstName,
        this.lastName,
        this.email,
        this.phoneNumber,
        this.address,
        this.dob,
        this.createdAt,
        this.updatedAt,
        this.forms});

  UserModal.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    email = json['email'];
    phoneNumber = json['phone_number'];
    address = json['address'];
    dob = json['dob'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['forms'] != null) {
      forms = List<Map<String, dynamic>>.from(json['forms']);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['status'] = status;
    data['id'] = id;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['email'] = email;
    data['phone_number'] = phoneNumber;
    data['address'] = address;
    data['dob'] = dob;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (forms != null) {
      data['forms'] = forms;
    }
    return data;
  }

  factory UserModal.empty() => UserModal(
    status: true,
    firstName: '',
    lastName: '',
    dob: '',
    phoneNumber: '',
    address: '',
    email: '',
    id: '',
    createdAt: '',
    updatedAt: '',
    forms: [],
  );

  factory UserModal.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document) {
    try {
      final data = document.data();
      if (data != null) {
        return UserModal(
          status: data['status'] ?? true,
          id: data['id'] ?? '',
          firstName: data['first_name'] ?? '',
          lastName: data['last_name'] ?? '',
          email: data['email'] ?? '',
          phoneNumber: data['phone_number'] ?? '',
          address: data['address'] ?? '',
          dob: data['dob'] ?? '',
          createdAt: data['created_at'] ?? '',
          updatedAt: data['updated_at'] ?? '',
          forms: data['forms'] != null
              ? List<Map<String, dynamic>>.from(data['forms'])
              : [],
        );
      }
    } catch (e, stackTrace) {
      print('Error in UserModal.fromSnapshot: $e');
      print('Stack Trace: $stackTrace');
    }
    return UserModal.empty();
  }
}
