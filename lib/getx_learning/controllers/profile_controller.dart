// lib/controllers/profile_controller.dart
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final bio = 'Flutter developer'.obs;

  void updateBio(String value) => bio.value = value;

  @override
  void onInit() {
    super.onInit();
    print('ProfileController created');
  }

  @override
  void onClose() {
    print('ProfileController disposed');
    super.onClose();
  }
}
