// ============================================================
// EXPLORE CONTROLLER
// ============================================================
import 'package:get/get.dart';

class ExploreController extends GetxController {
  final searchQuery   = ''.obs;
  final selectedCategory = 0.obs;
  final isSearching   = false.obs;

  final categories = ['Semua', 'Desain', 'Kode', 'Musik', 'Foto'].obs;

  final RxList<Map<String, dynamic>> items = <Map<String, dynamic>>[
    {'title': 'Flutter Tips & Tricks',   'category': 'Kode',   'likes': 245, 'color': 0xFF6C63FF},
    {'title': 'UI Gradients 2025',        'category': 'Desain', 'likes': 189, 'color': 0xFFFF6584},
    {'title': 'Lo-Fi Beats Collection',   'category': 'Musik',  'likes': 312, 'color': 0xFF43B89C},
    {'title': 'Street Photography Guide', 'category': 'Foto',   'likes': 98,  'color': 0xFFF9C74F},
    {'title': 'Dark Mode Palettes',       'category': 'Desain', 'likes': 421, 'color': 0xFF577590},
    {'title': 'GetX State Management',    'category': 'Kode',   'likes': 178, 'color': 0xFFE07A5F},
  ].obs;

  List<Map<String, dynamic>> get filteredItems {
    final cat = categories[selectedCategory.value];
    return items.where((item) {
      final matchCat   = cat == 'Semua' || item['category'] == cat;
      final matchQuery = searchQuery.isEmpty ||
          (item['title'] as String).toLowerCase().contains(searchQuery.value.toLowerCase());
      return matchCat && matchQuery;
    }).toList();
  }

  void setCategory(int index) => selectedCategory.value = index;
  void setSearch(String q)     => searchQuery.value = q;
}
