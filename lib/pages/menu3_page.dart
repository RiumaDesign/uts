import 'package:flutter/material.dart';

class Menu3Page extends StatefulWidget {
  const Menu3Page({super.key});

  @override
  State<Menu3Page> createState() => _Menu3PageState();
}

class _Menu3PageState extends State<Menu3Page> {
  double fontSize = 20; // ukuran awal teks

  void tambahUkuran() {
    setState(() {
      fontSize += 2;
    });
  }

  void kurangiUkuran() {
    setState(() {
      if (fontSize > 10) {
        fontSize -= 2;
      }
    });
  }

  void resetUkuran() {
    setState(() {
      fontSize = 20;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        title: const Text("Menu 3 - Ganti Ukuran Teks"),
        backgroundColor: const Color.fromARGB(255, 230, 46, 29),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Halo Flutter!",
              style: TextStyle(
                fontSize: fontSize,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 30),

            // Tombol pengatur ukuran
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: kurangiUkuran,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                  child: const Text("-"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: resetUkuran,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.grey,foregroundColor: Colors.white),
                  child: const Text("C"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: tambahUkuran,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white,),
                  child: const Text("+"),
                ),
              ],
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
