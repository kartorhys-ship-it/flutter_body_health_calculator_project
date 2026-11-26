import 'package:flutter/material.dart';

import '../../shared/widgets/calculator_layout.dart';
import '../../shared/widgets/measurement_field.dart';
import 'domain/bmi.dart';

class BmiUI extends StatefulWidget {
  const BmiUI({super.key});

  @override
  State<BmiUI> createState() => _BmiUIState();
}

class _BmiUIState extends State<BmiUI> {
  final _formKey = GlobalKey<FormState>();
  final _weight = TextEditingController();
  final _height = TextEditingController();
  double? _result;
  String? _errorText;

  void _calculate() {
    FocusScope.of(context).unfocus();
    final isValid = _formKey.currentState!.validate();
    setState(() {
      _result = null;
      _errorText = null;
      if (!isValid) return;

      final bmi = bodyMassIndex(
        weightKg: MeasurementField.parseDecimal(_weight.text)!,
        heightCm: MeasurementField.parseDecimal(_height.text)!,
      );
      if (bmi.isFinite && bmi > 0) {
        _result = bmi;
      } else {
        _errorText = 'กรุณาตรวจสอบน้ำหนักและส่วนสูง';
      }
    });
  }

  void _reset() {
    FocusScope.of(context).unfocus();
    _weight.clear();
    _height.clear();
    _formKey.currentState!.reset();
    setState(() {
      _result = null;
      _errorText = null;
    });
  }

  @override
  void dispose() {
    _weight.dispose();
    _height.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final result = _result;
    return CalculatorLayout(
      formKey: _formKey,
      title: 'คำนวณหาค่าดัชนีมวลกาย (BMI)',
      imageAsset: 'assets/images/bmi.png',
      imageSize: 137,
      fields: [
        MeasurementField(
          controller: _weight,
          label: 'น้ำหนัก (kg.)',
          hint: 'กรอกน้ำหนักของคุณ',
        ),
        MeasurementField(
          controller: _height,
          label: 'ส่วนสูง (cm.)',
          hint: 'กรอกส่วนสูงของคุณ',
          isLast: true,
          onDone: _calculate,
        ),
      ],
      metric: 'BMI',
      result: result,
      resultCaption: result == null ? 'การแปรผล' : bmiCategory(result),
      errorText: _errorText,
      onCalculate: _calculate,
      onReset: _reset,
    );
  }
}
