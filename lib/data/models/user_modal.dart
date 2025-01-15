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
  String? userImage; // Field for user image
  Map<String, dynamic>? equityForm; // Field for equity form
  List<Map<String, dynamic>>? forms; // Optional field for forms

  UserModal({
    this.status,
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.phoneNumber,
    this.address,
    this.dob,
    this.createdAt,
    this.updatedAt,
    this.userImage,
    this.equityForm,
    this.forms,
  });

  // Constructor to create an instance from JSON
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
    userImage = json['user_image']; // Deserialize userImage
    equityForm = json['Equity Form']; // Deserialize Equity Form
    if (json['forms'] != null) {
      forms = List<Map<String, dynamic>>.from(json['forms']);
    }
  }

  // Method to convert an instance to JSON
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
    data['user_image'] = userImage; // Serialize userImage
    data['Equity Form'] = equityForm; // Serialize Equity Form
    if (forms != null) {
      data['forms'] = forms;
    }
    return data;
  }

  // Factory method to create an empty instance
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
    userImage: '', // Initialize with an empty string
    equityForm: null, // Initialize as null
    forms: [],
  );

  // Factory method to create an instance from a Firestore document
  factory UserModal.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document) {
    try {
      final data = document.data();
      print('Raw Firestore data: $data'); // Debug print
      if (data != null) {
        print('Extracted userImage: ${data['user_image']}'); // Debug print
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
          userImage: data['user_image'] ?? '', // Match field name exactly
          equityForm: data['Equity Form'], // Extract Equity Form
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
