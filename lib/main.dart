import 'package:flutter/material.dart';

import 'welcome.dart';
import 'login.dart';
import 'profile.dart';
import 'dashboard_pengurus.dart';
import 'dashboard_mahasiswa.dart';
import 'dashboard_admin.dart'; // Tambahkan import ini

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AMI-ORG',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'poppins',
        scaffoldBackgroundColor: const Color(0xFFFFFCF8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF80518F),
          primary: const Color(0xFF80518F),
        ),
      ),
      initialRoute: '/welcome',
      routes: {
        '/welcome': (context) => const WelcomeScreen(),
        '/login': (context) => const LoginScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/dashboard-pengurus': (context) => const DashboardPengurusScreen(),
        '/dashboard-mahasiswa': (context) => const DashboardMahasiswaScreen(),
        '/dashboard-admin': (context) => const DashboardAdminScreen(), // Rute baru
      },
    );
  }
}