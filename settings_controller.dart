// ============================================================
// SETTINGS CONTROLLER
// ============================================================
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class SettingsController extends GetxController {
  final isDarkMode        = true.obs;
  final notificationsOn   = true.obs;
  final language          = 'Bahasa Indonesia'.obs;
  final fontSize          = 14.0.obs;

  final languages = ['Bahasa Indonesia', 'English', '日本語', 'العربية'];

  void toggleDarkMode() {
    isDarkMode.toggle();
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }

  void toggleNotifications()       => notificationsOn.toggle();
  void setLanguage(String lang)    => language.value = lang;
  void setFontSize(double size)    => fontSize.value = size;

  void resetSettings() {
    isDarkMode.value      = true;
    notificationsOn.value = true;
    language.value        = 'Bahasa Indonesia';
    fontSize.value        = 14.0;
    Get.snackbar('Reset', 'Pengaturan telah dikembalikan ke default',
        snackPosition: SnackPosition.BOTTOM);
  }
}
