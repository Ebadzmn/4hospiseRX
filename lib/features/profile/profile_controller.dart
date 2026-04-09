import 'package:get/get.dart';

class ProfileController extends GetxController {
  final userName = 'Dr. Sarah Chen'.obs;
  final userRole = 'Clinical Pharmacist'.obs;
  final notificationsEnabled = true.obs;

  void toggleNotifications(bool value) {
    notificationsEnabled.value = value;
  }
}
