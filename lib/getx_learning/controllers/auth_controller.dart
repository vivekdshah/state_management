// lib/controllers/auth_controller.dart
import 'package:get/get.dart';

import '../services/storage_service.dart';

class AuthController extends GetxController {
  final isLoggedIn = false.obs;
  final userName = ''.obs;

  // The service is already registered, so find works immediately
  final StorageService _storage = Get.find<StorageService>();

  @override
  void onInit() {
    super.onInit();
    final saved = _storage.userName;
    if (saved != null) {
      userName.value = saved;
      isLoggedIn.value = true;
    }
  }

  Future<void> login(String name) async {
    await _storage.saveUserName(name);
    userName.value = name;
    isLoggedIn.value = true;
  }

  @override
  void onClose() {
    print('AuthController disposed');
    super.onClose();
  }
}
