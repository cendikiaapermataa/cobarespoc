import 'package:get/get.dart';
import '../controllers/main_controller.dart';
import '../controllers/game_controller.dart';
import '../controllers/cart_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MainController());
    Get.lazyPut(() => GameController());
    Get.lazyPut(() => CartController());
  }
}