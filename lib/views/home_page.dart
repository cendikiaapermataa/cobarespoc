import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/game_controller.dart';
import '../controllers/main_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final mainCtrl = Get.find<MainController>();
    final gameCtrl = Get.put(GameController());

    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text("Halo, ${mainCtrl.username.value}! 👋")),
        backgroundColor: Colors.pink.shade100,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Get.toNamed('/cart'),
          ),
        ],
      ),
      body: Obx(() {
        // Animasi ketika data sedang loading (+5 poin)
        if (gameCtrl.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.pink),
            ),
          );
        }

        if (gameCtrl.gamesList.isEmpty) {
          return const Center(child: Text("Tidak ada data game."));
        }

        // List card yang berisi highlight informasi dari API (+5 poin)
        return ListView.builder(
          itemCount: gameCtrl.gamesList.length,
          itemBuilder: (context, index) {
            final game = gameCtrl.gamesList[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 2,
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                title: Text(
                  game.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                // --- PERBAIKAN SUBTITLE UNTUK MENAMPILKAN ID, RELEASED, RATING ---
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(
                      "ID: ${game.id}",
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "Released: ${game.released}",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          "Rating: ${game.rating}",
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.pink,
                ),
                onTap: () {
                  // Navigasi ke Detail Page jika card ditekan (+5 poin)
                  Get.toNamed('/detail', arguments: game);
                },
              ),
            );
          },
        );
      }),
    );
  }
}
