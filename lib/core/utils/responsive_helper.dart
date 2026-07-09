import 'package:flutter/widgets.dart';
import '../constants/app_constants.dart';

/// Helper para diseno responsive adaptado a tablet.
///
/// Detecta el tipo de dispositivo y orientacion para:
/// - Adaptar layouts (una columna vs split panel)
/// - Ajustar tamano de fuentes y paddings
/// - Mostrar/ocultar paneles laterales
class ResponsiveHelper {
  ResponsiveHelper._();

  /// Obtiene el ancho de pantalla del contexto.
  static double screenWidth(BuildContext context) =>
      MediaQuery.sizeOf(context).width;

  /// Obtiene el alto de pantalla del contexto.
  static double screenHeight(BuildContext context) =>
      MediaQuery.sizeOf(context).height;

  /// Verifica si es un telefono (ancho < 600).
  static bool isPhone(BuildContext context) =>
      screenWidth(context) < AppConstants.tabletBreakpoint;

  /// Verifica si es un tablet (ancho >= 600 y < 1200).
  static bool isTablet(BuildContext context) {
    final w = screenWidth(context);
    return w >= AppConstants.tabletBreakpoint && w < AppConstants.desktopBreakpoint;
  }

  /// Verifica si es desktop / tablet grande (ancho >= 1200).
  static bool isDesktop(BuildContext context) =>
      screenWidth(context) >= AppConstants.desktopBreakpoint;

  /// Verifica si esta en orientacion portrait.
  static bool isPortrait(BuildContext context) =>
      MediaQuery.orientationOf(context) == Orientation.portrait;

  /// Verifica si esta en orientacion landscape.
  static bool isLandscape(BuildContext context) =>
      MediaQuery.orientationOf(context) == Orientation.landscape;

  /// Verifica si deberia usar split panel (dos columnas).
  static bool shouldUseSplitView(BuildContext context) =>
      screenWidth(context) >= AppConstants.tabletBreakpoint;

  /// Numero de columnas para grid segun ancho.
  static int gridColumns(BuildContext context) {
    final w = screenWidth(context);
    if (w < AppConstants.tabletBreakpoint) return 1;
    if (w < 900) return 2;
    if (w < AppConstants.desktopBreakpoint) return 3;
    return 4;
  }

  /// Numero de columnas para grid de imagenes.
  static int imageGridColumns(BuildContext context) {
    final w = screenWidth(context);
    if (w < AppConstants.tabletBreakpoint) return 2;
    if (w < 900) return 3;
    if (w < AppConstants.desktopBreakpoint) return 4;
    return 5;
  }

  /// Padding horizontal adaptativo segun el ancho.
  static double horizontalPadding(BuildContext context) {
    final w = screenWidth(context);
    if (w < AppConstants.tabletBreakpoint) return 16;
    if (w < AppConstants.desktopBreakpoint) return 24;
    return 32;
  }

  /// Ancho maximo de contenido centrado (para forms en tablet).
  static double maxFormWidth(BuildContext context) {
    final w = screenWidth(context);
    if (w >= AppConstants.desktopBreakpoint) return 700;
    if (w >= AppConstants.tabletBreakpoint) return 600;
    return double.infinity;
  }

  /// Ancho del panel lateral en split view.
  static double sidePanelWidth(BuildContext context) {
    final w = screenWidth(context) * AppConstants.splitPanelRatio;
    return w.clamp(
      AppConstants.minSidePanelWidth,
      AppConstants.maxSidePanelWidth,
    );
  }

  /// Ancho disponible para contenido principal en split view.
  static double mainContentWidth(BuildContext context) {
    final w = screenWidth(context);
    if (shouldUseSplitView(context)) {
      return w - sidePanelWidth(context);
    }
    return w;
  }

  /// Factor de escala para densidad de contenido.
  static double contentScale(BuildContext context) {
    final w = screenWidth(context);
    if (w < AppConstants.tabletBreakpoint) return 1.0;
    if (w < AppConstants.desktopBreakpoint) return 1.1;
    return 1.2;
  }

  /// Tamano de icono adaptativo.
  static double iconSize(BuildContext context, {double base = 24}) {
    return base * contentScale(context);
  }

  /// Verifica si el teclado esta visible.
  static bool isKeyboardVisible(BuildContext context) =>
      MediaQuery.viewInsetsOf(context).bottom > 0;

  /// Altura segura disponible (sin barras del sistema).
  static double availableHeight(BuildContext context) =>
      MediaQuery.sizeOf(context).height -
      MediaQuery.paddingOf(context).top -
      MediaQuery.paddingOf(context).bottom;
}

/// Extensiones para usar ResponsiveHelper mas facilmente.
extension ResponsiveContext on BuildContext {
  bool get isPhone => ResponsiveHelper.isPhone(this);
  bool get isTablet => ResponsiveHelper.isTablet(this);
  bool get isDesktop => ResponsiveHelper.isDesktop(this);
  bool get isPortrait => ResponsiveHelper.isPortrait(this);
  bool get isLandscape => ResponsiveHelper.isLandscape(this);
  bool get shouldUseSplitView => ResponsiveHelper.shouldUseSplitView(this);
  double get screenWidth => ResponsiveHelper.screenWidth(this);
  double get screenHeight => ResponsiveHelper.screenHeight(this);
}
