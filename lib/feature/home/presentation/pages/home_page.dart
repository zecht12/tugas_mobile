import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../services/data_service.dart';
import '../../../auth/presentation/pages/login_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final DataService dataService = DataService();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: [
          IconButton(
            onPressed: () async {
              await dataService.clearSession();
              Get.offAll(() => const LoginPage());
            },
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: const Center(child: Text("Selamat Datang! Anda berhasil login.")),
    );
  }
}