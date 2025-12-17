import 'package:flutter/material.dart';

class Menu1Page extends StatefulWidget {
  const Menu1Page({super.key});

  @override
  State<Menu1Page> createState() => _Menu1PageState();
}

class _Menu1PageState extends State<Menu1Page> {
  int _jumlah = 0; // menyimpan jumlah zikir

  // fungsi menambah hitungan zikir
  void tambahZikir() {
    setState(() {
      _jumlah++;
    });
  }

  // fungsi mereset hitungan zikir ke 0
  void resetZikir() {
    setState(() {
      _jumlah = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // supaya gradient tembus sampai belakang AppBar
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        title: const Text('Aplikasi Zikir'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: Container(
        // gradient sama dengan Login & Main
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
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Kartu menampilkan jumlah zikir
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 28,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.96),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.22),
                        blurRadius: 24,
                        offset: const Offset(0, 14),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'JUMLAH ZIKIR',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '$_jumlah',
                        style: const TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF243B55),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                // tombol untuk menambah zikir
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: tambahZikir,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      elevation: 6,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      backgroundColor: const Color(0xFF243B55),
                      foregroundColor: Colors.white,
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.3,
                      ),
                    ),
                    child: const Text('Tambah Zikir'),
                  ),
                ),

                const SizedBox(height: 12),

                // tombol reset (teks jelas, background putih)
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: resetZikir,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: const BorderSide(
                        color: Color(0xFF243B55),
                        width: 1.3,
                      ),
                      backgroundColor: Colors.white.withOpacity(0.95),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      foregroundColor: const Color(0xFF243B55),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.3,
                      ),
                    ),
                    child: const Text('Reset'),
                  ),
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}