import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'menu1_page.dart';
import 'menu2_page.dart';
import 'menu3_page.dart';
import 'menu4_page.dart';
import 'tampil_data.dart';
import 'login_page.dart';

// fungsi untuk menghapus token dari SharedPreferences
Future<void> clearToken() async {
  SharedPreferences pref = await SharedPreferences.getInstance();
  await pref.remove('token');
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // supaya background gradient tembus sampai belakang AppBar
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        title: const Text("Halaman Utama"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              // hapus token dulu
              await clearToken();

              // kembali ke halaman login, semua route sebelumnya dihapus
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (route) => false,
              );
            },
          ),
        ],
      ),

      body: Container(
        // GRADIENT SAMA DENGAN LOGIN
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF141E30),
              Color(0xFF243B55),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _buildMenuCard(
                  title: 'Menu 1',
                  icon: Icons.self_improvement, // zikir / ketenangan
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const Menu1Page()),
                  ),
                ),
                _buildMenuCard(
                  title: 'Menu 2',
                  icon: Icons.dialpad, // tombol angka sederhana
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const Menu2Page()),
                  ),
                ),
                _buildMenuCard(
                  title: 'Menu 3',
                  icon: Icons.calculate, // kalkulator
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const Menu3Page()),
                  ),
                ),
                _buildMenuCard(
                  title: 'Menu 4',
                  icon: Icons.qr_code, // QR generator
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const Menu4Page()),
                  ),
                ),
                _buildMenuCard(
                  title: 'Tampil Data',
                  icon: Icons.shopping_bag, // daftar produk
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const TampilData()),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.18),
              blurRadius: 16,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 40,
                color: const Color(0xFF243B55),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}