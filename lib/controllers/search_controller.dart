import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Controller extends GetxController {
  TextEditingController searchController = TextEditingController();

  var allProducts = <Map<String, String>>[].obs;
  var filteredProducts = <Map<String, String>>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    allProducts.value = [
      {
        "title": "32INCH (80CM) LE 32TGNFL",
        "price": "₹11,900.00",
        "image": "assets/image/tv.png"
      },
      {
        "title": "DIR 1021 SAPPHIRE",
        "price": "₹899.00",
        "image": "assets/image/sapp.png"
      },
      {
        "title": "SEMI AUTOMATIC",
        "price": "₹16,500.00",
        "image": "assets/image/shpphire.png"
      },
    ];

    // Initially, keep filteredProducts empty
    filteredProducts.clear();
  }

  void filterSearch(String query) {
    if (query.isEmpty) {
      filteredProducts.clear(); // ✅ clear results if query is empty
    } else {
      final results = allProducts.where((product) {
        final title = product["title"]!.toLowerCase();
        return title.contains(query.toLowerCase());
      }).toList();

      filteredProducts.assignAll(results);
    }
  }
}
