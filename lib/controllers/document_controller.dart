import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

// ------------------ LOCAL DATABASE HELPER ------------------
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('documents.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final fullPath = path.join(dbPath, filePath);
    return await openDatabase(fullPath, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE documents(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        customer_name TEXT,
        purchase_date TEXT,
        category TEXT,
        file_path TEXT,
        uploaded_at TEXT
      )
    ''');
  }

  Future<int> insertDocument(Map<String, dynamic> doc) async {
    final db = await instance.database;
    return await db.insert('documents', doc);
  }

  Future<List<Map<String, dynamic>>> getDocuments() async {
    final db = await instance.database;
    return await db.query('documents', orderBy: "uploaded_at DESC");
  }
}

// ------------------ DOCUMENT CONTROLLER ------------------
class DocumentController extends GetxController {
  final nameController = TextEditingController();
  final dateController = TextEditingController();
  final selectedImage = Rx<File?>(null);
  final isUploading = false.obs;
  final documentsList = <Map<String, dynamic>>[].obs;

  final DatabaseHelper dbHelper = DatabaseHelper.instance;

  @override
  void onInit() {
    super.onInit();
    fetchDocuments();
  }

  Future<void> pickImage() async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        final tempImage = File(pickedFile.path);

        final appDir = await getApplicationDocumentsDirectory();

        final fileName = path.basename(pickedFile.path);
        final savedImage = await tempImage.copy('${appDir.path}/$fileName');

        selectedImage.value = savedImage;
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to pick image: $e");
    }
  }

  Future<void> uploadDocument(String category) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      Get.snackbar("Error", "User not logged in");
      return;
    }
    if (nameController.text.isEmpty ||
        dateController.text.isEmpty ||
        selectedImage.value == null) {
      Get.snackbar("Error", "Please fill all fields and select image");
      return;
    }

    try {
      isUploading(true);
      final data = {
        "customer_name": nameController.text,
        "purchase_date": dateController.text,
        "category": category,
        "file_path": selectedImage.value!.path, // permanent path
        "uploaded_at": Timestamp.now(),
      };

      final docRef = await FirebaseFirestore.instance
          .collection("documents")
          .doc(user.uid)
          .collection(category.toLowerCase())
          .add(data);

      await dbHelper.insertDocument({
        "customer_name": nameController.text,
        "purchase_date": dateController.text,
        "category": category,
        "file_path": selectedImage.value!.path,
        "uploaded_at": DateTime.now().toIso8601String(),
      });

      await fetchDocuments();
      Get.back();
      Get.snackbar(
        "Success",
        "Document uploaded successfully!",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green.withOpacity(0.8),
        colorText: Colors.white,
      );
      nameController.clear();
      dateController.clear();
      selectedImage.value = null;
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isUploading(false);
    }
  }
  Future<void> fetchDocuments() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    try {
      final List<Map<String, dynamic>> allDocs = [];
      final List<String> categories = [
        "Aadhaar",
        "Invoice",
        "Document",
        "Vehicle",
      ];
      for (final cat in categories) {
        final snapshot =
            await FirebaseFirestore.instance
                .collection("documents")
                .doc(user.uid)
                .collection(cat.toLowerCase())
                .get();

        for (var doc in snapshot.docs) {
          final data = doc.data();

          final localPath = data["file_path"] ?? "";
          if (localPath.isNotEmpty && File(localPath).existsSync()) {
            allDocs.add({
              "id": doc.id,
              "category": cat,
              "customer_name": data["customer_name"] ?? "",
              "purchase_date": data["purchase_date"] ?? "",
              "file_path": localPath,
            });
          }
        }
      }
      documentsList.assignAll(allDocs);
    } catch (e) {
      print("Error fetching documents: $e");
    }
  }
  Future<void> deleteDocument(Map<String, dynamic> doc) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      final category = doc['category'] ?? '';
      final docId = doc['id'];
      await FirebaseFirestore.instance
          .collection("documents")
          .doc(user.uid)
          .collection(category.toLowerCase())
          .doc(docId)
          .delete();
      final localPath = doc['file_path'];
      if (localPath != null && File(localPath).existsSync()) {
        await File(localPath).delete();
      }
      documentsList.remove(doc);
      Get.snackbar("Success", "Document deleted successfully!");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}
