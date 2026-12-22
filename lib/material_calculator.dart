double parseDecimal(String value) {
  final parsed = double.tryParse(value.trim().replaceAll(',', '.'));
  if (parsed == null || !parsed.isFinite) {
    throw const FormatException('Virheellinen luku');
  }
  return parsed;
}

double calculateMaterialRequirementKg({
  required double areaSquareMeters,
  required double thicknessMillimeters,
  required double specificWeightGramsPerCubicCentimeter,
}) {
  _requirePositive(areaSquareMeters, 'areaSquareMeters');
  _requirePositive(thicknessMillimeters, 'thicknessMillimeters');
  _requirePositive(
    specificWeightGramsPerCubicCentimeter,
    'specificWeightGramsPerCubicCentimeter',
  );
  return areaSquareMeters *
      thicknessMillimeters *
      specificWeightGramsPerCubicCentimeter;
}

String formatKilograms(double value) {
  return value.toStringAsFixed(2).replaceAll('.', ',');
}

void _requirePositive(double value, String parameterName) {
  if (!value.isFinite || value <= 0) {
    throw ArgumentError.value(
      value,
      parameterName,
      'must be greater than zero',
    );
  }
}
