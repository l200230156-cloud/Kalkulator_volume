import 'dart:math';
import 'package:flutter/material.dart';

class KubusForm extends StatefulWidget {
  const KubusForm({super.key});

  @override
  State<KubusForm> createState() => _KubusFormState();
}

class _KubusFormState extends State<KubusForm> {
  final _controller = TextEditingController();
  double? _result;

  void _calculate() {
    double s = double.tryParse(_controller.text) ?? 0;
    setState(() {
      _result = pow(s, 3).toDouble();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(child: Chip(label: Text('V = s³', style: TextStyle(color: Colors.blue[800])))),
        const SizedBox(height: 20),
        const Text('Panjang Sisi (s)', style: TextStyle(fontWeight: FontWeight.bold)),
        TextField(
          controller: _controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            hintText: 'Masukkan panjang sisi',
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
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF7B61FF), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          ),
        ),
        if (_result != null) ...[
          const SizedBox(height: 20),
          Center(child: Text('Hasil: $_result', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
        ]
      ],
    );
  }
}