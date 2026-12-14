import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'getx_learning/controllers/auth_controller.dart';
// import 'getx_learning/screens/getx_app.dart';
import 'getx_learning/services/storage_service.dart';
import 'riverpod_learning/screens/riverpod_app.dart';

Future<void> initServices() async {
  // 1. putAsync: waits for async setup (SharedPreferences) to finish
  await Get.putAsync<StorageService>(() => StorageService().init());

  // 2. put: created immediately. permanent: true means it is never
  //    disposed, even when screens close. Good for auth state.
  Get.put<AuthController>(AuthController(), permanent: true);
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initServices();

  ///Uncomment this line to check state management with GetX
  // runApp(const GetxApp());

  ///Uncomment this line to check state management with Bloc
  // runApp(const BlocApp());

  ///Uncomment this line to check state management with Cubit
  // runApp(const CubitApp());

  ///Uncomment this line to check state management with Riverpod
  runApp(const RiverPodApp());
}
