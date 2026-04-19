import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Untuk format waktu
import 'dart:html' as html;     // Agar bisa jalan di Chrome

void main() {
  runApp(const MaterialApp(
    home: HalamanUtama(),
  ));
}

class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  // Fungsi untuk memicu notifikasi di Browser
  void tampilkanNotifikasi() {
    // Ambil waktu sekarang (Jam:Menit:Detik)
    String waktu = DateFormat('HH:mm:ss').format(DateTime.now());
    
    // Minta izin ke browser, jika diizinkan langsung munculkan
    html.Notification.requestPermission().then((permission) {
      if (permission == 'granted') {
        html.Notification(
          "Notifikasi Baru",
          body: "Anda menekan tombol pada waktu $waktu",
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tugas Notifikasi")),
      body: const Center(
        child: Text("Tekan tombol di bawah untuk notifikasi waktu"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: tampilkanNotifikasi, // Panggil fungsi di atas
        child: const Icon(Icons.notifications),
      ),
    );
  }
}