import 'dart:math';
import 'package:flutter/material.dart';

class Menu4Page extends StatefulWidget {
  const Menu4Page({super.key});

  @override
  State<Menu4Page> createState() => _Menu4PageState();
}

class _Menu4PageState extends State<Menu4Page> {
  Color warnaLatar = Colors.white; // warna awal putih

  void ubahWarna() {
    setState(() {
      warnaLatar = Color.fromARGB(
        255,
        Random().nextInt(256), // merah
        Random().nextInt(256), // hijau
        Random().nextInt(256), // biru
      );
    });
  }

  void resetWarna() {
    setState(() {
      warnaLatar = Colors.white;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: warnaLatar,
      appBar: AppBar(
        title: const Text("Menu 4 - Ubah Warna Latar"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Warna Sekarang:",
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 10),
            Text(
              "#${warnaLatar.value.toRadixString(16).padLeft(8, '0').toUpperCase()}",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                minimumSize: const Size(150, 50),
              ),
              onPressed: ubahWarna,
              child: const Text(
                "Ubah Warna",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey,
                minimumSize: const Size(150, 50),
              ),
              onPressed: resetWarna,
              child: const Text(
                "Reset",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
            const SizedBox(height: 40),

            
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text("Kembali"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 25, vertical: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
