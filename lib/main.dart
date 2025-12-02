import 'package:flutter/material.dart';
import 'package:latihan10dppb/profile.dart';
import 'package:latihan10dppb/setting.dart';
import 'package:latihan10dppb/navibar.dart';

// Variabel global untuk Named Routes (Diperlukan untuk Navigator.pushNamed)
const String homeRoute = '/';
const String profileRoute = '/profile';
const String settingsRoute = '/settings';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo Navbar',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      routes: {
        homeRoute: (context) => const TabBasePage(),
        profileRoute: (context) => const ProfilePageRoute(),
        settingsRoute: (context) => const SettingsPageRoute(),
      },
      initialRoute: homeRoute,
    );
  }
}