// ============================================================
// PROFILE CONTROLLER
// ============================================================
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final name        = 'Budi Santoso'.obs;
  final email       = 'budi@example.com'.obs;
  final role        = 'Flutter Developer'.obs;
  final avatarUrl   = ''.obs;
  final followers   = 1240.obs;
  final following   = 380.obs;
  final posts       = 56.obs;
  final isEditing   = false.obs;

  final List<Map<String, String>> skills = [
    {'label': 'Flutter', 'level': '90%'},
    {'label': 'Dart',    'level': '85%'},
    {'label': 'GetX',    'level': '80%'},
    {'label': 'Firebase','level': '70%'},
  ];

  void toggleEdit() => isEditing.toggle();

  void saveProfile({required String newName, required String newEmail}) {
    name.value  = newName;
    email.value = newEmail;
    isEditing.value = false;
    Get.snackbar(
      'Berhasil',
      'Profil berhasil diperbarui',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
