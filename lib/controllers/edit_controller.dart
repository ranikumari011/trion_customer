import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
class LocalDB {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'user_profile.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE user(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            phone TEXT,
            address TEXT,
            imagePath TEXT
          )
        ''');
      },
    );
  }
  static Future<void> insertUser(Map<String, dynamic> data) async {
    final db = await database;
    await db.insert('user', data, conflictAlgorithm: ConflictAlgorithm.replace);
  }
  static Future<void> saveUser(Map<String, dynamic> data) async {
    final db = await database;
    final users = await db.query('user');
    if (users.isEmpty) {
      await db.insert('user', data);
    } else {
      await db.update('user', data, where: 'id = ?', whereArgs: [users.first['id']]);
    }
  }

  static Future<Map<String, dynamic>?> getUser() async {
    final db = await database;
    final users = await db.query('user');
    if (users.isNotEmpty) {
      return users.first;
    }
    return null;
  }
}

class EditProfileController extends GetxController {
  final String documentId;
  EditProfileController(this.documentId);

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();

  var profileImage = Rx<File?>(null);
  var isLoading = false.obs;

  final picker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    loadProfileData();
  }

  Future<void> loadProfileData() async {
    isLoading.value = true;
    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(documentId)
          .get();

      if (doc.exists) {
        final data = doc.data()!;
        nameController.text = data['name'] ?? '';
        phoneController.text = data['phone'] ?? '';
        addressController.text = data['address'] ?? '';
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to load profile data: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      profileImage.value = File(pickedFile.path);

    }
  }
  Future<void> saveProfile() async {
    isLoading.value = true;
    try {
      await FirebaseFirestore.instance.collection('users').doc(documentId).update({
        'name': nameController.text,
        'phone': phoneController.text,
        'address': addressController.text,
        if (profileImage.value != null) 'photo': profileImage.value!.path,
      });
      Get.back();
      Get.snackbar(
        "Success",
        "Profile updated successfully!",
        backgroundColor: Colors.green.shade100,
        colorText: Colors.black,
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 2),
      );

      Get.back();
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to update profile: $e",
        backgroundColor: Colors.red.shade100,
        colorText: Colors.black,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }


}