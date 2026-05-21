import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/game_controller.dart';
import '../controllers/main_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final gameCtrl = Get.find<GameController>();
    final mainCtrl = Get.find<MainController>();

    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text("Hi, ${mainCtrl.username.value} 👋", style: const TextStyle(fontWeight: FontWeight.bold))),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Get.toNamed('/cart'), // Navigasi ke Cart Page
          )
        ],
      ),
      body: Obx(() {
        if (gameCtrl.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: Colors.pinkAccent));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: gameCtrl.gamesList.length,
          itemBuilder: (context, index) {
            var game = gameCtrl.gamesList[index];
            return Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 12),
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Colors.pink.shade50, width: 1)),
              child: ListTile(
                contentPadding: const EdgeInsets.all(8),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(game.backgroundImage, width: 60, height: 60, fit: BoxFit.cover),
                ),
                title: Text(game.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16), maxLines: 1, overflow: TextOverflow.ellipsis),
                subtitle: Text("Released: ${game.released}", style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 18),
                    const SizedBox(width: 4),
                    Text("${game.rating}", style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                onTap: () => Get.toNamed('/detail', arguments: game), // Navigasi ke Detail
              ),
            );
          },
        );
      }),
    );
  }
}