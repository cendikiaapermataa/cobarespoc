import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/notification_service.dart';

class AuthController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  var isPasswordHidden = true.obs;

  // --- TENTUKAN USERNAME DAN PASSWORD HARDCODE DI SINI ---
  final String hardcodeUsername = "Cendikia"; // Silakan ganti sesuai keinginan
  final String hardcodePassword =
      "011"; // Ganti dengan 3 digit terakhir NIM kamu

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void login() async {
    String username = usernameController.text.trim();
    String password = passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      NotificationService.showError(
        "Error",
        "Username dan password tidak boleh kosong!",
      );
      return;
    }

    // Validasi input mencocokkan dengan username dan password hardcode
    if (username == hardcodeUsername && password == hardcodePassword) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('username', username);

      Get.offAllNamed('/main'); // Berhasil, arahkan ke Halaman Utama
    } else {
      // Jika salah satu atau keduanya salah
      NotificationService.showError(
        "Login Gagal",
        "Username atau Password salah!",
      );
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
