import 'package:flutter/material.dart';

/// Paleta de colores profesionales para ServiTec.
///
/// Basada en una identidad corporativa tecnica:
/// - Azul marino: confianza, profesionalismo
/// - Teal/Cyan: tecnologia, innovacion
/// - Naranja: alertas, acentos
/// - Grises: neutralidad, limpieza
class AppColors {
  AppColors._();

  // === PRIMARIO (Azul Marino Corporativo) ===
  static const Color primary = Color(0xFF1565C0);
  static const Color primaryLight = Color(0xFF5E92F3);
  static const Color primaryDark = Color(0xFF003C8F);
  static const Color primaryContainer = Color(0xFFD1E4FF);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onPrimaryContainer = Color(0xFF001D36);

  // === SECUNDARIO (Teal - Tecnologia) ===
  static const Color secondary = Color(0xFF00696E);
  static const Color secondaryLight = Color(0xFF4FB8BD);
  static const Color secondaryDark = Color(0xFF00373A);
  static const Color secondaryContainer = Color(0xFF9CF1F6);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color onSecondaryContainer = Color(0xFF002021);

  // === TERCERIARIO (Naranja - Alertas/Acentos) ===
  static const Color tertiary = Color(0xFFB3261E);
  static const Color tertiaryLight = Color(0xFFE66960);
  static const Color tertiaryDark = Color(0xFF7E0000);
  static const Color tertiaryContainer = Color(0xFFFFDAD6);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color onTertiaryContainer = Color(0xFF410002);

  // === ESTADO ===
  static const Color success = Color(0xFF2E7D32);
  static const Color successLight = Color(0xFF4CAF50);
  static const Color successContainer = Color(0xFFB8F5C0);

  static const Color warning = Color(0xFFF57C00);
  static const Color warningLight = Color(0xFFFFB74D);
  static const Color warningContainer = Color(0xFFFFE0B2);

  static const Color error = Color(0xFFC62828);
  static const Color errorLight = Color(0xFFEF5350);
  static const Color errorContainer = Color(0xFFFFCDD2);

  static const Color info = Color(0xFF0277BD);
  static const Color infoLight = Color(0xFF29B6F6);
  static const Color infoContainer = Color(0xFFB3E5FC);

  // === NEUTROS (Fondos y superficies) ===
  static const Color background = Color(0xFFF7F9FC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFE7E8EC);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF3F4F8);
  static const Color surfaceContainer = Color(0xFFEDEEF2);
  static const Color surfaceContainerHigh = Color(0xFFE7E8EC);
  static const Color surfaceContainerHighest = Color(0xFFE1E2E6);
  static const Color onSurface = Color(0xFF1A1C1E);
  static const Color onSurfaceVariant = Color(0xFF43474E);

  // === LINEAS Y BORDES ===
  static const Color outline = Color(0xFF73777F);
  static const Color outlineVariant = Color(0xFFC3C7CF);

  // === TEXTO ===
  static const Color textPrimary = Color(0xFF1A1C1E);
  static const Color textSecondary = Color(0xFF43474E);
  static const Color textHint = Color(0xFF73777F);
  static const Color textDisabled = Color(0xFFBDBDBD);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textOnDark = Color(0xFFFFFFFF);

  // === APP BAR / HEADER ===
  static const Color appBarBg = Color(0xFF0D47A1);
  static const Color appBarFg = Color(0xFFFFFFFF);

  // === DIVIDERS ===
  static const Color divider = Color(0xFFE0E0E0);
  static const Color dividerDark = Color(0xFF424242);

  // === ICONOS ===
  static const Color iconDefault = Color(0xFF43474E);
  static const Color iconPrimary = Color(0xFF1565C0);
  static const Color iconSecondary = Color(0xFF00696E);
  static const Color iconDisabled = Color(0xFFBDBDBD);

  // === VERSION BANNER (PDF) ===
  static const Color versionBannerBg = Color(0xFFFF6F00);
  static const Color versionBannerFg = Color(0xFFFFFFFF);

  // === MODO OSCURO ===
  static const Color darkPrimary = Color(0xFF8AB4F8);
  static const Color darkBackground = Color(0xFF101418);
  static const Color darkSurface = Color(0xFF1A1E22);
  static const Color darkSurfaceVariant = Color(0xFF2A2E32);
  static const Color darkOnSurface = Color(0xFFE3E2E6);
  static const Color darkOnSurfaceVariant = Color(0xFFC3C7CF);
  static const Color darkAppBar = Color(0xFF0A2E6E);

  // === GRADIENTES ===
  static const Color gradientStart = Color(0xFF0D47A1);
  static const Color gradientEnd = Color(0xFF1565C0);

  static const Color gradientAccentStart = Color(0xFF00696E);
  static const Color gradientAccentEnd = Color(0xFF00897B);
}
