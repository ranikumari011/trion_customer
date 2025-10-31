// class ComplaintController extends GetxController {
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController addressController = TextEditingController();
//   final TextEditingController pinController = TextEditingController();
//   final TextEditingController mobileController = TextEditingController();
//   final TextEditingController issueController = TextEditingController();
//   final TextEditingController productController = TextEditingController();
//   final TextEditingController serialController = TextEditingController();
//   final TextEditingController dateController = TextEditingController();
//
//   File? selectedImage;
//   final picker = ImagePicker();
//
//   var complaintsList = <QueryDocumentSnapshot>[].obs;
//   var isLoading = false.obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     fetchComplaints();
//   }
//
//   Future<void> pickImage(ImageSource source) async {
//     final XFile? image = await picker.pickImage(source: source);
//     if (image != null) {
//       selectedImage = File(image.path);
//       update();
//     }
//   }
//
//   Future<void> selectDate(BuildContext context) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2100),
//     );
//     if (picked != null) {
//       dateController.text = "${picked.day}-${picked.month}-${picked.year}";
//       update();
//     }
//   }
//
//   Future<void> submitComplaint() async {
//     if (nameController.text.isEmpty ||
//         addressController.text.isEmpty ||
//         mobileController.text.isEmpty ||
//         issueController.text.isEmpty) {
//       Get.snackbar(
//         "Error",
//         "Please fill all required fields",
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//       return;
//     }
//
//     try {
//       isLoading.value = true;
//
//       final now = DateTime.now();
//       final complaintId =
//           "CMP-${now.year}${now.month.toString().padLeft(2, '0')}"
//           "-${now.day.toString().padLeft(2, '0')}"
//           "-${now.hour.toString().padLeft(2, '0')}"
//           "-${now.minute.toString().padLeft(2, '0')}"
//           "-${now.second.toString().padLeft(2, '0')}";
//
//       String? imageUrl;
//       if (selectedImage != null) {
//         final fileName = DateTime.now().millisecondsSinceEpoch.toString();
//         final ref = FirebaseStorage.instance.ref('complaint_images/$fileName');
//         await ref.putFile(selectedImage!);
//         imageUrl = await ref.getDownloadURL();
//       }
//
//       await FirebaseFirestore.instance.collection('complaints').add({
//         'complaint_id': complaintId,
//         'name': nameController.text,
//         'address': addressController.text,
//         'pin': pinController.text,
//         'mobile': mobileController.text,
//         'issue': issueController.text,
//         'product': productController.text,
//         'serial': serialController.text,
//         'purchase_date': dateController.text,
//         'image_url': imageUrl ?? '',
//         'status': 'Yet To Start',
//         'created_at': FieldValue.serverTimestamp(),
//       });
//
//
//       nameController.clear();
//       addressController.clear();
//       pinController.clear();
//       mobileController.clear();
//       issueController.clear();
//       productController.clear();
//       serialController.clear();
//       dateController.clear();
//       selectedImage = null;
//
//       await fetchComplaints();
//       // update();
//       Get.back();
//       Get.snackbar(
//         "Success",
//         "Complaint submitted successfully",
//         backgroundColor: Colors.green,
//         colorText: Colors.white,
//       );
//
//       Get.back(result: true);
//     } catch (e) {
//       Get.snackbar(
//         "Error",
//         e.toString(),
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//     } finally {
//       isLoading.value = false;
//       update();
//     }
//   }
//
//   Future<void> fetchComplaints() async {
//     final snapshot = await FirebaseFirestore.instance
//         .collection('complaints')
//         .orderBy('created_at', descending: true)
//         .get();
//     complaintsList.value = snapshot.docs;
//   }
// }

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import '../model/ComplaintModel.dart';

class ComplaintController extends GetxController {
  var complaints = <Complaint>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchComplaints();
  }

  Future<void> fetchComplaints() async {
    try {
      isLoading.value = true;

      final response = await http.get(
        Uri.parse('https://instakare.in/api/complaints'),
      );

      print("Response code: ${response.statusCode}");
      print("Response body: ${response.body}");

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);

        if (jsonData['data'] != null) {
          List<dynamic> dataList = jsonData['data'];
          complaints.value =
              dataList.map((e) => Complaint.fromJson(e)).toList();
          print("Complaints loaded: ${complaints.length}");
        } else {
          print("No 'data' field in API response!");
          complaints.clear();
        }
      } else {
        print("Failed to fetch complaints: ${response.statusCode}");
        complaints.clear();
      }
    } catch (e) {
      print("Error fetching complaints: $e");
      complaints.clear();
    } finally {
      isLoading.value = false;
    }
  }
}

class ComplaintController2 extends GetxController {
  var selectedImage = Rx<File?>(null);
  var isLoading = false.obs;
  var purchaseDate = ''.obs;

  late TextEditingController nameController;
  late TextEditingController addressController;
  late TextEditingController pinController;
  late TextEditingController mobileController;
  late TextEditingController issueController;
  late TextEditingController productController;
  late TextEditingController serialController;

  @override
  void onInit() {
    super.onInit();

    nameController = TextEditingController();
    addressController = TextEditingController();
    pinController = TextEditingController();
    mobileController = TextEditingController();
    issueController = TextEditingController();
    productController = TextEditingController();
    serialController = TextEditingController();
  }

  @override
  void onClose() {
    nameController.dispose();
    addressController.dispose();
    pinController.dispose();
    mobileController.dispose();
    issueController.dispose();
    productController.dispose();
    serialController.dispose();
    super.onClose();
  }

