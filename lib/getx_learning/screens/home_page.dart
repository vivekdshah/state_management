import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/home_controller.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>(); // the permanent one

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Debounce demo
            TextField(
              controller: controller.searchTextController,
              onChanged: controller.onSearchChanged, // fires on every keystroke...
              decoration: const InputDecoration(
                labelText: 'Search (debounced 600 ms)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            Obx(() => controller.isLoading.value
                ? const LinearProgressIndicator()
                : const SizedBox(height: 4)),
            Expanded(
              child: Obx(() => ListView(
                children: controller.results
                    .map((r) => ListTile(title: Text(r)))
                    .toList(),
              )),
            ),
            const Divider(),
            // Ever and once demo
            Obx(() => Text('Counter: ${controller.counter.value}',
                style: const TextStyle(fontSize: 18))),
            ElevatedButton(
              onPressed: controller.incrementCounter,
              child: const Text('Increment (ever + once)'),
            ),
            const SizedBox(height: 8),
            // Interval demo
            Obx(() => Text('Taps: ${controller.tapCount.value}')),
            ElevatedButton(
              onPressed: controller.tap,
              child: const Text('Spam me (interval, 2 s window)'),
            ),
            const SizedBox(height: 8),
            Obx(() => Text(
              auth.isLoggedIn.value
                  ? 'Welcome back, ${auth.userName.value}'
                  : 'Not logged in',
              style: const TextStyle(fontSize: 20),
            )),
            const SizedBox(height: 16),
            // controller.counter works because of GetView<HomeController>
            Obx(() => Text('Counter: ${controller.counter.value}')),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: controller.increment,
              child: const Text('Increment'),
            ),
            const SizedBox(height: 24),
            if (!auth.isLoggedIn.value)
              ElevatedButton(
                onPressed: () => auth.login('VK'),
                child: const Text('Login as VK'),
              ),    const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () => Get.toNamed('/profile'),
              child: const Text('Open profile'),
            ),
          ],
        ),
      ),
    );
  }
}
