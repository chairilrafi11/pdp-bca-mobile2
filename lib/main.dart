import 'package:flutter/material.dart';
import 'package:pdp_chairil/page/applicant_form.dart';
import 'package:pdp_chairil/page/applicant_screen.dart';
import 'package:pdp_chairil/page/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Pengajuan Kendaraan',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
      routes: { '/form': (context) => const SimpleApplicationForm(), '/list': (context) => const ApplicationListScreen(),},
    );
  }
}
