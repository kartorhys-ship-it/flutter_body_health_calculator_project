import 'package:flutter/material.dart';

import '../../shared/widgets/calculator_layout.dart';
import '../../shared/widgets/measurement_field.dart';
import 'domain/bmr.dart';

class BmrUI extends StatefulWidget {
  const BmrUI({super.key});

  @override
  State<BmrUI> createState() => _BmrUIState();
}

class _BmrUIState extends State<BmrUI> {
  final _formKey = GlobalKey<FormState>();
  final _weight = TextEditingController();
  final _height = TextEditingController();
  final _age = TextEditingController();
  BmrSex _sex = BmrSex.male;
  double? _result;
  String? _errorText;

  void _calculate() {
    FocusScope.of(context).unfocus();
    final isValid = _formKey.currentState!.validate();
    setState(() {
      _result = null;
      _errorText = null;
      if (!isValid) return;

      final bmr = basalMetabolicRate(
        sex: _sex,
        weightKg: MeasurementField.parseDecimal(_weight.text)!,
        heightCm: MeasurementField.parseDecimal(_height.text)!,
        ageYears: MeasurementField.parseAge(_age.text)!,
      );
      if (bmr.isFinite && bmr > 0) {
        _result = bmr;
      } else {
        _errorText = 'กรุณาตรวจสอบน้ำหนัก ส่วนสูง และอายุ';
      }
    });
  }

  void _reset() {
    FocusScope.of(context).unfocus();
    _weight.clear();
    _height.clear();
    _age.clear();
    _formKey.currentState!.reset();
    setState(() {
      _sex = BmrSex.male;
      _result = null;
      _errorText = null;
    });
  }

  Widget _sexButton(BmrSex sex, String label) {
    final selected = _sex == sex;
    return Expanded(
      child: Semantics(
        selected: selected,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: selected ? const Color(0xFFB9DDF7) : Colors.white,
            foregroundColor: selected
                ? const Color(0xFF15477C)
                : Colors.black87,
            minimumSize: const Size(0, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(11),
            ),
          ),
          onPressed: () {
            if (selected) return;
            setState(() {
              _sex = sex;
              _result = null;
              _errorText = null;
            });
          },
          child: Text(label),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _weight.dispose();
    _height.dispose();
    _age.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CalculatorLayout(
      formKey: _formKey,
      title: 'คำนวณหาอัตราการเผาผลาญที่\nร่างกายต้องการ (BMR)',
      imageAsset: 'assets/images/bmr.png',
      imageSize: 139,
      fields: [
        const Text('เพศ', style: TextStyle(fontSize: 14)),
        const SizedBox(height: 6),
        Row(
          children: [
            _sexButton(BmrSex.male, 'ชาย'),
            const SizedBox(width: 15),
            _sexButton(BmrSex.female, 'หญิง'),
          ],
        ),
        const SizedBox(height: 13),
        MeasurementField(
          controller: _weight,
          label: 'น้ำหนัก (kg.)',
          hint: 'กรอกน้ำหนักของคุณ',
        ),
        MeasurementField(
          controller: _height,
          label: 'ส่วนสูง (cm.)',
          hint: 'กรอกส่วนสูงของคุณ',
        ),
        MeasurementField(
          controller: _age,
          label: 'อายุ (ปี)',
          hint: 'กรอกอายุของคุณ',
          wholeNumber: true,
          isLast: true,
          onDone: _calculate,
        ),
      ],
      metric: 'BMR',
      result: _result,
      resultCaption: 'kcal/day',
      errorText: _errorText,
      onCalculate: _calculate,
      onReset: _reset,
    );
  }
}
