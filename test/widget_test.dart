import 'package:flutter_test/flutter_test.dart';

import 'package:fermus/main.dart';

void main() {
  testWidgets('Diáfono muestra la píldora de navegación y alterna pantallas',
      (WidgetTester tester) async {
    await tester.pumpWidget(const DiafonoApp());
    await tester.pumpAndSettle();

    // Pantalla inicial: Inicio.
    expect(find.text('Inicio'), findsOneWidget);

    // Alternar a Biblioteca mediante la barra flotante.
    await tester.tap(find.text('Biblioteca'));
    await tester.pumpAndSettle();
    expect(find.text('Próximamente · Fase 1'), findsOneWidget);
  });
}
