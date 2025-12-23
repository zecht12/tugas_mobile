// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../models/user_model.dart';
import '../../../services/data_service.dart';
import '../../home/presentation/pages/home_page.dart';

class AuthController extends GetxController {
  final DataService _dataService = DataService();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var isLoading = false.obs;

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  Future<void> login() async {
    String email = emailController.text.trim();
    String password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar('Error', 'Email dan Password harus diisi',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white);
      return;
    }

    isLoading.value = true;
    update();

    await Future.delayed(const Duration(seconds: 2));

    if (password == "123456") {
      print("AuthController: Login Berhasil");

      UserModel user = UserModel(email: email, token: "dummy_token_xyz123");

      await _dataService.saveUserSession(user);

      isLoading.value = false;
      Get.offAll(() => const HomePage());

    } else {
      print("AuthController: Login Gagal");
      isLoading.value = false;
      Get.snackbar('Gagal', 'Email atau password salah (Coba password: 123456)',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white);
    }
  }
}