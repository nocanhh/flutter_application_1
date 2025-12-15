import 'package:flutter/material.dart';

class FormBMI extends StatefulWidget {
  const FormBMI({super.key});

  @override
  State<FormBMI> createState() => _FormBMIState();
}

class _FormBMIState extends State<FormBMI> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  double? _bmi;
  String _classification = '';

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  void _calculateBMI() {
    if (_formKey.currentState!.validate()) {
      final height =
          double.parse(_heightController.text) / 100; // Convert cm to m
      final weight = double.parse(_weightController.text);

      setState(() {
        _bmi = weight / (height * height);
        _classification = _getBMIClassification(_bmi!);
      });
    }
  }

  String _getBMIClassification(double bmi) {
    if (bmi < 18.5) {
      return 'Thiếu cân';
    } else if (bmi >= 18.5 && bmi <= 24.9) {
      return 'Bình thường';
    } else if (bmi >= 25 && bmi <= 29.9) {
      return 'Thừa cân';
    } else {
      return 'Béo phì';
    }
  }

  Color _getClassificationColor(String classification) {
    switch (classification) {
      case 'Thiếu cân':
        return Colors.blue;
      case 'Bình thường':
        return Colors.green;
      case 'Thừa cân':
        return Colors.orange;
      case 'Béo phì':
        return Colors.red;
      default:
        return Colors.black;
    }
  }

  InputDecoration _buildInputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.grey[600]),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.teal, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tính chỉ số BMI',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: Container(
        color: Colors.grey[100],
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Chiều cao input
                      TextFormField(
                        controller: _heightController,
                        keyboardType: TextInputType.number,
                        decoration: _buildInputDecoration(
                          'Chiều cao (cm)',
                          Icons.height,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Vui lòng nhập chiều cao';
                          }
                          final height = double.tryParse(value);
                          if (height == null || height <= 0 || height > 300) {
                            return 'Chiều cao không hợp lệ';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Cân nặng input
                      TextFormField(
                        controller: _weightController,
                        keyboardType: TextInputType.number,
                        decoration: _buildInputDecoration(
                          'Cân nặng (kg)',
                          Icons.monitor_weight,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Vui lòng nhập cân nặng';
                          }
                          final weight = double.tryParse(value);
                          if (weight == null || weight <= 0 || weight > 500) {
                            return 'Cân nặng không hợp lệ';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 24),

                      // Nút tính BMI
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _calculateBMI,
                          icon: const Icon(
                            Icons.calculate,
                            color: Colors.white,
                          ),
                          label: const Text(
                            'Tính BMI',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),

                      // Kết quả BMI
                      if (_bmi != null) ...[
                        const SizedBox(height: 30),
                        Text(
                          'Chỉ số BMI: ${_bmi!.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: _getClassificationColor(_classification),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Phân loại: $_classification',
                          style: TextStyle(
                            fontSize: 18,
                            color: _getClassificationColor(_classification),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
