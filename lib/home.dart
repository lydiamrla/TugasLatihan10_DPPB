import 'package:flutter/material.dart';
import 'package:latihan10dppb/main.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Widget untuk tombol navigasi menggunakan Named Routes
  Widget _buildNavigationButton(
    BuildContext context,
    String text,
    String routeName,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ElevatedButton(
        child: Text(text),
        onPressed: () {
          // Gunakan Navigator.pushNamed() untuk berpindah antar halaman
          Navigator.pushNamed(context, routeName); // Requirement: pushNamed()
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Icon(
              Icons.home,
              size: 50,
              color: Color.fromARGB(128, 232, 23, 255),
            ),
            const SizedBox(height: 16),
            const Text(
              'HomePage',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const Text(
              'Selamat datang di halaman utama\n Gunakan tombol di bawah untuk menavigasi ke halaman Profil atau Pengaturan.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black87),
            ),
            const SizedBox(height: 16),
            // Tombol navigasi ke Halaman Profil
            _buildNavigationButton(context, 'Halaman Profile', profileRoute),
            // Tombol navigasi ke Halaman Pengaturan
            _buildNavigationButton(context, 'Halaman Settings', settingsRoute),
          ],
        ),
      ),
    );
  }
}