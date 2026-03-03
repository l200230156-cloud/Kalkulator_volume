import 'package:flutter/material.dart';
import '../widgets/kubus_form.dart';
import '../widgets/tabung_form.dart';
import '../widgets/bola_form.dart';

class KalkulatorScreen extends StatelessWidget {
  final String title;
  const KalkulatorScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    Widget form;
    switch (title) {
      case 'Kubus': form = const KubusForm(); break;
      case 'Tabung': form = const TabungForm(); break;
      case 'Bola': form = const BolaForm(); break;
      default: form = const Center(child: Text('Form tidak ditemukan'));
    }

    return Scaffold(
      backgroundColor: const Color(0xFF1E3A8A),
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, 10))],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                form,
                const SizedBox(height: 20),
                const Text('π ≈ 3.14159265359', style: TextStyle(color: Colors.blueAccent, fontSize: 12)),
              ],
            ),
          ),
        ),
        ), // close Center
      ),
    );
  }
}