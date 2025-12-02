import 'package:flutter/material.dart';
import 'package:latihan10dppb/home.dart';
import 'package:latihan10dppb/setting.dart';
import 'package:latihan10dppb/profile.dart';


class TabBasePage extends StatelessWidget {
  const TabBasePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // Jumlah tab: Home, Profile, Settings
      child: Scaffold(
        appBar: AppBar(
          title: const Text('mrley'),
          backgroundColor: const Color.fromARGB(166, 240, 125, 255),
        ),
        // TabBarView akan menampilkan konten halaman yang sesuai
        body: const TabBarView(
          children: [
            HomePage(),
            // isTab=true untuk menunjukkan ini adalah tampilan dalam Tab
            ProfilePage(isTab: true),
            SettingsPage(isTab: true),
          ],
        ),
        // Tab Bar ditempatkan di bagian bawah (Requirement: Nav Bar di bawah)
        bottomNavigationBar: const TabBar(
          indicatorColor: Color.fromARGB(166, 240, 125, 255),
          labelColor: Color.fromARGB(166, 240, 125, 255),
          unselectedLabelColor: Colors.grey,
          tabs: [
            Tab(icon: Icon(Icons.home), text: 'Utama'),
            Tab(icon: Icon(Icons.person), text: 'Profil'),
            Tab(icon: Icon(Icons.settings), text: 'Pengaturan'),
          ],
        ),
      ),
    );
  }
}