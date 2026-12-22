import 'package:floor_material_calculator/material_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('calculateMaterialRequirementKg', () {
    test('laskee materiaalitarpeen kilogrammoina', () {
      final result = calculateMaterialRequirementKg(
        areaSquareMeters: 20,
        thicknessMillimeters: 5,
        specificWeightGramsPerCubicCentimeter: 1.2,
      );

      expect(result, closeTo(120, 0.0001));
    });

    test('laskee 100 m², 12 mm ja 1,2 g/cm³ oikein', () {
      final result = calculateMaterialRequirementKg(
        areaSquareMeters: 100,
        thicknessMillimeters: 12,
        specificWeightGramsPerCubicCentimeter: 1.2,
      );

      expect(result, closeTo(1440, 0.0001));
    });

    test('laskee g/cm³-ominaispainolla', () {
      final result = calculateMaterialRequirementKg(
        areaSquareMeters: 10,
        thicknessMillimeters: 10,
        specificWeightGramsPerCubicCentimeter: 0.8,
      );

      expect(result, closeTo(80, 0.0001));
    });

    test('hyväksyy desimaaliluvut', () {
      final result = calculateMaterialRequirementKg(
        areaSquareMeters: 12.5,
        thicknessMillimeters: 2.5,
        specificWeightGramsPerCubicCentimeter: 1,
      );

      expect(result, closeTo(31.25, 0.0001));
    });

    test('hylkää nollan ja negatiiviset arvot', () {
      expect(
        () => calculateMaterialRequirementKg(
          areaSquareMeters: 0,
          thicknessMillimeters: 5,
          specificWeightGramsPerCubicCentimeter: 1.2,
        ),
        throwsArgumentError,
      );
      expect(
        () => calculateMaterialRequirementKg(
          areaSquareMeters: 20,
          thicknessMillimeters: -5,
          specificWeightGramsPerCubicCentimeter: 1.2,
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
