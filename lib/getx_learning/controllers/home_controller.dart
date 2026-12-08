// lib/controllers/home_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {


  void increment() => counter.value++;


  // Reactive variables (the things workers watch)
  final query = ''.obs;
  final results = <String>[].obs;
  final isLoading = false.obs;
  final counter = 0.obs;
  final tapCount = 0.obs;

  // Plain Flutter controller: must be disposed manually in onClose
  late TextEditingController searchTextController;

  final List<String> _fakeDatabase = [
    'Flutter', 'Firebase', 'Dart', 'GetX', 'Bloc', 'Riverpod',
    'Node.js', 'Express', 'MongoDB', 'Redis',
  ];

  // ---------------------------------------------------------------
  // onInit: runs ONCE, right after the controller is created,
  // BEFORE the screen builds. Set up variables, controllers, workers.
  // ---------------------------------------------------------------
  @override
  void onInit() {
    super.onInit();
    print('1. onInit: controller created, screen not built yet');

    searchTextController = TextEditingController();

    // DEBOUNCE: waits until the user STOPS typing for 600 ms,
    // then runs once. Perfect for search boxes.
    debounce(
      query,
          (String value) {
        print('debounce fired with: $value');
        _search(value);
      },
      time: const Duration(milliseconds: 600),
    );

    // EVER: runs EVERY time the variable changes, no waiting.
    ever(counter, (int value) {
      print('ever: counter changed to $value');
    });

    // ONCE: runs only the FIRST time the variable changes, then never again.
    once(counter, (int value) {
      print('once: first change only, counter is $value');
      Get.snackbar('Welcome', 'You pressed the button for the first time!');
    });

    // INTERVAL: runs at most once per time window, even if the
    // variable keeps changing. Good for spam-prone buttons.
    interval(
      tapCount,
          (int value) {
        print('interval fired, tapCount is $value');
      },
      time: const Duration(seconds: 2),
    );
  }

  // ---------------------------------------------------------------
  // onReady: runs ONCE, after the first frame is drawn.
  // Safe place for dialogs, snackbars, navigation, first API call.
  // ---------------------------------------------------------------
  @override
  void onReady() {
    super.onReady();
    print('2. onReady: screen is on display now');
    Get.snackbar('Ready', 'Screen is visible, loading initial data');
    _search(''); // initial load: show everything
  }

  // ---------------------------------------------------------------
  // onClose: runs when the controller is DISPOSED (route removed).
  // Dispose plain controllers, cancel streams and timers here.
  // ---------------------------------------------------------------
  @override
  void onClose() {
    print('3. onClose: cleaning up');
    searchTextController.dispose(); // prevents memory leak
    super.onClose();
  }

  // ---------------------------------------------------------------
  // Helper methods
  // ---------------------------------------------------------------
  Future<void> _search(String text) async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 400)); // fake API
    results.value = _fakeDatabase
        .where((item) => item.toLowerCase().contains(text.toLowerCase()))
        .toList();
    isLoading.value = false;
  }

  void onSearchChanged(String text) => query.value = text;
  void incrementCounter() => counter.value++;
  void tap() => tapCount.value++;
}