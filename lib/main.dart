import 'package:barcode_scanner/Barcode%20Scanner/barcodeHomePage.dart';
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
      home: BarcodeHome(),
      color: Color(0xFF1A87DE),
    );
  }
}
