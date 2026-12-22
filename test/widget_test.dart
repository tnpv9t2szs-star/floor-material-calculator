import 'package:floor_material_calculator/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('laskee materiaalitarpeen käyttäjän syötteistä', (tester) async {
    await tester.pumpWidget(const MainApp());

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(1), '20');
    await tester.enterText(fields.at(2), '5');
    await tester.enterText(fields.at(3), '1200');
    await tester.ensureVisible(find.text('Laske'));
    await tester.tap(find.text('Laske'));
    await tester.pump();

    expect(find.text('Materiaalitarve: 120,00 kg'), findsOneWidget);
  });
}
