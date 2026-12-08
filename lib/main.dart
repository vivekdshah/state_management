import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:state_management/bloc_learning/screens/bloc_app.dart';
import 'package:state_management/cubit_learning/screen/cubit_app.dart';
import 'getx_learning/controllers/auth_controller.dart';
// import 'getx_learning/screens/getx_app.dart';
import 'getx_learning/services/storage_service.dart';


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
  // runApp(const GetxApp());
  // runApp(const BlocApp());
  runApp(const CubitApp());
}

