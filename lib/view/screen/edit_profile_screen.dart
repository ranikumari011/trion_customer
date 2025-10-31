
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/edit_controller.dart';
class EditProfileScreen extends StatelessWidget {
  final String documentId;
  const EditProfileScreen({super.key, required this.documentId});
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EditProfileController(documentId));
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color(0xFFE5EFA9),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        title: const Text("Edit Profile"),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE5EFA9), Color(0xFFFFFFFF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Container(
                width: width < 500 ? double.infinity : 400,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: controller.pickImage,
                      child: Obx(() {
                        return CircleAvatar(
                          radius: 55,
                          backgroundColor: Colors.grey.shade300,
                          backgroundImage:
                              controller.profileImage.value != null
                                  ? FileImage(controller.profileImage.value!)
                                  : null,
                          child:
                              controller.profileImage.value == null
                                  ? const Icon(
                                    Icons.camera_alt,
                                    size: 30,
                                    color: Colors.green,
                                  )
                                  : null,
                        );
                      }),
                    ),
                    const SizedBox(height: 20),
                    _buildTextField(
                      controller.nameController,
                      "Full Name",
                      Icons.person,
                      keyboardType: TextInputType.name,
                    ),
                    const SizedBox(height: 15),
                    _buildTextField(
                      controller.phoneController,
                      "Phone",
                      Icons.phone,
                      maxLength: 10,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 15),
                    _buildTextField(
                      controller.addressController,
                      "Address",
                      Icons.home,
                      keyboardType: TextInputType.streetAddress,
                    ),
                    const SizedBox(height: 25),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: controller.saveProfile,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF5AC26D),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Save Changes",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon,
  {
    int? maxLength, required TextInputType keyboardType,
  }) {
    return TextField(
      maxLength: maxLength,
      keyboardType: keyboardType,
      controller: controller,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: const Color(0xFF5AC26D)),
        labelText: label,
        counterText: '',
        filled: true,
        fillColor: const Color(0xFFF0F4F8),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
