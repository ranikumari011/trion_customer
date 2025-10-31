class Complaint {
  final String complaintNo;
  final String status;
  final String locality;
  final String firstName;
  final String description;

  Complaint({
    required this.complaintNo,
    required this.status,
    required this.locality,
    required this.firstName,
    required this.description,
  });

  factory Complaint.fromJson(Map<String, dynamic> json) {
    return Complaint(
      complaintNo: json['complaint_no']?.toString() ?? "N/A",
      status: json['status']?.toString() ?? "Pending",
      locality: json['locality']?.toString() ?? "N/A",
      firstName: json['first_name']?.toString() ?? "Not Assigned",
      description: json['description']?.toString() ?? "N/A",
    );
  }
}