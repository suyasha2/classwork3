import 'package:flutter/material.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final _pController = TextEditingController();
  final _rController = TextEditingController();
  final _tController = TextEditingController();
  String _result = '--';

  void _calc() {
    final p = double.tryParse(_pController.text.trim());
    final r = double.tryParse(_rController.text.trim());
    final t = double.tryParse(_tController.text.trim());
    if (p == null || r == null || t == null) {
      setState(() => _result = 'Enter valid P, R, T');
      return;
    }
    final si = (p * r * t) / 100;
    setState(() => _result = si.toStringAsFixed(2));
  }

  InputDecoration _inputDeco(String hint, IconData icon) => InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon),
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
      );

  @override
  void dispose() {
    _pController.dispose();
    _rController.dispose();
    _tController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: _pController,
            keyboardType: TextInputType.number,
            decoration: _inputDeco('Principal (P)', Icons.attach_money),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _rController,
            keyboardType: TextInputType.number,
            decoration: _inputDeco('Rate (R)', Icons.percent),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _tController,
            keyboardType: TextInputType.number,
            decoration: _inputDeco('Time (T)', Icons.schedule),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _calc,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber.shade600,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text('Calculate Interest', style: TextStyle(fontSize: 16)),
            ),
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