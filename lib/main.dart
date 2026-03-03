import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const KalkulatorVolumeApp());
}

class KalkulatorVolumeApp extends StatelessWidget {
  const KalkulatorVolumeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator Volume',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}