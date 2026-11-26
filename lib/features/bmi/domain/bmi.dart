double bodyMassIndex({required double weightKg, required double heightCm}) {
  final heightMetres = heightCm / 100;
  return weightKg / (heightMetres * heightMetres);
}

String bmiCategory(double bmi) => switch (bmi) {
  < 18.5 => 'น้ำหนักต่ำกว่าเกณฑ์',
  < 23.0 => 'น้ำหนักสมส่วน',
  < 25.0 => 'น้ำหนักเกิน',
  < 30.0 => 'โรคอ้วนระดับ 1',
  _ => 'โรคอ้วนระดับ 2 หรืออ้วนมาก',
};
