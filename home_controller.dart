// ============================================================
// HOME CONTROLLER
// ============================================================
import 'package:get/get.dart';

class HomeController extends GetxController {
  // State reaktif
  final greeting     = 'Selamat Datang!'.obs;
  final userName     = 'Budi Santoso'.obs;
  final totalTasks   = 0.obs;
  final completedTasks = 0.obs;
  final isLoading    = false.obs;

  final List<Map<String, dynamic>> cards = [
    {'title': 'Desain UI', 'progress': 0.75, 'color': 0xFFFF6B6B},
    {'title': 'Backend API', 'progress': 0.45, 'color': 0xFF4ECDC4},
    {'title': 'Testing', 'progress': 0.20, 'color': 0xFFFFE66D},
    {'title': 'Deployment', 'progress': 0.05, 'color': 0xFF95E1D3},
  ];

  @override
  void onInit() {
    super.onInit();
    _loadData();
  }

  Future<void> _loadData() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 600));
    totalTasks.value = 12;
    completedTasks.value = 7;
    isLoading.value = false;
  }

  void refreshData() => _loadData();

  double get progressPercent =>
      totalTasks.value == 0 ? 0 : completedTasks.value / totalTasks.value;
}
