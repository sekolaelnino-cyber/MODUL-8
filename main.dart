// ============================================================
// MAIN SHELL — Bottom Navigation + GetMaterialApp setup
// ============================================================
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';

// ── Bottom Navigation Controller ───────────────────────────
class NavController extends GetxController {
  final currentIndex = 0.obs;

  final routes = [
    AppRoutes.home,
    AppRoutes.explore,
    AppRoutes.favorites,
    AppRoutes.profile,
    AppRoutes.settings,
  ];

  void changePage(int index) {
    if (currentIndex.value == index) return;
    currentIndex.value = index;
    Get.offAllNamed(routes[index]);
  }
}

class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Inisialisasi controller
    final nav = Get.put(NavController());

    // 2. JANGAN pakai Obx di sini (Hapus Obx yang membungkus Scaffold)
    return Scaffold(
      body: Navigator(
        key: Get.nestedKey(1),
        initialRoute: AppRoutes.home,
        onGenerateRoute: (settings) {
          final page = AppPages.pages.firstWhere(
              (p) => p.name == settings.name,
              orElse: () => AppPages.pages.first);
          page.binding?.dependencies();
          return PageRouteBuilder(
            pageBuilder: (_, __, ___) => page.page(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 250),
          );
        },
      ),
      // Navigasi bawah tetap memanggil fungsi _buildNavBar
      bottomNavigationBar: _buildNavBar(nav),
    );
  }

  // Bagian ini sudah benar karena Obx-nya ada di dalam _navItem
  Widget _buildNavBar(NavController nav) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF111124),
        border: Border(top: BorderSide(color: Color(0xFF2D2D44), width: 1)),
      ),
      child: SafeArea(
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(nav, 0, Icons.home_rounded, 'Beranda'),
              _navItem(nav, 1, Icons.explore_rounded, 'Jelajahi'),
              _navItem(nav, 2, Icons.favorite_rounded, 'Favorit'),
              _navItem(nav, 3, Icons.person_rounded, 'Profil'),
              _navItem(nav, 4, Icons.settings_rounded, 'Setelan'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(NavController nav, int index, IconData icon, String label) {
    // Obx di sini sudah BENAR karena memantau nav.currentIndex.value
    return Obx(() {
      final selected = nav.currentIndex.value == index;
      return GestureDetector(
        onTap: () => nav.changePage(index),
        behavior: HitTestBehavior.opaque,
        child: Container( // Pakai Container biasa dulu untuk testing
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: selected ? Colors.blue : Colors.grey),
              Text(label, style: TextStyle(color: selected ? Colors.blue : Colors.grey, fontSize: 10)),
            ],
          ),
        ),
      );
    });
  }
}
// ── Entry Point ─────────────────────────────────────────────
void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'GetX App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0D0D1A),
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFF6C63FF),
          secondary: const Color(0xFFFF6584),
        ),
      ),
      home: const AppShell(),
      getPages: AppPages.pages,
    );
  }
}
