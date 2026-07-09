import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';

/// Punto de entrada de la aplicacion ServiTec.
///
/// Inicializa el ProviderScope y lanza la app.
void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    const ProviderScope(
      child: ServiTecApp(),
    ),
  );
}
