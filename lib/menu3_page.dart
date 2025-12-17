import 'package:flutter/material.dart';

// Halaman Menu 3 berfungsi sebagai kalkulator lengkap
class Menu3Page extends StatefulWidget {
  const Menu3Page({super.key});

  @override
  State<Menu3Page> createState() => _Menu3PageState();
}

class _Menu3PageState extends State<Menu3Page> {
  double num1 = 0; // angka pertama
  double num2 = 0; // angka kedua
  double result = 0; // hasil akhir perhitungan
  String operand = ''; // operator yang dipilih (+, -, ×, ÷)
  String display = '0'; // nilai angka yang dipakai untuk perhitungan
  String expression = '0'; // teks yang ditampilkan di layar (misal: 1+1)

  // Saat tombol angka ditekan → tampilkan di layar & simpan angka
  void numberPressed(String number) {
    setState(() {
      // update display (untuk hitung)
      if (display == '0' || display == '') {
        display = number;
      } else {
        display += number;
      }

      // update expression (untuk tampilan)
      if (operand.isEmpty) {
        // belum pilih operator → expression sama dengan display
        expression = display;
      } else {
        // sudah pilih operator → tinggal tambah angkanya di belakang
        if (expression == '0') {
          expression = number;
        } else {
          expression += number;
        }
      }
    });
  }

  // Saat tombol operator ditekan (+, -, ×, ÷)
  void operationPressed(String op) {
    setState(() {
      // simpan angka pertama
      num1 = double.parse(display);

      operand = op;

      // simpan tampilan "angka + operator" (misal: 1+)
      expression = display + op;

      // kosongkan display untuk input angka kedua
      display = '';
    });
  }

  // Proses perhitungan sesuai operator
  void calculate() {
    // kalau display kosong, anggap 0
    num2 = double.parse(display == '' ? '0' : display);

    setState(() {
      switch (operand) {
        case '+':
          result = num1 + num2;
          break;
        case '-':
          result = num1 - num2;
          break;
        case '×':
          result = num1 * num2;
          break;
        case '÷':
          result = num1 / num2;
          break;
      }

      final resultText = result.toString();

      // setelah dihitung, tampilan jadi hasil
      display = resultText;
      expression = resultText;
      operand = '';
    });
  }

  // Tombol reset → menghapus semua data
  void clear() {
    setState(() {
      num1 = 0;
      num2 = 0;
      result = 0;
      operand = '';
      display = '0';
      expression = '0';
    });
  }

  // Membuat tombol kalkulator (hanya tampilan yang disesuaikan)
  Widget buildButton(String text, {Color? color}) {
    const Color primaryColor = Color(0xFF243B55);

    // styling warna tombol
    Color bgColor;
    Color fgColor;
    BorderSide? side;

    if (text == 'C') {
      // bikin mirip tombol Reset di halaman lain (putih + border)
      bgColor = Colors.white;
      fgColor = primaryColor;
      side = const BorderSide(color: primaryColor, width: 1.3);
    } else if (color != null) {
      bgColor = color;
      fgColor = Colors.white;
      side = BorderSide.none;
    } else {
      bgColor = primaryColor;
      fgColor = Colors.white;
      side = BorderSide.none;
    }

    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(4),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: bgColor,
            foregroundColor: fgColor,
            padding: const EdgeInsets.all(20),
            minimumSize: const Size(80, 80),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: side,
            ),
            elevation: text == 'C' ? 0 : 4,
          ),
          onPressed: () {
            if (text == 'C') {
              clear(); // reset
            } else if (text == '=') {
              calculate(); // hitung hasil
            } else if (['+', '-', '×', '÷'].contains(text)) {
              operationPressed(text); // operator
            } else {
              numberPressed(text); // angka
            }
          },
          child: Text(
            text,
            style: TextStyle(
              fontSize: 24,
              color: fgColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // gradient tembus sampai belakang AppBar
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text('Kalkulator Sederhana'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back), // tombol kembali
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: Container(
        // GRADIENT KONSISTEN DENGAN HALAMAN LAIN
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
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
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
                  // Layar tampilan angka (pakai expression)
                  Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 24,
                    ),
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Text(
                      expression,
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF243B55),
                      ),
                    ),
                  ),

                  const SizedBox(height: 4),

                  // Baris tombol angka dan operator (layout tetap)
                  Row(
                    children: [
                      buildButton('7'),
                      buildButton('8'),
                      buildButton('9'),
                      buildButton('÷', color: Colors.orange),
                    ],
                  ),
                  Row(
                    children: [
                      buildButton('4'),
                      buildButton('5'),
                      buildButton('6'),
                      buildButton('×', color: Colors.orange),
                    ],
                  ),
                  Row(
                    children: [
                      buildButton('1'),
                      buildButton('2'),
                      buildButton('3'),
                      buildButton('-', color: Colors.orange),
                    ],
                  ),
                  Row(
                    children: [
                        buildButton('C', color: Colors.red),   // tombol hapus semua
                        buildButton('0'),
                        buildButton('=', color: Colors.blue),  // tombol hasil
                        buildButton('+', color: Colors.orange),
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
}