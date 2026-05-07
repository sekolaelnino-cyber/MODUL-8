// ============================================================
// FAVORITES CONTROLLER
// ============================================================
import 'package:get/get.dart';

class FavoritesController extends GetxController {
  final RxList<Map<String, dynamic>> favorites = <Map<String, dynamic>>[
    {'title': 'Flutter Tips & Tricks',   'category': 'Kode',   'color': 0xFF6C63FF},
    {'title': 'Dark Mode Palettes',       'category': 'Desain', 'color': 0xFF577590},
    {'title': 'Lo-Fi Beats Collection',   'category': 'Musik',  'color': 0xFF43B89C},
  ].obs;

  final sortAscending = true.obs;

  void removeItem(int index) {
    final title = favorites[index]['title'];
    favorites.removeAt(index);
    Get.snackbar(
      'Dihapus',
      '"$title" dihapus dari favorit',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void toggleSort() {
    sortAscending.toggle();
    if (sortAscending.value) {
      favorites.sort((a, b) => (a['title'] as String).compareTo(b['title'] as String));
    } else {
      favorites.sort((a, b) => (b['title'] as String).compareTo(a['title'] as String));
    }
  }

  void clearAll() {
    favorites.clear();
    Get.snackbar('Dikosongkan', 'Semua favorit telah dihapus',
        snackPosition: SnackPosition.BOTTOM);
  }
}
