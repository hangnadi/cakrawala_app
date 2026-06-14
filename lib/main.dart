import 'package:cakrawala_app/profile/profile_page.dart';
import 'package:cakrawala_app/sesi5/checkout_page.dart';
import 'package:cakrawala_app/sesi5/product_detail_page.dart';
import 'package:cakrawala_app/sesi5/product_list_page.dart';
import 'package:cakrawala_app/sesi8/belajar_sesi_8.dart';
import 'package:cakrawala_app/sesi8/form_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Latihan Flutter',

      // ─── DAFTAR SEMUA NAMED ROUTES ──────────────────────────────────
      // Setiap route punya nama (String) yang digunakan saat navigasi.
      // Cukup daftarkan widget-nya — argumen diterima langsung di dalam
      // widget via ModalRoute.of(context)!.settings.arguments
      initialRoute: '/product-list', // halaman pertama yang dibuka
      routes: {
        '/': (context) => BelajarSesiDelapan(),
        '/product-detail': (context) => const ProductDetailPage(),
        '/checkout': (context) => const CheckoutPage(),
      },
      // ────────────────────────────────────────────────────────────────
    );
  }
  
}

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {

  int currentPositon = 0;

  final List<Widget> _pages = [
    ProductListPage(),
    ProfilePage(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      currentPositon = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[currentPositon],
      bottomNavigationBar: BottomNavigationBar(
          onTap: _onTabTapped,
          currentIndex: currentPositon,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ]
      ),
    );
  }
}