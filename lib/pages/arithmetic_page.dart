import 'package:flutter/material.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final _aController = TextEditingController();
  final _bController = TextEditingController();
  String _result = '--';

  void _calc(String op) {
    final a = double.tryParse(_aController.text.trim());
    final b = double.tryParse(_bController.text.trim());
    if (a == null || b == null) {
      setState(() => _result = 'Enter valid numbers');
      return;
    }
    if (op == '/' && b == 0) {
      setState(() => _result = 'Cannot divide by zero');
      return;
    }

    final val = switch (op) {
      '+' => a + b,
      '-' => a - b,
      '*' => a * b,
      _ => a / b,
    };
    setState(() => _result = val.toStringAsFixed(2));
  }

  Widget _opButton(String label, String op) {
    return Expanded(
      child: ElevatedButton(
        onPressed: () => _calc(op),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.amber.shade600,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 1,
        ),
        child: Text(label, style: const TextStyle(fontSize: 16)),
      ),
    );
  }

  @override
  void dispose() {
    _aController.dispose();
    _bController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: _aController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: 'First Number',
              prefixIcon: const Icon(Icons.looks_one_outlined),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.amber.shade200),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.amber.shade200),
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _bController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: 'Second Number',
              prefixIcon: const Icon(Icons.looks_two_outlined),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.amber.shade200),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.amber.shade200),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _opButton('+ Add (+)', '+'),
              const SizedBox(width: 12),
              _opButton('- Sub (-)', '-'),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _opButton('× Mul (*)', '*'),
              const SizedBox(width: 12),
              _opButton('÷ Div (/)', '/'),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.amber.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.amber.shade300),
            ),
            child: Text(
              'Result: $_result',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}