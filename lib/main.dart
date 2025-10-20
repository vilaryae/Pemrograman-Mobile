import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.blueGrey[50], // Warna latar belakang halaman
        appBar: AppBar(
          title: const Text('Profile Mahasiswa'),
          backgroundColor: Colors.blueGrey[800],
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: ProfileCard(), // Memanggil widget utama kita
        ),
      ),
    );
  }
}

// Ini adalah widget utama yang menggabungkan semua elemen
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      // LAYOUT UTAMA: COLUMN
      // Digunakan untuk menyusun elemen secara vertikal (atas ke bawah)
      child: Column(
        mainAxisSize:
            MainAxisSize.min, // Membuat ukuran Column sesuai kontennya
        children: [
          // 1. IMAGE: Foto profil
          const CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage('assets/fotoku.jpeg'),
          ),
          const SizedBox(height: 16), // Memberi jarak
          // 2. TEXT: Nama dan jabatan
          const Text(
            'VILARY ALDINO EGREA',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Mahasiswa Informatika yang ahli dibidang teknologi',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24), // Memberi jarak lebih besar
          // LAYOUT KEDUA: WRAP (Memperbaiki overflow)
          Wrap(
            alignment:
                WrapAlignment.spaceAround, // Mirip dengan MainAxisAlignment
            spacing: 8.0, // Jarak horizontal antar tombol
            runSpacing: 8.0, // Jarak vertikal jika ada baris baru
            children: [
              // ... Tombol-tombol (Isinya sama persis, tidak perlu diubah) ...

              // 3. KOMBINASI BUTTON, ICON, & TEXT (Tombol 1)
              ElevatedButton.icon(
                onPressed: () {
                  // Aksi ketika tombol ditekan
                  print('Tombol Telepon ditekan');
                },
                icon: const Icon(Icons.call, size: 18), // Icon
                label: const Text('Call'), // Text
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
              ),

              // Tombol 2
              ElevatedButton.icon(
                onPressed: () {
                  print('Tombol Pesan ditekan');
                },
                icon: const Icon(Icons.message, size: 18), // Icon
                label: const Text('Message'), // Text
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
              ),

              // Tombol 3
              ElevatedButton.icon(
                onPressed: () {
                  print('Tombol Email ditekan');
                },
                icon: const Icon(Icons.email, size: 18), // Icon
                label: const Text('Email'), // Text
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
