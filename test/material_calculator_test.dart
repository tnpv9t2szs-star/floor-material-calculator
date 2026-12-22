import 'package:floor_material_calculator/material_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('calculateMaterialRequirementKg', () {
    test('laskee materiaalitarpeen kilogrammoina', () {
      final result = calculateMaterialRequirementKg(
        areaSquareMeters: 20,
        thicknessMillimeters: 5,
        specificWeightKilogramsPerCubicMeter: 1200,
      );

      expect(result, closeTo(120, 0.0001));
    });

    test('muuntaa paksuuden millimetreistä metreiksi', () {
      final result = calculateMaterialRequirementKg(
        areaSquareMeters: 10,
        thicknessMillimeters: 10,
        specificWeightKilogramsPerCubicMeter: 800,
      );

      expect(result, closeTo(80, 0.0001));
    });

    test('hyväksyy desimaaliluvut', () {
      final result = calculateMaterialRequirementKg(
        areaSquareMeters: 12.5,
        thicknessMillimeters: 2.5,
        specificWeightKilogramsPerCubicMeter: 1000,
      );

      expect(result, closeTo(31.25, 0.0001));
    });

    test('hylkää nollan ja negatiiviset arvot', () {
      expect(
        () => calculateMaterialRequirementKg(
          areaSquareMeters: 0,
          thicknessMillimeters: 5,
          specificWeightKilogramsPerCubicMeter: 1200,
        ),
        throwsArgumentError,
      );
      expect(
        () => calculateMaterialRequirementKg(
          areaSquareMeters: 20,
          thicknessMillimeters: -5,
          specificWeightKilogramsPerCubicMeter: 1200,
        ),
        throwsArgumentError,
      );
    });
  });

  group('parseDecimal', () {
    test('hyväksyy desimaalipilkun ja -pisteen', () {
      expect(parseDecimal('12,5'), 12.5);
      expect(parseDecimal('12.5'), 12.5);
    });

    test('hylkää virheellisen luvun', () {
      expect(() => parseDecimal('abc'), throwsFormatException);
      expect(() => parseDecimal('NaN'), throwsFormatException);
    });
  });

  test('formatKilograms käyttää desimaalipilkkua', () {
    expect(formatKilograms(120), '120,00');
    expect(formatKilograms(31.25), '31,25');
  });
}
