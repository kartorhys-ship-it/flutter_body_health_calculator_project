enum BmrSex { male, female }

double basalMetabolicRate({
  required BmrSex sex,
  required double weightKg,
  required double heightCm,
  required int ageYears,
}) {
  return switch (sex) {
    BmrSex.male =>
      88.362 + 13.397 * weightKg + 4.799 * heightCm - 5.677 * ageYears,
    BmrSex.female =>
      447.593 + 9.247 * weightKg + 3.098 * heightCm - 4.330 * ageYears,
  };
}
