import 'dart:math';
import 'package:flutter/material.dart';

class TabungForm extends StatefulWidget {
  const TabungForm({super.key});

  @override
  State<TabungForm> createState() => _TabungFormState();
}

class _TabungFormState extends State<TabungForm> {
  final _controllerR = TextEditingController();
  final _controllerT = TextEditingController();
  double? _result;

  void _calculate() {
    double r = double.tryParse(_controllerR.text) ?? 0;
    double t = double.tryParse(_controllerT.text) ?? 0;
    setState(() {
      // Rumus: pi * r^2 * t
      _result = pi * pow(r, 2) * t;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Chip(
            label: Text('V = π × r² × t', style: TextStyle(color: Colors.blue[800])),
          ),
        ),
        const SizedBox(height: 20),
        const Text('Jari-jari (r)', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        TextField(
          controller: _controllerR,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            hintText: 'Masukkan jari-jari',
            suffixText: 'satuan',
            border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
          ),
        ),
        const SizedBox(height: 16),
        const Text('Tinggi (t)', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        TextField(
          controller: _controllerT,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            hintText: 'Masukkan tinggi',
            suffixText: 'satuan',
            border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton.icon(
            onPressed: _calculate,
            icon: const Icon(Icons.calculate, color: Colors.orange),
            label: const Text('Hitung Volume', style: TextStyle(color: Colors.white)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF7B61FF),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),
        if (_result != null) ...[
          const SizedBox(height: 20),
          Center(
            child: Text(
              'Hasil: ${_result!.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ]
      ],
    );
  }
}