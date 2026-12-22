import 'package:floor_material_calculator/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('laskee materiaalitarpeen käyttäjän syötteistä', (tester) async {
    await tester.pumpWidget(const MainApp());

    await tester.enterText(find.byKey(const Key('area-field')), '20');
    await tester.enterText(find.byKey(const Key('thickness-field')), '5');
    await tester.enterText(find.byKey(const Key('density-field')), '1,2');
    await tester.ensureVisible(find.text('Laske'));
    await tester.tap(find.text('Laske'));
    await tester.pump();

    expect(find.text('Materiaalitarve: 120,00 kg'), findsOneWidget);
  });

  testWidgets('laskee g/cm³-ominaispainolla oikein', (tester) async {
    await tester.pumpWidget(const MainApp());

    await tester.enterText(find.byKey(const Key('area-field')), '100');
    await tester.enterText(find.byKey(const Key('thickness-field')), '12');
    await tester.enterText(find.byKey(const Key('density-field')), '1,2');
    await tester.ensureVisible(find.text('Laske'));
    await tester.tap(find.text('Laske'));
    await tester.pump();

    expect(find.text('Materiaalitarve: 1440,00 kg'), findsOneWidget);
  });

  testWidgets('valitsee ominaispainon materiaalin mukaan', (tester) async {
    await tester.pumpWidget(const MainApp());

    final expectedWeights = {
      'Boliscreed 400': '1,2',
      'Boliscreed ULW': '0,7',
      'Bolideck 1500': '1,2',
    };
    for (final entry in expectedWeights.entries) {
      await tester.tap(
        find.descendant(
          of: find.byKey(const Key('material-dropdown')),
          matching: find.byType(TextField),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(entry.key).last);
      await tester.pumpAndSettle();

      final densityField = tester.widget<TextFormField>(
        find.byKey(const Key('density-field')),
      );
      expect(densityField.controller?.text, entry.value);
    }
  });

  testWidgets('laskee valitun materiaalin ominaispainolla', (tester) async {
    await tester.pumpWidget(const MainApp());

    await tester.tap(
      find.descendant(
        of: find.byKey(const Key('material-dropdown')),
        matching: find.byType(TextField),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Boliscreed ULW').last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('area-field')), '100');
    await tester.enterText(find.byKey(const Key('thickness-field')), '12');
    await tester.ensureVisible(find.text('Laske'));
    await tester.tap(find.text('Laske'));
    await tester.pump();

    expect(find.text('Materiaalitarve: 840,00 kg'), findsOneWidget);
  });
}