  void setPurchaseDate(String date) {
    purchaseDate.value = date;
  }

  void clearForm() {
    nameController.clear();
    addressController.clear();
    pinController.clear();
    mobileController.clear();
    issueController.clear();
    productController.clear();
    serialController.clear();
    purchaseDate.value = '';
    selectedImage.value = null;
  }

  Future<void> submitComplaint() async {
    if (nameController.text.isEmpty ||
        mobileController.text.isEmpty ||
        issueController.text.isEmpty ||
        productController.text.isEmpty ||
        purchaseDate.value.isEmpty) {
      Get.snackbar(
        "Error",
        "Please fill all required fields.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;
    try {
      final url = Uri.parse('https://instakare.in/api/complaints');
      final request = http.MultipartRequest('POST', url);

      request.fields.addAll({
        "first_name": nameController.text.trim(),
        "last_name": "Kumari",
        "mobile": mobileController.text.trim(),
        "email": "instakare@example.com",
        "brand_id": "1",
        "category_id": "2",
        "product_id": "5",
        "description": issueController.text.trim(),
        "assigned_service_center_id": "3",
        "call_registered_by": "System",
        "call_source": "Phone",
        "status": "Open",
        "address1": addressController.text.trim(),
        "pin_code": pinController.text.trim(),
        "purchase_date": purchaseDate.value,
        "serial_number": serialController.text.trim(),
        "product_name": productController.text.trim(),
      });

      final response = await request.send();
      final responseBody = await response.stream.bytesToString();

      if (response.statusCode == 200 || response.statusCode == 201) {
        print("Success: $responseBody");
        Get.back();
        Get.snackbar(
          "Success",
          "Complaint submitted successfully!",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.shade600,
          colorText: Colors.white,
          duration: Duration(seconds: 2),
          margin: EdgeInsets.all(16),
          borderRadius: 8,
        );
        clearForm();
        Future.delayed(Duration(seconds: 2), () {
          if (Get.isSnackbarOpen) Get.back();
          Get.back();
        });
      } else {
        print("Failed: $responseBody");
        Get.snackbar(
          "Error",
          "Failed to submit complaint (${response.statusCode})",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print("Exception: $e");
      Get.snackbar(
        "Error",
        "Something went wrong: ${e.toString()}",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange.shade700,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // === ALTERNATIVE: JSON Submit (without image) ===
  Future<void> submitComplaint1() async {
    isLoading.value = true;
    try {
      var headers = {'Content-Type': 'application/json'};
      var request = http.Request(
        'POST',
        Uri.parse('https://instakare.in/api/complaints'),
      );
      request.body = json.encode({
        "first_name": "John",
        "last_name": "Doe",
        "mobile": "9876543210",
        "email": "john@example.com",
        "brand_id": 1,
        "category_id": 2,
        "product_id": 5,
        "description": "Machine not working",
        "assigned_service_center_id": 3,
        "call_registered_by": "System",
        "call_source": "Phone",
        "status": "Open",
        "image": "https://tinypng.com/static/images/boat.png",
      });
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 201) {
        print("Success: ${await response.stream.bytesToString()}");
        Get.snackbar(
          "Success",
          "Complaint submitted (JSON)",
          backgroundColor: Colors.green,
        );
      } else {
        print("Failed: ${response.reasonPhrase}");
        Get.snackbar(
          "Error",
          "Failed: ${response.reasonPhrase}",
          backgroundColor: Colors.red,
        );
      }
    } catch (e) {
      print("Exception: $e");
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.orange.shade700,
      );
    } finally {
      isLoading.value = false;
    }
  }
}

class ComplaintController3 extends GetxController {
  var isLoading = false.obs;
  var complaints = <Complaint>[].obs;

  final String baseUrl = "https://instakare.in/api";

  @override
  void onInit() {
    fetchComplaints();
    super.onInit();
  }

  Future<void> fetchComplaints() async {
    try {
      isLoading(true);
      final response = await http.get(Uri.parse("$baseUrl/complaints"));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        complaints.value =
            (data["data"] as List).map((e) => Complaint.fromJson(e)).toList();
      } else {
        Get.snackbar("Error", "Failed to fetch complaints");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }

  Future<void> updateComplaint(
    int id, {
    String? status,
    String? description,
    String? remarks,
  }) async {
    try {
      isLoading(true);
      final response = await http.put(
        Uri.parse("$baseUrl/complaints/$id"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "status": status,
          "description": description,
          "remarks": remarks,
        }),
      );

      if (response.statusCode == 200) {
        Get.snackbar("Success", "Complaint updated successfully");
        await fetchComplaints();
      } else {
        Get.snackbar("Error", "Failed to update complaint");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }

  Future<void> deleteComplaint(int id) async {
    try {
      isLoading(true);
      final response = await http.delete(Uri.parse("$baseUrl/complaints/$id"));
      if (response.statusCode == 200) {
        Get.snackbar("Deleted", "Complaint deleted successfully");
        complaints.removeWhere((c) => c.complaintNo == id);
      } else {
        Get.snackbar("Error", "Failed to delete complaint");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }

  Future<void> closeComplaint(int id) async {
    try {
      isLoading(true);
      final response = await http.post(
        Uri.parse("$baseUrl/complaints/$id/close"),
      );
      if (response.statusCode == 200) {
        Get.snackbar("Closed", "Complaint closed successfully");
        await fetchComplaints();
      } else {
        Get.snackbar("Error", "Failed to close complaint");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }
}
