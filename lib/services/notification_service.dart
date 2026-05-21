import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationService {
  // Notifikasi Sukses (Warna Pink Soft)
  static void showSuccess(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.pink.shade50,
      colorText: Colors.pink.shade900,
      icon: Icon(Icons.check_circle, color: Colors.pink.shade400),
      margin: const EdgeInsets.all(16),
      borderRadius: 16,
      duration: const Duration(seconds: 2),
    );
  }

  // Notifikasi Gagal/Error (Warna Merah Soft)
  static void showError(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.red.shade50,
      colorText: Colors.red.shade900,
      icon: Icon(Icons.error_outline, color: Colors.red.shade400),
      margin: const EdgeInsets.all(16),
      borderRadius: 16,
      duration: const Duration(seconds: 2),
    );
  }

  // Notifikasi Informasi/Hapus/Logout (Warna Grey/Dark Soft)
  static void showInfo(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.grey.shade100,
      colorText: Colors.grey.shade800,
      icon: Icon(Icons.info_outline, color: Colors.grey.shade600),
      margin: const EdgeInsets.all(16),
      borderRadius: 16,
      duration: const Duration(seconds: 2),
    );
  }
}
