// ============================================================
// FAVORITES VIEW
// ============================================================
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/favorites_controller.dart';

class FavoritesView extends GetView<FavoritesController> {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTopBar(),
            Expanded(child: _buildList()),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
      child: Row(
        children: [
          const Expanded(
            child: Text('Favorit',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5)),
          ),
          IconButton(
            onPressed: controller.toggleSort,
            icon: const Icon(Icons.sort_rounded, color: Color(0xFF6C63FF)),
          ),
          IconButton(
            onPressed: () => Get.dialog(_confirmClearDialog()),
            icon: const Icon(Icons.delete_sweep_rounded,
                color: Color(0xFFFF6584)),
          ),
        ],
      ),
    );
  }

  Widget _buildList() {
    return Obx(() {
      if (controller.favorites.isEmpty) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.favorite_border_rounded,
                  color: Color(0xFF2D2D44), size: 72),
              SizedBox(height: 16),
              Text('Belum ada favorit',
                  style: TextStyle(color: Color(0xFF8B8FA8), fontSize: 16)),
            ],
          ),
        );
      }
      return ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount: controller.favorites.length,
        itemBuilder: (context, index) {
          final item = controller.favorites[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Dismissible(
              key: ValueKey(item['title']),
              direction: DismissDirection.endToStart,
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 24),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF6584).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(Icons.delete_rounded,
                    color: Color(0xFFFF6584)),
              ),
              onDismissed: (_) => controller.removeItem(index),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A2E),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                      color: Color(item['color'] as int).withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48, height: 48,
                      decoration: BoxDecoration(
                        color: Color(item['color'] as int).withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.auto_awesome_rounded,
                          color: Color(item['color'] as int), size: 24),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item['title'] as String,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600)),
                          const SizedBox(height: 4),
                          Text(item['category'] as String,
                              style: const TextStyle(
                                  color: Color(0xFF8B8FA8), fontSize: 12)),
                        ],
                      ),
                    ),
                    const Icon(Icons.favorite_rounded,
                        color: Color(0xFFFF6584), size: 20),
                  ],
                ),
              ),
            ),
          );
        },
      );
    });
  }

  Widget _confirmClearDialog() {
    return AlertDialog(
      backgroundColor: const Color(0xFF1A1A2E),
      title: const Text('Hapus Semua',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
      content: const Text('Yakin ingin menghapus semua favorit?',
          style: TextStyle(color: Color(0xFF8B8FA8))),
      actions: [
        TextButton(
            onPressed: Get.back,
            child: const Text('Batal',
                style: TextStyle(color: Color(0xFF8B8FA8)))),
        ElevatedButton(
            onPressed: () {
              Get.back();
              controller.clearAll();
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF6584)),
            child: const Text('Hapus',
                style: TextStyle(color: Colors.white))),
      ],
    );
  }
}
