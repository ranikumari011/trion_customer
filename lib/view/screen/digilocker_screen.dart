import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trion_customer/view/screen/upload_documents_screen.dart';
import '../../controllers/document_controller.dart';
import 'document_detail_screen.dart';

class DigilockerScreen extends StatefulWidget {
  final int initialTabIndex;

  const DigilockerScreen({super.key, this.initialTabIndex = 0});

  @override
  State<DigilockerScreen> createState() => _DigilockerScreenState();
}

class _DigilockerScreenState extends State<DigilockerScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<String> categories = ["Aadhaar", "Invoice", "Document", "Vehicle"];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: categories.length,
      vsync: this,
      initialIndex: widget.initialTabIndex,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          'My Documents',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Colors.black,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          dividerColor: Colors.transparent,
          indicatorColor: const Color(0xFF000000),
          labelColor: const Color(0xFF000000),
          unselectedLabelColor: const Color(0xFF5AC26D),
          tabs: const [
            Tab(icon: Icon(Icons.credit_card), text: 'Aadhaar'),
            Tab(icon: Icon(Icons.receipt_long), text: 'Invoice'),
            Tab(icon: Icon(Icons.insert_drive_file), text: 'Document'),
            Tab(icon: Icon(Icons.directions_car), text: 'Vehicle'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          DocumentTabContent(category: 'Aadhaar'),
          DocumentTabContent(category: 'Invoice'),
          DocumentTabContent(category: 'Document'),
          DocumentTabContent(category: 'Vehicle'),
        ],
      ),
    );
  }
}

class DocumentTabContent extends StatelessWidget {
  final String category;

  const DocumentTabContent({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return const Center(child: Text("Please login to view documents"));
    }
    final DocumentController controller = Get.put(DocumentController());
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFE5EFA9), Color(0xFFFFFFFF)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 40),
            Expanded(
              child: Obx(() {
                if (controller.documentsList.isEmpty) {
                  return const Center(child: Text("No documents uploaded yet"));
                }

                final docs =
                    controller.documentsList
                        .where((doc) => doc['category'] == category)
                        .toList();

                if (docs.isEmpty) {
                  return const Center(child: Text("No documents uploaded yet"));
                }

                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final doc = docs[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child:
                                  doc['file_path'] != null
                                      ? Image.file(
                                        File(doc['file_path']),
                                        height: 40,
                                        width: 40,
                                        fit: BoxFit.cover,
                                      )
                                      : const Icon(Icons.insert_drive_file),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Document: ${doc['category'] ?? ''}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "Date of Upload: ${doc['purchase_date'] ?? ''}",
                                  style: const TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.to(() => DocumentDetailScreen(document: doc));
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF2DB53C),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                "View",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
            ),

            const SizedBox(height: 0),
            Padding(
              padding: const EdgeInsets.only(bottom: 35),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      Get.to(() => UploadDocumentScreen(category: category));
                    },
                    icon: const Icon(Icons.add, color: Colors.white),
                    label: const Text('Add Document'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5AC26D),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                      elevation: 4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//
// Row(
// mainAxisAlignment: MainAxisAlignment.spaceBetween,
// children: [
//
// GestureDetector(
// onTap: () {
// Get.to(() => DocumentDetailScreen(document: doc));
// },
// child: Container(
// padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
// decoration: BoxDecoration(
// color: const Color(0xFF2DB53C),
// borderRadius: BorderRadius.circular(8),
// boxShadow: const [
// BoxShadow(
// color: Colors.black26,
// blurRadius: 4,
// offset: Offset(0, 2),
// ),
// ],
// ),
// child: const Text(
// "View",
// style: TextStyle(
// color: Colors.white,
// fontWeight: FontWeight.bold,
// fontSize: 14,
// ),
// ),
// ),
// ),
// GestureDetector(
// onLongPress: () {
// controller.deleteDocument(doc);
// },
// child: Container(
// padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
// decoration: BoxDecoration(
// color: Colors.redAccent,
// borderRadius: BorderRadius.circular(8),
// boxShadow: const [
// BoxShadow(
// color: Colors.black26,
// blurRadius: 4,
// offset: Offset(0, 2),
// ),
// ],
// ),
// child: const Text(
// "Delete",
// style: TextStyle(
// color: Colors.white,
// fontWeight: FontWeight.bold,
// fontSize: 14,
// ),
// ),
// ),
// ),
// ],
// )
