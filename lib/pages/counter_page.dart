import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/counter_controller.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mengambil state dari CounterController
    final counterProv = context.watch<CounterController>();

    return Scaffold(
      // Latar belakang hitam matte
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text(
          "COUNTER",
          style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFD32F2F),
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Label Pemanis
            const Text(
              "Current Value",
              style: TextStyle(color: Colors.white54, fontSize: 16, letterSpacing: 1),
            ),
            const SizedBox(height: 10),
            
            // Angka Counter dengan Gaya Modern
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: const Color(0xFFD32F2F).withOpacity(0.3)),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFD32F2F).withOpacity(0.05),
                    blurRadius: 20,
                    spreadRadius: 5,
                  )
                ],
              ),
              child: Text(
                "${counterProv.counter}",
                style: const TextStyle(
                  fontSize: 100,
                  color: Colors.white,
                  fontWeight: FontWeight.w200, // Membuat angka terlihat slim & elegan
                ),
              ),
            ),
            const SizedBox(height: 60),
            
            // Baris Tombol Aksi
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Tombol Kurang (-)
                _btn(Icons.remove, () => counterProv.decrement()),
                const SizedBox(width: 40),
                // Tombol Tambah (+)
                _btn(Icons.add, () => counterProv.increment()),
              ],
            ),
            const SizedBox(height: 40),
            
            // Tombol Reset atau Kembali (Pemanis)
            TextButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back, color: Colors.white38),
              label: const Text("Back to Dashboard", style: TextStyle(color: Colors.white38)),
            )
          ],
        ),
      ),
    );
  }

  // Widget Tombol Custom dengan Tema Merah - Hitam
  Widget _btn(IconData icon, VoidCallback action) {
    return InkWell(
      onTap: action,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFFD32F2F), // Merah Utama
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFD32F2F).withOpacity(0.4),
              blurRadius: 15,
              offset: const Offset(0, 8),
            )
          ],
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 35,
        ),
      ),
    );
  }
}