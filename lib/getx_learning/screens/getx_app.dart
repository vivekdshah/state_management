import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:state_management/getx_learning/bindings/profile_binding.dart';
import 'package:state_management/getx_learning/screens/profile_page.dart';

import '../bindings/home_binding.dart';
import 'home_page.dart';

class GetxApp extends StatelessWidget {
  const GetxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/home",
      getPages: [
        GetPage(name: "/home", page: () => HomeScreen(), binding: HomeBinding()),
        GetPage(name: "/profile", page: () => ProfileScreen(), binding: ProfileBinding()),
      ],
    );
  }
}
