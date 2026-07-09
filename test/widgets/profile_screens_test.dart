import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:servitec/presentation/screens/about_screen.dart';
import 'package:servitec/presentation/screens/manual_screen.dart';

void main() {
  group('AboutScreen', () {
    testWidgets('displays app title in appbar', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: AboutScreen()),
      );

      expect(find.text('Acerca de'), findsOneWidget);
    });

    testWidgets('displays about content', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: AboutScreen()),
      );

      expect(find.textContaining('ServiTec'), findsWidgets);
    });
  });

  group('ManualScreen', () {
    testWidgets('displays manual sections', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: ManualScreen()),
      );

      expect(find.text('Manual de Usuario'), findsOneWidget);
      expect(find.text('Configuracion Inicial'), findsOneWidget);
      expect(find.text('Informes Tecnicos'), findsOneWidget);
    });
  });
}
