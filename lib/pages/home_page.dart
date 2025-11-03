import 'package:flutter/material.dart';
import 'login_page.dart';
import 'calculator_page.dart';
import 'menu2_page.dart';
import 'menu3_page.dart';
import 'menu4_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void logout(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        title: const Text("Halaman Utama"),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => logout(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),
            const Text(
              "Selamat Datang!",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Pilih menu di bawah untuk memulai",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 30),

            // --- Baris pertama ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _menuBox(
                  context,
                  title: "Kalkulator",
                  color: Colors.blue,
                  icon: Icons.calculate,
                  page: const CalculatorPage(),
                ),
                _menuBox(
                  context,
                  title: "Hitung Angka",
                  color: Colors.green,
                  icon: Icons.add_chart,
                  page: const Menu2Page(), // ✅ diarahkan ke Menu2Page
                ),
              ],
            ),

            const SizedBox(height: 20),

            // --- Baris kedua ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _menuBox(
                  context,
                  title: "Ganti Ukuran Teks",
                  color: Colors.red,
                  icon: Icons.text_fields,
                  page: const Menu3Page(),
                ),

                _menuBox(
                  context,
                  title: "Ubah Warna",
                  color: Colors.purple,
                  icon: Icons.color_lens,
                  page: const Menu4Page(),
                ),

              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuBox(
    BuildContext context, {
    required String title,
    required Color color,
    required IconData icon,
    required Widget page,
  }) {
    return Expanded(
      child: InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => page));
        },
        child: Container(
          height: 120,
          margin: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: Colors.white),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
