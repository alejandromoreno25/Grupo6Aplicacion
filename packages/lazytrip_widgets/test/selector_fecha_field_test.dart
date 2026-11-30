import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lazytrip_widgets/lazytrip_widgets.dart';

Widget _envolver(Widget hijo) => MaterialApp(
      home: Scaffold(body: Center(child: SizedBox(width: 300, child: hijo))),
    );

final _minima = DateTime(2026, 1, 1);
final _maxima = DateTime(2030, 12, 31);

void main() {
  group('SelectorFechaField', () {
    test('formatear devuelve dd/mm/aaaa', () {
      expect(SelectorFechaField.formatear(DateTime(2026, 6, 2)), '02/06/2026');
    });

    testWidgets('vacío muestra el texto guía y la etiqueta', (tester) async {
      await tester.pumpWidget(_envolver(const SelectorFechaField(etiqueta: 'FECHA')));
      expect(find.text('dd/mm/aaaa'), findsOneWidget);
      expect(find.text('FECHA'), findsOneWidget);
    });

    testWidgets('muestra la fechaInicial que recibe', (tester) async {
      await tester.pumpWidget(_envolver(SelectorFechaField(fechaInicial: DateTime(2026, 6, 12))));
      expect(find.text('12/06/2026'), findsOneWidget);
    });

    testWidgets('al pulsarlo abre el calendario y avisa con onFechaCambiada', (tester) async {
      DateTime? recibida;
      await tester.pumpWidget(_envolver(SelectorFechaField(
        fechaInicial: DateTime(2026, 6, 12),
        fechaMinima: _minima,
        fechaMaxima: _maxima,
        onFechaCambiada: (f) => recibida = f,
      )));

      await tester.tap(find.byType(SelectorFechaField));
      await tester.pumpAndSettle();
      expect(find.byType(DatePickerDialog), findsOneWidget);

      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(recibida, DateTime(2026, 6, 12));
      expect(find.text('12/06/2026'), findsOneWidget);
    });

    testWidgets('si se cancela no avisa', (tester) async {
      var avisos = 0;
      await tester.pumpWidget(_envolver(SelectorFechaField(
        fechaMinima: _minima,
        fechaMaxima: _maxima,
        onFechaCambiada: (_) => avisos++,
      )));

      await tester.tap(find.byType(SelectorFechaField));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(avisos, 0);
      expect(find.text('dd/mm/aaaa'), findsOneWidget);
    });

    testWidgets('deshabilitado no abre el calendario', (tester) async {
      await tester.pumpWidget(_envolver(const SelectorFechaField(habilitado: false)));
      await tester.tap(find.byType(SelectorFechaField));
      await tester.pumpAndSettle();
      expect(find.byType(DatePickerDialog), findsNothing);
    });

    testWidgets('mide al menos 48 dp de alto (accesibilidad)', (tester) async {
      await tester.pumpWidget(_envolver(const SelectorFechaField()));
      expect(tester.getSize(find.byType(SelectorFechaField)).height, greaterThanOrEqualTo(48));
    });
  });
}
