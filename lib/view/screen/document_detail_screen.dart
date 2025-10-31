import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class DocumentDetailScreen extends StatelessWidget {
  final Map<String, dynamic> document;

  const DocumentDetailScreen({super.key, required this.document});

  final Color primaryColor = const Color(0xFF5AC26D);
  final Color secondaryColor = const Color(0xFFF4DA07);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Document Details',style: TextStyle(color: Colors.black),),
        backgroundColor: Color(0xFFE5EFA9),

      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE5EFA9), Color(0xFFFFFFFF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        constraints: BoxConstraints.expand(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: document['file_path'] != null
                      ? Image.file(
                    File(document['file_path']),
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  )
                      : Container(
                    height: 200,
                    width: double.infinity,
                    color: Colors.grey.shade200,
                    child: const Icon(Icons.insert_drive_file,
                        size: 100, color: Colors.grey),
                  ),
                ),
              ),
              const SizedBox(height: 20),


              _infoCard("Category", document['category'] ?? ''),
              _infoCard("Customer Name", document['customer_name'] ?? '', ),
              _infoCard("Date of Upload", document['purchase_date'] ?? '', ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _infoCard(String title, String value,) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        // gradient: LinearGradient(
        //   colors: [startColor, endColor],
        //   begin: Alignment.topLeft,
        //   end: Alignment.bottomRight,
        // ),
        borderRadius: BorderRadius.circular(12),

      ),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "$title: ",
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(fontSize: 16, color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
