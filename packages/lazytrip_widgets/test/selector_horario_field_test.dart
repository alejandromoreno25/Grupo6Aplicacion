import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lazytrip_widgets/lazytrip_widgets.dart';

Widget _envolver(Widget hijo) => MaterialApp(
      home: Scaffold(body: Center(child: SizedBox(width: 300, child: hijo))),
    );

void main() {
  group('SelectorHorarioField', () {
    test('formatear devuelve HH:mm', () {
      expect(SelectorHorarioField.formatear(const TimeOfDay(hour: 9, minute: 5)), '09:05');
    });

    testWidgets('vacío muestra el texto guía', (tester) async {
      await tester.pumpWidget(_envolver(const SelectorHorarioField()));
      expect(find.text('--:--'), findsOneWidget);
    });

    testWidgets('muestra la horaInicial que recibe', (tester) async {
      await tester.pumpWidget(
          _envolver(const SelectorHorarioField(horaInicial: TimeOfDay(hour: 11, minute: 30))));
      expect(find.text('11:30'), findsOneWidget);
    });

    testWidgets('al pulsarlo abre el reloj y avisa con onHoraCambiada', (tester) async {
      TimeOfDay? recibida;
      await tester.pumpWidget(_envolver(SelectorHorarioField(
        horaInicial: const TimeOfDay(hour: 9, minute: 30),
        onHoraCambiada: (h) => recibida = h,
      )));

      await tester.tap(find.byType(SelectorHorarioField));
      await tester.pumpAndSettle();
      expect(find.byType(TimePickerDialog), findsOneWidget);

      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(recibida, const TimeOfDay(hour: 9, minute: 30));
    });

    testWidgets('deshabilitado no abre el reloj', (tester) async {
      await tester.pumpWidget(_envolver(const SelectorHorarioField(habilitado: false)));
      await tester.tap(find.byType(SelectorHorarioField));
      await tester.pumpAndSettle();
      expect(find.byType(TimePickerDialog), findsNothing);
    });
  });
}
