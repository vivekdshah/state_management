import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService extends GetxService {
  late SharedPreferences prefs;

  Future<StorageService> init() async {
    prefs = await SharedPreferences.getInstance();
    return this;
  }

  String? get userName => prefs.getString("userName");

  Future<void> saveUserName(String name) => prefs.setString("userName", name);
}
