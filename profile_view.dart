// ============================================================
// PROFILE VIEW
// ============================================================
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: Column(
            children: [
              _buildAvatar(),
              const SizedBox(height: 20),
              _buildNameSection(),
              const SizedBox(height: 28),
              _buildStatsRow(),
              const SizedBox(height: 32),
              _buildSkillsSection(),
              const SizedBox(height: 24),
              _buildEditButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        Container(
          width: 100, height: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Color(0xFF6C63FF), Color(0xFFFF6584)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                  color: const Color(0xFF6C63FF).withOpacity(0.5),
                  blurRadius: 24,
                  offset: const Offset(0, 8)),
            ],
          ),
          child: const Icon(Icons.person_rounded, color: Colors.white, size: 54),
        ),
        Container(
          width: 28, height: 28,
          decoration: const BoxDecoration(
              color: Color(0xFF43B89C), shape: BoxShape.circle),
          child: const Icon(Icons.check, color: Colors.white, size: 16),
        ),
      ],
    );
  }

  Widget _buildNameSection() {
    return Column(
      children: [
        Obx(() => Text(controller.name.value,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w800))),
        const SizedBox(height: 6),
        Obx(() => Text(controller.role.value,
            style: const TextStyle(color: Color(0xFF6C63FF), fontSize: 14))),
        const SizedBox(height: 4),
        Obx(() => Text(controller.email.value,
            style: const TextStyle(color: Color(0xFF8B8FA8), fontSize: 13))),
      ],
    );
  }

  Widget _buildStatsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _statChip('Pengikut', controller.followers),
        _divider(),
        _statChip('Mengikuti', controller.following),
        _divider(),
        _statChip('Postingan', controller.posts),
      ],
    );
  }

  Widget _statChip(String label, RxInt value) {
    return Column(
      children: [
        Obx(() => Text('${value.value}',
            style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w800))),
        const SizedBox(height: 4),
        Text(label,
            style: const TextStyle(color: Color(0xFF8B8FA8), fontSize: 13)),
      ],
    );
  }

  Widget _divider() => Container(
      width: 1, height: 40, color: const Color(0xFF2D2D44));

  Widget _buildSkillsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Keahlian',
            style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700)),
        const SizedBox(height: 16),
        ...controller.skills.map((skill) => _skillBar(skill)),
      ],
    );
  }

  Widget _skillBar(Map<String, String> skill) {
    final pct = double.parse(skill['level']!.replaceAll('%', '')) / 100;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(skill['label']!,
                  style: const TextStyle(color: Colors.white, fontSize: 14)),
              Text(skill['level']!,
                  style: const TextStyle(
                      color: Color(0xFF6C63FF),
                      fontWeight: FontWeight.w600,
                      fontSize: 13)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: LinearProgressIndicator(
              value: pct,
              minHeight: 8,
              backgroundColor: const Color(0xFF2D2D44),
              valueColor:
                  const AlwaysStoppedAnimation<Color>(Color(0xFF6C63FF)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEditButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: controller.toggleEdit,
        icon: const Icon(Icons.edit_rounded, size: 18),
        label: const Text('Edit Profil'),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF6C63FF),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(
              fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
