import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../view/screen/dashboard_screen.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  var isLoading = false.obs;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final dobController = TextEditingController();
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
  Future<void> loginUser() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Please fill all fields",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      if (userCredential.user != null) {
        Get.snackbar(
          "Success",
          "Login Successful",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.withOpacity(0.8),
          colorText: Colors.white,
        );
        Get.offAll(() => const DashboardScreen());
        emailController.clear();
        passwordController.clear();
      }
    } on FirebaseAuthException catch (e) {
      String errorMsg;

      switch (e.code) {
        case "user-not-found":
          errorMsg = "No user found for this email.";
          break;
        case "wrong-password":
          errorMsg = "Incorrect password.";
          break;
        case "invalid-email":
          errorMsg = "Invalid email format.";
          break;
        case "user-disabled":
          errorMsg = "This account has been disabled.";
          break;
        case "too-many-requests":
          errorMsg = "Too many login attempts. Try again later.";
          break;
        default:
          errorMsg = e.message ?? "Login failed";
      }

      Get.snackbar(
        "Login Failed",
        errorMsg,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Login Failed",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
  void clearFields() {
    emailController.clear();
    passwordController.clear();
  }

  Future<void> signUpUser() async {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        phoneController.text.isEmpty ||
        dobController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Please fill all fields",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      User? user = userCredential.user;

      if (user != null) {

        await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'uid': user.uid,
          'name': nameController.text.trim(),
          'email': emailController.text.trim(),
          'phone': phoneController.text.trim(),
          'dob': dobController.text.trim(),
          'createdAt': FieldValue.serverTimestamp(),
        });
        Get.snackbar(
          "Success",
          "Account Created Successfully",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green.withOpacity(0.8),
          colorText: Colors.white,
        );
        Get.offAll(() => const DashboardScreen());
        nameController.clear();
        emailController.clear();
        passwordController.clear();
        phoneController.clear();
        dobController.clear();
      }
    } on FirebaseAuthException catch (e) {
      String errorMsg;
      switch (e.code) {
        case "email-already-in-use":
          errorMsg = "Email already exists.";
          break;
        case "weak-password":
          errorMsg = "Password is too weak.";
          break;
        case "invalid-email":
          errorMsg = "Invalid email format.";
          break;
        default:
          errorMsg = e.message ?? "Sign up failed";
      }

      Get.snackbar(
        "Sign Up Failed",
        errorMsg,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Sign Up Failed",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

 void cleanFields() {
    nameController.clear();
    emailController.clear();
    passwordController.clear();
    phoneController.clear();
    dobController.clear();

 }


}



class FirebaseService extends GetxController {
  static FirebaseService get to => Get.find();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  String verificationId = '';


  Future<void> sendOtp(String phoneNumber) async {
    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      timeout: const Duration(seconds: 60),
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _auth.signInWithCredential(credential);
        Get.snackbar("Success", "Auto Login Successful!");
        Get.offAll(() => const DashboardScreen());
      },
      verificationFailed: (FirebaseAuthException e) {
        Get.snackbar("Error", e.message ?? "OTP Send Failed");
      },
      codeSent: (String verId, int? resendToken) {
        verificationId = verId;
        Get.snackbar("OTP Sent", "OTP sent successfully!");
      },
      codeAutoRetrievalTimeout: (String verId) {
        verificationId = verId;
      },
    );
  }


  Future<void> verifyOtp(String otp) async {
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: otp,
      );

      await _auth.signInWithCredential(credential);
      Get.snackbar("Success", "OTP Verified, Login Successful!");
    } catch (e) {
      Get.snackbar("Error", "Invalid OTP");
    }
  }
}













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
//   final picker = ImagePicker();
//   var selectedImages = <File>[].obs;
//   var complaintsList = <QueryDocumentSnapshot>[].obs;
//   var isLoading = false.obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     fetchComplaints();
//   }
//
//   Future<void> pickImages(ImageSource source) async {
//     if (source == ImageSource.gallery) {
//       final List<XFile>? images = await picker.pickMultiImage();
//       if (images != null && images.isNotEmpty) {
//         selectedImages.addAll(images.map((xfile) => File(xfile.path)));
//       }
//     } else {
//       final XFile? image = await picker.pickImage(source: ImageSource.camera);
//       if (image != null) {
//         selectedImages.add(File(image.path));
//       }
//     }
//   }
//
//   Future<void> submitComplaint() async {
//     if (selectedImages.isEmpty) {
//       Get.snackbar("Error", "Please upload at least one image");
//       return;
//     }
//
//     try {
//       isLoading.value = true;
//
//
//       List<String> imageUrls = [];
//       for (var imageFile in selectedImages) {
//         final fileName = DateTime
//             .now()
//             .millisecondsSinceEpoch
//             .toString();
//         final ref = FirebaseStorage.instance.ref('complaint_images/$fileName');
//         await ref.putFile(imageFile);
//         final url = await ref.getDownloadURL();
//         imageUrls.add(url);
//       }
//
//       await FirebaseFirestore.instance.collection('complaints').add({
//         'name': nameController.text,
//         'address': addressController.text,
//         'pin': pinController.text,
//         'mobile': mobileController.text,
//         'issue': issueController.text,
//         'product': productController.text,
//         'serial': serialController.text,
//         'purchase_date': dateController.text,
//         'image_urls': imageUrls,
//         'status': 'Yet To Start',
//         'created_at': FieldValue.serverTimestamp(),
//       });
//
//       Get.snackbar("Success", "Complaint submitted successfully");
//       selectedImages.clear();
//     } catch (e) {
//       Get.snackbar("Error", e.toString());
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   void clearForm() {
//     nameController.clear();
//     addressController.clear();
//     pinController.clear();
//     mobileController.clear();
//     issueController.clear();
//     productController.clear();
//     serialController.clear();
//     dateController.clear();
//     selectedImages.clear();
//   }
//
//
//   void fetchComplaints() {
//     FirebaseFirestore.instance
//         .collection('complaints')
//         .orderBy('created_at', descending: true)
//         .snapshots()
//         .listen((snapshot) {
//       complaintsList.value = snapshot.docs;
//     });
//   }
// }
// Widget _buildFileUploadPlaceholder() {
//   return Column(
//     children: [
//       GestureDetector(
//         onTap: () {
//           showModalBottomSheet(
//             context: context,
//             builder: (_) {
//               return SizedBox(
//                 height: 150,
//                 child: Column(
//
//                   children: [
//                     ListTile(
//                       leading: const Icon(Icons.camera_alt),
//                       title: const Text("Camera"),
//                       onTap: () {
//                         Navigator.pop(context);
//                         controller.pickImages(ImageSource.camera);
//                       },
//                     ),
//                     ListTile(
//                       leading: const Icon(Icons.photo),
//                       title: const Text("Gallery (Multiple)"),
//                       onTap: () {
//                         Navigator.pop(context);
//                         controller.pickImages(ImageSource.gallery);
//                       },
//                     ),
//                   ],
//                 ),
//               );
//             },
//           );
//         },
//         child: Obx(() {
//           if (controller.selectedImages.isEmpty) {
//             // 🧱 Show upload placeholder
//             return Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: const [
//                 Center(
//                   child: Icon(Icons.cloud_upload_outlined,
//                       size: 50, color: Color(0xFF5AC26D)),
//                 ),
//                 SizedBox(height: 5),
//                 Center(child: Text("Drag & drop files or Browse")),
//                 SizedBox(height: 5),
//                 Center(
//                   child: Text(
//                     "Supported formats: JPEG, PNG, GIF",
//                     style: TextStyle(fontSize: 12, color: Colors.grey),
//                   ),
//                 ),
//               ],
//             );
//           } else {
//             // 🖼️ Show selected images
//             return Wrap(
//               spacing: 8,
//               runSpacing: 8,
//               children: controller.selectedImages.map((file) {
//                 return Stack(
//                   children: [
//                     ClipRRect(
//                       borderRadius: BorderRadius.circular(8),
//                       child: Image.file(
//                         file,
//                         height: 100,
//                         width: 100,
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                     Positioned(
//                       top: 0,
//                       right: 0,
//                       child: GestureDetector(
//                         onTap: () => controller.selectedImages.remove(file),
//                         child: const CircleAvatar(
//                           radius: 12,
//                           backgroundColor: Colors.red,
//                           child: Icon(Icons.close, size: 14, color: Colors.white),
//                         ),
//                       ),
//                     ),
//                   ],
//                 );
//               }).toList(),
//             );
//           }
//         }),
//       ),
//     ],
//   );
// }