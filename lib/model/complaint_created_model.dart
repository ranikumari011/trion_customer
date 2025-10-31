
import 'dart:convert';

ComplaintCreatedModel complaintCreatedModelFromJson(String str) => ComplaintCreatedModel.fromJson(json.decode(str));

String complaintCreatedModelToJson(ComplaintCreatedModel data) => json.encode(data.toJson());

class ComplaintCreatedModel {
  final String message;
  final String complaintNo;
  final Complaint complaint;

  ComplaintCreatedModel({
    required this.message,
    required this.complaintNo,
    required this.complaint,
  });

  factory ComplaintCreatedModel.fromJson(Map<String, dynamic> json) => ComplaintCreatedModel(
    message: json["message"],
    complaintNo: json["complaint_no"],
    complaint: Complaint.fromJson(json["complaint"]),
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "complaint_no": complaintNo,
    "complaint": complaint.toJson(),
  };
}

class Complaint {
  final String firstName;
  final String lastName;
  final String mobile;
  final String email;
  final int brandId;
  final int categoryId;
  final int productId;
  final String description;
  final int assignedServiceCenterId;
  final String complaintNo;
  final int happyCode;
  final DateTime updatedAt;
  final DateTime createdAt;
  final int id;

  Complaint({
    required this.firstName,
    required this.lastName,
    required this.mobile,
    required this.email,
    required this.brandId,
    required this.categoryId,
    required this.productId,
    required this.description,
    required this.assignedServiceCenterId,
    required this.complaintNo,
    required this.happyCode,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
  });

  factory Complaint.fromJson(Map<String, dynamic> json) => Complaint(
    firstName: json["first_name"],
    lastName: json["last_name"],
    mobile: json["mobile"],
    email: json["email"],
    brandId: json["brand_id"],
    categoryId: json["category_id"],
    productId: json["product_id"],
    description: json["description"],
    assignedServiceCenterId: json["assigned_service_center_id"],
    complaintNo: json["complaint_no"],
    happyCode: json["happy_code"],
    updatedAt: DateTime.parse(json["updated_at"]),
    createdAt: DateTime.parse(json["created_at"]),
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "first_name": firstName,
    "last_name": lastName,
    "mobile": mobile,
    "email": email,
    "brand_id": brandId,
    "category_id": categoryId,
    "product_id": productId,
    "description": description,
    "assigned_service_center_id": assignedServiceCenterId,
    "complaint_no": complaintNo,
    "happy_code": happyCode,
    "updated_at": updatedAt.toIso8601String(),
    "created_at": createdAt.toIso8601String(),
    "id": id,
  };
}
