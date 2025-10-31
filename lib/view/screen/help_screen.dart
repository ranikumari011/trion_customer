import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final faqs = [
      {
        'question': 'How can I raise a complaint?',
        'answer': 'Go to “My Complaints” and tap on “New Complaint”.',
      },
      {
        'question': 'How long does it take to resolve an issue?',
        'answer': 'Usually within 24–48 hours depending on the issue type.',
      },
      {
        'question': 'Can I edit my complaint after submission?',
        'answer': 'You can update details before it is reviewed by support.',
      },
      {
        'question': 'Where can I track my complaint status?',
        'answer': 'Check “My Complaints” section in the app.',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFE5EFA9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF5AC26D),
        title: const Text(
          'Help Center',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // _buildSectionTitle('Need Help?'),
            const SizedBox(height: 0),
            // _buildSupportOptions(),
            const SizedBox(height: 0),
            _buildSectionTitle('Frequently Asked Questions'),
            const SizedBox(height: 10),
            ...faqs.map(
              (faq) => _buildFAQItem(faq['question']!, faq['answer']!),
            ),
            const SizedBox(height: 30),
            Center(
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Get.snackbar('Redirecting', 'Opening complaint form...');

                  },
                  label: const Text(
                    ' New Complaint',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5AC26D),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    shadowColor: Colors.black26,
                    elevation: 4,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Color(0xFF5AC26D),
      ),
    );
  }

  // Widget _buildSupportOptions() {
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.spaceAround,
  //     children: [
  //       _supportCard(Icons.call, 'Call Us', '1800-123-456'),
  //       _supportCard(Icons.email, 'Email', 'support@yourapp.com'),
  //       _supportCard(Icons.chat, 'Chat', 'Live Support'),
  //     ],
  //   );
  // }

  // Widget _supportCard(IconData icon, String title, String subtitle) {
  //   return Expanded(
  //     child: Container(
  //       margin: const EdgeInsets.symmetric(horizontal: 5),
  //       padding: const EdgeInsets.all(12),
  //       decoration: BoxDecoration(
  //         color: const Color(0xFFFFFFFF), // white card
  //         borderRadius: BorderRadius.circular(15),
  //         boxShadow: [
  //           BoxShadow(
  //             color: Colors.black12,
  //             blurRadius: 6,
  //             offset: const Offset(0, 3),
  //           ),
  //         ],
  //       ),
  //       child: Column(
  //         children: [
  //           Icon(icon, color: const Color(0xFF5AC26D), size: 28),
  //           const SizedBox(height: 6),
  //           Text(
  //             title,
  //             style: const TextStyle(
  //               fontWeight: FontWeight.w600,
  //               color: Color(0xFF03396A),
  //             ),
  //           ),
  //           Text(
  //             subtitle,
  //             textAlign: TextAlign.center,
  //             style: const TextStyle(fontSize: 12, color: Colors.grey),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget _buildFAQItem(String question, String answer) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Theme(
        data: ThemeData().copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          iconColor: const Color(0xFF5AC26D),
          collapsedIconColor: const Color(0xFF5AC26D),
          title: Text(
            question,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Color(0xFF03396A),
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                answer,
                style: const TextStyle(color: Colors.black87, height: 1.4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
