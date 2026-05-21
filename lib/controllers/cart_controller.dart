import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/game.dart';
import '../services/notification_service.dart';

class CartController extends GetxController {
  final Box _cartBox = Hive.box('cart_box');
  var cartItems = <Map<dynamic, dynamic>>[].obs;
  var totalQuantity = 0.obs;
  String currentUsername = '';

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    currentUsername = prefs.getString('username') ?? 'User';

    // Filter data berdasarkan username aktif
    cartItems.value = _cartBox.values
        .where((item) => (item as Map)['username'] == currentUsername)
        .map((e) => Map<dynamic, dynamic>.from(e as Map))
        .toList();

    calculateTotalQuantity();
  }

  void calculateTotalQuantity() {
    int total = 0;
    for (var item in cartItems) {
      total += (item['quantity'] as int);
    }
    totalQuantity.value = total;
  }

  void addToCart(Game game, int quantity) {
    String cartId = "${currentUsername}_${game.id}";

    if (_cartBox.containsKey(cartId)) {
      var existingItem = _cartBox.get(cartId);
      existingItem['quantity'] += quantity;
      _cartBox.put(cartId, existingItem);
    } else {
      _cartBox.put(cartId, {
        'cartId': cartId,
        'username': currentUsername,
        'gameId': game.id,
        'gameName': game.name,
        'backgroundImage': game.backgroundImage,
        'quantity': quantity,
      });
    }
    loadCart();
    Get.back(); // Kembali ke Halaman Home
    NotificationService.showSuccess(
      "Berhasil",
      "${game.name} masuk ke keranjang! 💖",
    );
  }

  void changeQuantity(String cartId, int delta) {
    var item = _cartBox.get(cartId);
    if (item != null) {
      int newQty = item['quantity'] + delta;
      String gameName =
          item['gameName'] ?? 'Item'; // Ambil nama game untuk notifikasi

      if (newQty < 1) {
        _cartBox.delete(cartId);

        // --- TAMBAHKAN NOTIFIKASI HAPUS DI SINI ---
        NotificationService.showInfo(
          "Dihapus",
          "$gameName dikeluarkan dari keranjang 🗑️",
        );
      } else {
        item['quantity'] = newQty;
        _cartBox.put(cartId, item);
      }
      loadCart();
    }
  }
}
