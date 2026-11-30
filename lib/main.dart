import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'data/providers/itinerario_provider.dart';
import 'data/providers/sesion_provider.dart';
import 'data/providers/viaje_provider.dart';
import 'data/repositories/itinerario_repository.dart';
import 'data/repositories/viaje_repository.dart';
import 'rutas.dart';
import 'screens/fecha_screen.dart';
import 'screens/inicio_screen.dart';
import 'screens/itinerario_screen.dart';
import 'screens/mis_viajes_screen.dart';
import 'screens/pantalla_pendiente.dart';
import 'screens/presupuesto_screen.dart';
import 'theme/tema.dart';

void main() {
  runApp(const LazyTripApp());
}

class LazyTripApp extends StatelessWidget {
  /// Los repositorios se pueden cambiar (por ejemplo, por unos falsos en las
  /// pruebas). Si no se pasan, se usa el mock data.
  const LazyTripApp({super.key, this.viajeRepository, this.itinerarioRepository});

  final ViajeRepository? viajeRepository;
  final ItinerarioRepository? itinerarioRepository;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SesionProvider()),
        ChangeNotifierProvider(
          create: (_) =>
              ViajeProvider(viajeRepository ?? ViajeRepositoryMock())..cargarDestinos(),
        ),
        ChangeNotifierProvider(
          create: (_) => ItinerarioProvider(itinerarioRepository ?? ItinerarioRepositoryMock()),
        ),
      ],
      child: MaterialApp(
        title: 'LazyTrip',
        debugShowCheckedModeBanner: false,
        theme: temaLazyTrip(),
        locale: const Locale('es', 'ES'),
        supportedLocales: const [Locale('es', 'ES'), Locale('en')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        initialRoute: Rutas.inicio,
        routes: {
          Rutas.inicio: (_) => const InicioScreen(),
          Rutas.fecha: (_) => const FechaScreen(),
          Rutas.presupuesto: (_) => const PresupuestoScreen(),
          Rutas.alojamientos: (_) => const PantallaPendiente(titulo: 'Alojamientos'),
          Rutas.itinerario: (_) => const ItinerarioScreen(),
          Rutas.misViajes: (_) => const MisViajesScreen(),
          Rutas.resumen: (_) => const PantallaPendiente(titulo: 'Resumen del viaje'),
          Rutas.fotos: (_) => const PantallaPendiente(titulo: 'Fotos'),
        },
      ),
    );
  }
}
