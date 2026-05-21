import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/game.dart';
import '../services/notification_service.dart';

class GameController extends GetxController {
  var gamesList = <Game>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchGames();
  }

  void fetchGames() async {
    isLoading.value = true;
    try {
      final response = await http.get(Uri.parse('https://jsonfakery.com/games/paginated'));
      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        if (data['data'] != null) {
          gamesList.value = (data['data'] as List).map((e) => Game.fromJson(e)).toList();
        }
      }
    } catch (e) {
      NotificationService.showError("Error", "Gagal mengambil data dari API");
    } finally {
      isLoading.value = false;
    }
  }
}