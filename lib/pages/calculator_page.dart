import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorPage());
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String layar = "";
  double angka1 = 0;
  double angka2 = 0;
  String operator = "";

  void tambahAngka(String angka) {
    setState(() {
      layar += angka;
    });
  }

  void hapusLayar() {
    setState(() {
      layar = "";
      angka1 = 0;
      angka2 = 0;
      operator = "";
    });
  }

  void pilihOperator(String op) {
    setState(() {
      if (layar.isNotEmpty && operator.isEmpty) {
        angka1 = double.parse(layar);
        operator = op;
        layar += op;
      }
    });
  }

  void hitungHasil() {
    setState(() {
      if (operator.isNotEmpty && layar.contains(operator)) {
        final parts = layar.split(operator);
        if (parts.length == 2 && parts[1].isNotEmpty) {
          angka1 = double.parse(parts[0]);
          angka2 = double.parse(parts[1]);
          double hasil = 0;

          if (operator == "+") {
            hasil = angka1 + angka2;
          } else if (operator == "-") {
            hasil = angka1 - angka2;
          } else if (operator == "×") {
            hasil = angka1 * angka2;
          } else if (operator == "÷") {
            if (angka2 != 0) {
              hasil = angka1 / angka2;
            } else {
              layar = "Error";
              return;
            }
          }

          layar = hasil.toString();
          operator = "";
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.green[50],
        appBar: AppBar(
          title: const Text("Menu 1 - Kalkulator Sederhana"),
          backgroundColor: const Color.fromARGB(255, 20, 167, 247),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                layar,
                style: const TextStyle(fontSize: 32),
              ),
            ),

            // Baris 1
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    tambahAngka("1");
                  },
                  child: const Text("1"),
                ),
                ElevatedButton(
                  onPressed: () {
                    tambahAngka("2");
                  },
                  child: const Text("2"),
                ),
                ElevatedButton(
                  onPressed: () {
                    tambahAngka("3");
                  },
                  child: const Text("3"),
                ),
                ElevatedButton(
                  onPressed: () {
                    pilihOperator("+");
                  },
                  child: const Text("+"),
                ),
              ],
            ),

            // Baris 2
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    tambahAngka("4");
                  },
                  child: const Text("4"),
                ),
                ElevatedButton(
                  onPressed: () {
                    tambahAngka("5");
                  },
                  child: const Text("5"),
                ),
                ElevatedButton(
                  onPressed: () {
                    tambahAngka("6");
                  },
                  child: const Text("6"),
                ),
                ElevatedButton(
                  onPressed: () {
                    pilihOperator("-");
                  },
                  child: const Text("-"),
                ),
              ],
            ),

            // Baris 3
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    tambahAngka("7");
                  },
                  child: const Text("7"),
                ),
                ElevatedButton(
                  onPressed: () {
                    tambahAngka("8");
                  },
                  child: const Text("8"),
                ),
                ElevatedButton(
                  onPressed: () {
                    tambahAngka("9");
                  },
                  child: const Text("9"),
                ),
                ElevatedButton(
                  onPressed: () {
                    pilihOperator("×");
                  },
                  child: const Text("×"),
                ),
              ],
            ),

            // Baris 4
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    hapusLayar();
                  },
                  child: const Text("C"),
                ),
                ElevatedButton(
                  onPressed: () {
                    tambahAngka("0");
                  },
                  child: const Text("0"),
                ),
                ElevatedButton(
                  onPressed: () {
                    hitungHasil();
                  },
                  child: const Text("="),
                ),
                ElevatedButton(
                  onPressed: () {
                    pilihOperator("÷");
                  },
                  child: const Text("÷"),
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
                backgroundColor: const Color.fromARGB(255, 30, 181, 251),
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
