import 'package:cakrawala_app/sesi10/interaksi_page.dart';
import 'package:cakrawala_app/sesi5/checkout_page.dart';
import 'package:cakrawala_app/sesi5/product_detail_page.dart';
import 'package:cakrawala_app/sesi5/product_list_page.dart';
import 'package:cakrawala_app/sesi8/belajar_sesi_8.dart';
import 'package:cakrawala_app/sesi9/belajar_app_bar_page.dart';
import 'package:cakrawala_app/sesi9/email_list_page.dart';
import 'package:cakrawala_app/sesi9/main_page.dart';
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
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => HalamanUtama(),
        '/product-list': (context) => ProductListPage(),
        '/product-detail': (context) => const ProductDetailPage(),
        '/checkout': (context) => const CheckoutPage(),
        '/email-list': (context) => EmailListPage(),
        '/app-bar': (context) => BelajarAppBarPage(),
        '/form-page': (context) => BelajarSesiDelapan(),
        '/interaction-page': (context) => InteraksiPage(),
      },

    );
  }
  
}
