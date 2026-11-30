import 'package:flutter_test/flutter_test.dart';
import 'package:lazytrip/main.dart';

import 'fakes.dart';

void main() {
  testWidgets('la app arranca en el inicio y abre el paso 1', (tester) async {
    await tester.pumpWidget(LazyTripApp(
      viajeRepository: ViajeRepositoryFalso(),
      itinerarioRepository: ItinerarioRepositoryFalso(),
    ));
    await tester.pumpAndSettle();
    expect(find.text('¿Qué quieres hacer hoy?'), findsOneWidget);

    await tester.tap(find.text('Nuevo viaje'));
    await tester.pumpAndSettle();
    expect(find.text('Elige cualquier destino'), findsOneWidget);
    expect(find.text('PASO 1 DE 3'), findsOneWidget);
  });

  testWidgets('si falta información, Continuar muestra los errores', (tester) async {
    await tester.pumpWidget(LazyTripApp(
      viajeRepository: ViajeRepositoryFalso(),
      itinerarioRepository: ItinerarioRepositoryFalso(),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Nuevo viaje'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Continuar  →'));
    await tester.tap(find.text('Continuar  →'));
    await tester.pumpAndSettle();
    expect(find.text('Escribe o elige un destino.'), findsOneWidget);
  });
}
