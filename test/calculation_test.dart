import 'package:flutter_body_health_calculator_project/features/bmi/domain/bmi.dart';
import 'package:flutter_body_health_calculator_project/features/bmr/domain/bmr.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('BMI converts centimetres to metres', () {
    expect(
      bodyMassIndex(weightKg: 70, heightCm: 175),
      closeTo(22.85714, 0.00001),
    );
  });

  test('BMI applies each cut-off at the boundary', () {
    final cases = {
      18.49: 'น้ำหนักต่ำกว่าเกณฑ์',
      18.5: 'น้ำหนักสมส่วน',
      22.99: 'น้ำหนักสมส่วน',
      23.0: 'น้ำหนักเกิน',
      24.99: 'น้ำหนักเกิน',
      25.0: 'โรคอ้วนระดับ 1',
      29.99: 'โรคอ้วนระดับ 1',
      30.0: 'โรคอ้วนระดับ 2 หรืออ้วนมาก',
    };
    for (final entry in cases.entries) {
      expect(bmiCategory(entry.key), entry.value);
    }
  });

  test('BMR applies the correct coefficients for each sex', () {
    for (final (sex, expected) in [
      (BmrSex.male, 1695.667),
      (BmrSex.female, 1507.133),
    ]) {
      final bmr = basalMetabolicRate(
        sex: sex,
        weightKg: 70,
        heightCm: 175,
        ageYears: 30,
      );
      expect(bmr, closeTo(expected, 0.00001));
    }
  });
}
