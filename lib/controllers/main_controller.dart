import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MainController extends GetxController {
  var currentIndex = 0.obs;
  var username = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadUsername();
  }

  void changeIndex(int index) {
    currentIndex.value = index;
  }

  void loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    username.value = prefs.getString('username') ?? 'User';
  }

  void logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Get.offAllNamed('/login');
  }
}