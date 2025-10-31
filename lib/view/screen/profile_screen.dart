import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'complaints_screen.dart';
import 'edit_profile_screen.dart';
import 'help_screen.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _createProfileIfMissing(User user) async {
    final docRef = FirebaseFirestore.instance.collection('users').doc(user.uid);
    final doc = await docRef.get();
    if (!doc.exists) {
      await docRef.set({
        'uid': user.uid,
        'name': user.displayName ?? 'User',
        'email': user.email ?? '',
        'phone': user.phoneNumber ?? '',
        'address': '',
        'photo': '',
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final size = MediaQuery.of(context).size;
    if (user == null) {
      return const Center(child: Text("No user logged in"));
    }
    _createProfileIfMissing(user);
    return Scaffold(
      backgroundColor: Colors.white,
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text("No profile data found"));
          }
          final userData = snapshot.data!.data() as Map<String, dynamic>;
          return SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(top: 60, bottom: 40),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFE5EFA9), Color(0xFFE5EFA9)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "My Profile",
                        style: TextStyle(
                          fontSize: size.width * 0.07,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 20),
                      CircleAvatar(
                        radius: size.width * 0.14,
                        backgroundColor: Colors.white,
                        backgroundImage: (userData['photo'] != null && userData['photo'] != '')
                            ? (userData['photo'].toString().startsWith('/')
                            ? FileImage(File(userData['photo']))
                            : NetworkImage(userData['photo']) as ImageProvider)
                            : const AssetImage("assets/image/profile.png"),
                      ),

                      const SizedBox(height: 12),
                      Text(
                        userData['name'] ?? '',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        userData['phone'] ?? '',
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 10),
                      // // 🔹 Masked Password Display (for UI look)
                      // Padding(
                      //   padding: const EdgeInsets.symmetric(horizontal: 40),
                      //   child: Container(
                      //     padding: const EdgeInsets.symmetric(
                      //         vertical: 10, horizontal: 20),
                      //     decoration: BoxDecoration(
                      //       color: Colors.white,
                      //       borderRadius: BorderRadius.circular(12),
                      //       boxShadow: [
                      //         BoxShadow(
                      //           color: Colors.black12,
                      //           blurRadius: 5,
                      //           offset: const Offset(0, 2),
                      //         ),
                      //       ],
                      //     ),
                      //     child: Row(
                      //       mainAxisAlignment: MainAxisAlignment.center,
                      //       children: const [
                      //         Icon(Icons.lock, color: Colors.green),
                      //         SizedBox(width: 10),
                      //         Text(
                      //           "Password: ••••••••",
                      //           style: TextStyle(
                      //             fontSize: 16,
                      //             fontWeight: FontWeight.w500,
                      //             color: Colors.black87,
                      //           ),
                      //         ),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      ProfileMenuItem(
                        icon: Icons.edit,
                        title: "Edit Profile",
                        onTap: () => Get.to(() => EditProfileScreen(documentId: user.uid,)),
                      ),
                       ProfileMenuItem(
                        icon: Icons.book,
                        title: "Complaints",
                        onTap: () => Get.to(() => const ComplaintScreen()),
                      ),
                      ProfileMenuItem(
                        icon: Icons.help_outline,
                        title: "Help",
                        onTap: () => Get.to(() => HelpCenterScreen()),
                      ),


                      ProfileMenuItem(
                        icon: Icons.logout,
                        title: "Log Out",
                        onTap: () async {
                          Get.defaultDialog(
                            title: "Confirm Logout",
                            middleText: "Are you sure you want to logout?",
                            backgroundColor: Colors.white,
                            radius: 15,
                            actions: [
                              TextButton(
                                onPressed: () => Get.back(),
                                child: const Text(
                                  "No",
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                              TextButton(
                                onPressed: () async {
                                  await FirebaseAuth.instance.signOut();
                                  Get.offAll(() => const LoginScreen());
                                },
                                child: const Text(
                                  "Yes",
                                  style: TextStyle(color: Colors.green),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }, 
      ),
    );
  }
}


class ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  const ProfileMenuItem({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        leading: CircleAvatar(
          radius: 22,
          backgroundColor: const Color(0xFFE5EFA9),
          child: Icon(icon, color: Colors.black87, size: 22),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap ?? () {},
      ),
    );
  }
}
