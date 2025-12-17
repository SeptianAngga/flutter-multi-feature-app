import 'package:flutter/material.dart';

// Menu2Page menggunakan StatefulWidget karena nilai pada display akan berubah
class Menu2Page extends StatefulWidget {
  const Menu2Page({super.key});

  @override
  State<Menu2Page> createState() => _Menu2PageState();
}

// class State tempat menyimpan variabel dan logika tombol
class _Menu2PageState extends State<Menu2Page> {
  String display = ""; // Menyimpan angka yang tampil di layar

  // Fungsi untuk menambahkan angka ke layar
  void _addNumber(String number) {
    setState(() {
      display = number;
    });
  }

  // Fungsi untuk menghapus angka
  void _clear() {
    setState(() {
      display = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // biar gradient tembus sampai belakang AppBar
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        title: const Text("Tombol Kalkulator Sederhana"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back), // Tombol kembali
          onPressed: () {
            Navigator.pop(context); // Kembali ke halaman sebelumnya
          },
        ),
      ),

      // Bagian utama kalkulator
      body: Container(
        // GRADIENT SAMA DENGAN HALAMAN LAIN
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
            child: Container(
              padding: const EdgeInsets.all(20),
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
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Tampilan layar hasil
                  Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 16,
                    ),
                    margin: const EdgeInsets.only(bottom: 16),
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.grey.shade300,
                      ),
                    ),
                    child: Text(
                      display,
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF243B55),
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Baris tombol 1, 2, 3
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildButton("1"),
                      _buildButton("2"),
                      _buildButton("3"),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Baris tombol 4, 5, 6
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildButton("4"),
                      _buildButton("5"),
                      _buildButton("6"),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Baris tombol 7, 8, 9
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildButton("7"),
                      _buildButton("8"),
                      _buildButton("9"),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Baris tombol C (Clear), 0, =
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildButton("C", isClear: true),
                      _buildButton("0"),
                      _buildButton("="), // Belum ada fungsi hitung, hanya ditampilkan
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Fungsi untuk membuat tombol kalkulator
  Widget _buildButton(String text, {bool isClear = false}) {
    const Color primaryColor = Color(0xFF243B55);

    return SizedBox(
      width: 80,
      height: 80,
      child: ElevatedButton(
        onPressed: () {
          if (isClear) {
            _clear(); // Hapus layar jika tombol 'C' ditekan
          } else {
            _addNumber(text); // Tampilkan angka yang ditekan (termasuk '=')
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor:
              isClear ? Colors.white : primaryColor, // warna tombol
          foregroundColor:
              isClear ? primaryColor : Colors.white, // warna teks/icon
          side: isClear
              ? const BorderSide(color: primaryColor, width: 1.3)
              : BorderSide.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          textStyle: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
          elevation: isClear ? 0 : 4,
        ),
        child: Text(text),
      ),
    );
  }
}
