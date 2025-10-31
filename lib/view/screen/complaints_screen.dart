import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../controllers/complaint_services.dart';
class ComplaintScreen extends StatefulWidget {
  const ComplaintScreen({super.key});

  @override
  State<ComplaintScreen> createState() => _ComplaintScreenState();
}

class _ComplaintScreenState extends State<ComplaintScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        appBar: AppBar(
          elevation: 4,
          shadowColor: Colors.black26,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFE5EFA9), Color(0xFFE5EFA9)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          title: const Text(
            'My Complaint',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22,
              color: Colors.black,
            ),
          ),
          centerTitle: true,
          bottom: const TabBar(
            indicatorColor: Colors.black,
            labelColor: Colors.black,
            unselectedLabelColor: Color(0xFF5AC26D),
            tabs: [
              Tab(icon: Icon(Icons.list_alt_rounded), text: 'Complaint List'),
              Tab(icon: Icon(Icons.add), text: 'Add Complaint'),
            ],
          ),
        ),
        body: TabBarView(children: [const ComplaintListUI(), AddComplaintUI()]),
      ),
    );
  }
}


class ComplaintListUI extends StatelessWidget {
  const ComplaintListUI({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ComplaintController());
    return Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE5EFA9), Color(0xFFFFFFFF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child:
        Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.complaints.isEmpty) {
            return const Center(child: Text('No complaints found'));
          }
          return
            RefreshIndicator(
              onRefresh: controller.fetchComplaints,
              child:
              ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.complaints.length,
                itemBuilder: (context, index) {
                  final c = controller.complaints[index];
                  return _buildComplaintCard(
                    id: c.complaintNo ?? "N/A",
                    status: c.status ?? "",
                    location: c.locality ?? "N/A",
                    engineer: c.firstName ?? "Not Assigned",
                    issue: c.description ?? "N/A",
                  );
                },
              ),
            );
        },)

    );
  }

  Widget _buildComplaintCard({
    required String id,
    required String status,
    required String location,
    required String engineer,
    required String issue,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF5AC26D), Color(0xFFF4DA07)],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(2, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                "assets/image/work user.png",
                height: 50,
                width: 50,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Complaint ID: $id",
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 2),
                  Text("Location: $location"),
                  Text("Engineer: $engineer"),
                  Text("Issue: $issue"),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    status == 'Completed' ? Color(0xFF5AC26D) : Colors.teal,
                    status == 'Completed' ? Color(0xFF5AC26D) : Color(
                        0xFF5AC26D),
                  ],
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                status,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

}


class AddComplaintUI extends StatelessWidget {
  AddComplaintUI({super.key});
  final ComplaintController2 controller = Get.put(ComplaintController2());
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE5EFA9), Color(0xFFFFFFFF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildLabel("Name"),
              _buildTextField("Enter Customer Name", controller.nameController,
                  Icons.person, keyboardType: TextInputType.name),

              _buildLabel("Address"),
              _buildTextField("Enter Address", controller.addressController,
                  Icons.location_on, keyboardType: TextInputType.streetAddress),

              _buildLabel("Pin code"),
              _buildTextField("Enter Pin code", controller.pinController,
                  Icons.pin, maxLength: 6, keyboardType: TextInputType.number),

              _buildLabel("Mobile Number"),
              _buildTextField("Enter Mobile Number", controller.mobileController,
                  Icons.phone, maxLength: 10, keyboardType: TextInputType.phone),

              _buildLabel("Issue"),
              _buildTextField("Enter Problem", controller.issueController,
                  Icons.description,
                  maxLength: 200, keyboardType: TextInputType.multiline),

              _buildLabel("Product"),
              _buildTextField("Enter Product", controller.productController,
                  Icons.shopping_bag,
                  keyboardType: TextInputType.text),

              _buildLabel("Serial Number"),
              _buildTextField("Enter Serial Number", controller.serialController,
                  Icons.confirmation_number,
                  keyboardType: TextInputType.text),

              _buildLabel("Purchase Date"),
              Obx(() => TextFormField(
                controller: TextEditingController(
                    text: controller.purchaseDate.value),
                readOnly: true,
                onTap: () => _selectDate(context),
                decoration: _inputDecoration("Select Date",
                    icon: Icons.calendar_today),
              )),



              const SizedBox(height: 30),

              Obx(() => _buildSubmitButton(size)),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 6, top: 8),
    child: Text(
      text,
      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
    ),
  );

  InputDecoration _inputDecoration(String hint, {required IconData icon}) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: Colors.black),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Color(0xFF5AC26D)),
      ),
    );
  }

  Widget _buildTextField(
      String hint, TextEditingController textController, IconData icon,
      {int? maxLength, TextInputType keyboardType = TextInputType.text}) {
    return TextFormField(
      controller: textController,
      maxLength: maxLength,
      keyboardType: keyboardType,
      decoration: _inputDecoration(hint, icon: icon).copyWith(counterText: ""),
    );
  }
  Widget _buildSubmitButton(Size size) {
    return SizedBox(
      width: double.infinity,
      height: size.height * 0.055,
      child: ElevatedButton(
        onPressed:
        controller.isLoading.value ? null : controller.submitComplaint,
        style: ElevatedButton.styleFrom(
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
        ),
        child: Ink(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF5AC26D), Color(0xFFF4DA07)],
            ),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Center(
            child: controller.isLoading.value
                ? const CircularProgressIndicator(color: Colors.white)
                : const Text(
              "Submit",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      controller
          .setPurchaseDate("${picked.day}/${picked.month}/${picked.year}");
    }
  }
}


