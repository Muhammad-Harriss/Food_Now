import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {

  // ── Selected category index ───────────────────────────
  final RxInt selectedCategoryIndex = 0.obs;

  // ── Search query ──────────────────────────────────────
  final RxString searchQuery = ''.obs;

  // ── Categories ────────────────────────────────────────
  final List<String> categories = [
    'All',
    'Starters',
    'Salads',
    'Deals',
  ];

  // ── Food items ────────────────────────────────────────
  final RxList<Map<String, dynamic>> foodItems = <Map<String, dynamic>>[
    {
      'name'  : 'Classic Stack',
      'image' : 'assets/images/classic_stack.png',
      'rating': 4.9,
    },
    {
      'name'  : 'Savory Mayo Melt',
      'image' : 'assets/images/savory_mayo_melt.png',
      'rating': 4.5,
    },
    {
      'name'  : 'Pepperoni Supreme',
      'image' : 'assets/images/pepperoni_supreme.png',
      'rating': 5.0,
    },
    {
      'name'  : 'The Combo Craze',
      'image' : 'assets/images/combo_craze.png',
      'rating': 4.1,
    },
  ].obs;

  // ── Favourite indexes ─────────────────────────────────
  final RxList<int> favouriteIndexes = <int>[].obs;

  // ── Favourite food items (derived) ───────────────────
  List<Map<String, dynamic>> get favouriteItems => favouriteIndexes
      .map((index) => foodItems[index])
      .toList();

  // ── Select category ───────────────────────────────────
  void selectCategory(int index) {
    selectedCategoryIndex.value = index;
  }

  // ── Toggle favourite ──────────────────────────────────
  void toggleFavourite(int index) {
    if (favouriteIndexes.contains(index)) {
      favouriteIndexes.remove(index);
      Get.snackbar(
        '💔 Removed',
        '${foodItems[index]['name']} removed from favourites',
        snackPosition  : SnackPosition.BOTTOM,
        duration       : const Duration(seconds: 2),
        margin         : const EdgeInsets.all(12),
        borderRadius   : 12,
      );
    } else {
      favouriteIndexes.add(index);
      Get.snackbar(
        '❤️ Added',
        '${foodItems[index]['name']} added to favourites',
        snackPosition  : SnackPosition.BOTTOM,
        duration       : const Duration(seconds: 2),
        margin         : const EdgeInsets.all(12),
        borderRadius   : 12,
      );
    }
  }

  bool isFavourite(int index) => favouriteIndexes.contains(index);

  // ── Update search query ───────────────────────────────
  void onSearchChanged(String value) {
    searchQuery.value = value;
  }

  // ── Navigate to item detail ───────────────────────────
  void onFoodCardTap(int index) {
    if (index == 3) {
      Get.toNamed('/combo-detail', arguments: foodItems[index]);
    } else {
      Get.toNamed('/item-detail', arguments: foodItems[index]);
    }
  }
}