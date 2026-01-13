import 'package:flutter/material.dart';
import 'bottom_nav.dart';

void main() {
  runApp(const CoffeeMastersApp());
}

class CoffeeMastersApp extends StatelessWidget {
  const CoffeeMastersApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Coffee Masters',
      theme: ThemeData(primarySwatch: Colors.brown),
      home: const BottomNav(),
    );
  }
}
