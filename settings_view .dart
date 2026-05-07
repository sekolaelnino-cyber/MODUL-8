// ============================================================
// SETTINGS VIEW
// ============================================================
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
          children: [
            const Text('Pengaturan',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5)),
            const SizedBox(height: 28),
            _sectionLabel('Tampilan'),
            _darkModeToggle(),
            const SizedBox(height: 12),
            _fontSizeSlider(),
            const SizedBox(height: 24),
            _sectionLabel('Preferensi'),
            _notificationToggle(),
            const SizedBox(height: 12),
            _languagePicker(),
            const SizedBox(height: 36),
            _resetButton(),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(text,
          style: const TextStyle(
              color: Color(0xFF6C63FF),
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2)),
    );
  }

  Widget _settingCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }

  Widget _darkModeToggle() {
    return _settingCard(
      child: Row(
        children: [
          const Icon(Icons.dark_mode_rounded,
              color: Color(0xFF6C63FF), size: 22),
          const SizedBox(width: 14),
          const Expanded(
              child: Text('Mode Gelap',
                  style: TextStyle(color: Colors.white, fontSize: 15))),
          Obx(() => Switch(
                value: controller.isDarkMode.value,
                onChanged: (_) => controller.toggleDarkMode(),
                activeColor: const Color(0xFF6C63FF),
              )),
        ],
      ),
    );
  }

  Widget _notificationToggle() {
    return _settingCard(
      child: Row(
        children: [
          const Icon(Icons.notifications_rounded,
              color: Color(0xFFF9C74F), size: 22),
          const SizedBox(width: 14),
          const Expanded(
              child: Text('Notifikasi',
                  style: TextStyle(color: Colors.white, fontSize: 15))),
          Obx(() => Switch(
                value: controller.notificationsOn.value,
                onChanged: (_) => controller.toggleNotifications(),
                activeColor: const Color(0xFF6C63FF),
              )),
        ],
      ),
    );
  }

  Widget _fontSizeSlider() {
    return _settingCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.text_fields_rounded,
                  color: Color(0xFF43B89C), size: 22),
              const SizedBox(width: 14),
              const Expanded(
                  child: Text('Ukuran Font',
                      style: TextStyle(color: Colors.white, fontSize: 15))),
              Obx(() => Text('${controller.fontSize.value.toInt()}pt',
                  style: const TextStyle(
                      color: Color(0xFF43B89C),
                      fontWeight: FontWeight.w700))),
            ],
          ),
          Obx(() => Slider(
                value: controller.fontSize.value,
                min: 10, max: 22, divisions: 12,
                activeColor: const Color(0xFF43B89C),
                inactiveColor: const Color(0xFF2D2D44),
                onChanged: controller.setFontSize,
              )),
        ],
      ),
    );
  }

  Widget _languagePicker() {
    return _settingCard(
      child: Row(
        children: [
          const Icon(Icons.language_rounded,
              color: Color(0xFFFF6584), size: 22),
          const SizedBox(width: 14),
          const Expanded(
              child: Text('Bahasa',
                  style: TextStyle(color: Colors.white, fontSize: 15))),
          Obx(() => DropdownButton<String>(
                value: controller.language.value,
                dropdownColor: const Color(0xFF1A1A2E),
                style: const TextStyle(color: Color(0xFF8B8FA8), fontSize: 13),
                underline: const SizedBox(),
                icon: const Icon(Icons.expand_more_rounded,
                    color: Color(0xFF8B8FA8), size: 20),
                items: controller.languages
                    .map((l) => DropdownMenuItem(value: l, child: Text(l)))
                    .toList(),
                onChanged: (v) => controller.setLanguage(v!),
              )),
        ],
      ),
    );
  }

  Widget _resetButton() {
    return OutlinedButton.icon(
      onPressed: controller.resetSettings,
      icon: const Icon(Icons.restart_alt_rounded, size: 18),
      label: const Text('Reset ke Default'),
      style: OutlinedButton.styleFrom(
        foregroundColor: const Color(0xFFFF6584),
        side: const BorderSide(color: Color(0xFFFF6584)),
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(
            fontSize: 15, fontWeight: FontWeight.w700),
      ),
    );
  }
}
