import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'main_page.dart';
import 'login_page.dart';

void main() {
  runApp(const MyApp());
}

// ================== MyApp ==================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ini hanya mengikuti contoh modul (cekLogin tidak dipakai)
    Future<void> cekLogin() async {
      final pref = await SharedPreferences.getInstance();
      if (!pref.containsKey('token')) {
        // di modul memang dikosongkan
      }
    }

    return MaterialApp(
      // theme sama seperti gambar (orange)
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
      routes: {
        '/home': (context) => MainPage(),
        '/login': (context) => const LoginPage(),
      },
    );
  }
}

// ================== SplashScreen ==================
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    if (!mounted) return;

    if (pref.getString('token') != null) {
      // kalau token ada → langsung ke home
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      // kalau token tidak ada → ke login
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
