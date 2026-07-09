import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/constants/app_colors.dart';
import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'presentation/screens/about_screen.dart';
import 'presentation/screens/actividades/actividades_list_screen.dart';
import 'presentation/screens/banco_sfv/banco_cargas_screen.dart';
import 'presentation/screens/banco_sfv/banco_evidencias_screen.dart';
import 'presentation/screens/banco_sfv/banco_inspeccion_screen.dart';
import 'presentation/screens/banco_sfv/bancos_menu_screen.dart';
import 'presentation/screens/clientes/cliente_form_screen.dart';
import 'presentation/screens/clientes/clientes_list_screen.dart';
import 'presentation/screens/empresa_config_screen.dart';
import 'presentation/screens/handshake_screen.dart';
import 'presentation/screens/informes/informe_form_screen.dart';
import 'presentation/screens/informes/informes_list_screen.dart';
import 'presentation/screens/login_screen.dart';
import 'presentation/screens/manual_screen.dart';
import 'presentation/screens/perfil_tecnico_screen.dart';
import 'presentation/screens/preguntas/preguntas_list_screen.dart';
import 'presentation/screens/registration_screen.dart';
import 'presentation/screens/splash_screen.dart';
import 'presentation/screens/sync_preferences_screen.dart';

class ServiTecApp extends ConsumerWidget {
  const ServiTecApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: AppColors.background,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );

    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      builder: (context, child) {
        final mediaQuery = MediaQuery.of(context);
        return MediaQuery(
          data: mediaQuery.copyWith(
            textScaler: mediaQuery.textScaler.clamp(
              minScaleFactor: 0.9,
              maxScaleFactor: 1.3,
            ),
          ),
          child: child!,
        );
      },
      home: const SplashScreen(),
      onGenerateRoute: _onGenerateRoute,
    );
  }

  Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/clientes':
        return MaterialPageRoute(
          builder: (_) => const ClientesListScreen(),
          settings: settings,
        );
      case '/clientes/nuevo':
        return MaterialPageRoute(
          builder: (_) => const ClienteFormScreen(),
          settings: settings,
        );
      case '/informes':
        return MaterialPageRoute(
          builder: (_) => const InformesListScreen(),
          settings: settings,
        );
      case '/informes/nuevo':
        return MaterialPageRoute(
          builder: (_) => const InformeFormScreen(),
          settings: settings,
        );
      case '/preguntas':
        return MaterialPageRoute(
          builder: (_) => const PreguntasListScreen(),
          settings: settings,
        );
      case '/actividades':
        return MaterialPageRoute(
          builder: (_) => const ActividadesListScreen(),
          settings: settings,
        );
      case '/bancos':
        return MaterialPageRoute(
          builder: (_) => const BancosMenuScreen(),
          settings: settings,
        );
      case '/banco-evidencias':
        return MaterialPageRoute(
          builder: (_) => const BancoEvidenciasScreen(),
          settings: settings,
        );
      case '/banco-cargas':
        return MaterialPageRoute(
          builder: (_) => const BancoCargasScreen(),
          settings: settings,
        );
      case '/banco-inspeccion':
        return MaterialPageRoute(
          builder: (_) => const BancoInspeccionScreen(),
          settings: settings,
        );
      case '/perfil':
        return MaterialPageRoute(
          builder: (_) => const PerfilTecnicoScreen(),
          settings: settings,
        );
      case '/about':
        return MaterialPageRoute(
          builder: (_) => const AboutScreen(),
          settings: settings,
        );
      case '/manual':
        return MaterialPageRoute(
          builder: (_) => const ManualScreen(),
          settings: settings,
        );
      case '/empresa':
        return MaterialPageRoute(
          builder: (_) => const EmpresaConfigScreen(),
          settings: settings,
        );
      case '/handshake':
        return MaterialPageRoute(
          builder: (_) => const HandshakeScreen(),
          settings: settings,
        );
      case '/sync-prefs':
        return MaterialPageRoute(
          builder: (_) => const SyncPreferencesScreen(),
          settings: settings,
        );
      case '/registro':
        return MaterialPageRoute(
          builder: (_) => const RegistrationScreen(),
          settings: settings,
        );
      case '/login':
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('No encontrada')),
            body: const Center(child: Text('Pantalla no disponible')),
          ),
          settings: settings,
        );
    }
  }


}
