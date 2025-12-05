import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halaman Utama'), backgroundColor: Colors.blue.shade700, foregroundColor: Colors.white),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('Selamat Datang!', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 10),
              Text('Chairil Rafi Purnama', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 50),
              _buildHomeButton(context, icon: Icons.assignment, label: 'Isi Form Pengajuan', route: '/form', color: Colors.green),
              const SizedBox(height: 20),
              _buildHomeButton(context, icon: Icons.list_alt, label: 'Lihat Daftar Pengajuan', route: '/list', color: Colors.blue),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHomeButton(BuildContext context, {required IconData icon, required String label, required String route, required Color color}) {
    return ElevatedButton.icon(
      onPressed: () {
        Navigator.pushNamed(context, route);
      },
      icon: Icon(icon, size: 30),
      label: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15.0),
        child: Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 5,
      ),
    );
  }
}
