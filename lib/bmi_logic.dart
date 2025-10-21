double? calculateBMI(double weightKg, double heightCm) {
  if (weightKg <= 0 || heightCm <= 0) return null;
  double heightM = heightCm / 100;
  return weightKg / (heightM * heightM);
}

String bmiCategory(double bmi) {
  if (bmi < 18.5)
    return 'Underweight';
  else if (bmi < 25)
    return 'Normal';
  else if (bmi < 30)
    return 'Overweight';
  else
    return 'Obese';
}
