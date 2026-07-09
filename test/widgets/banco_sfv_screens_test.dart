import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:servitec/presentation/screens/banco_sfv/bancos_menu_screen.dart';

void main() {
  group('BancosMenuScreen', () {
    testWidgets('displays bank menu options', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: BancosMenuScreen()),
      );

      expect(find.text('Bancos'), findsOneWidget);
      expect(find.text('Banco de Actividades'), findsOneWidget);
      expect(find.text('Banco de Preguntas'), findsOneWidget);
      expect(find.text('Banco Evidencias SFV'), findsOneWidget);
    });

    testWidgets('displays subtitle for activities', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: BancosMenuScreen()),
      );

      expect(find.text('Actividades predefinidas para informes'), findsOneWidget);
    });
  });
}
