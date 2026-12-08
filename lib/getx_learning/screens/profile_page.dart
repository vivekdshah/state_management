// lib/screens/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/profile_controller.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() => Text('Name: ${auth.userName.value}')),
            Obx(() => Text('Bio: ${controller.bio.value}')),
            ElevatedButton(
              onPressed: () => controller.updateBio('Senior Flutter dev'),
              child: const Text('Update bio'),
            ),
            ElevatedButton(
              onPressed: Get.back,
              child: const Text('Go back'),
            ),
          ],
        ),
      ),
    );
  }
}