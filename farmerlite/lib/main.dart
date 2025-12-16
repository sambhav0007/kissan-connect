import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const KisanConnectApp());
}

class KisanConnectApp extends StatelessWidget {
  const KisanConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KisanConnect',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
