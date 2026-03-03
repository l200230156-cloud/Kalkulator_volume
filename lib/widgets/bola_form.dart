import 'dart:math';
import 'package:flutter/material.dart';

class BolaForm extends StatefulWidget {
  const BolaForm({super.key});

  @override
  State<BolaForm> createState() => _BolaFormState();
}

class _BolaFormState extends State<BolaForm> {
  final _controllerR = TextEditingController();
  double? _result;

  void _calculate() {
    double r = double.tryParse(_controllerR.text) ?? 0;
    setState(() {
      // Rumus: 4/3 * pi * r^3
      _result = (4 / 3) * pi * pow(r, 3);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Chip(
            label: Text('V = 4/3 × π × r³', style: TextStyle(color: Colors.blue[800])),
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