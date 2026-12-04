import 'package:flutter/material.dart';

/// Paleta de colores de Diáfono.
///
/// Estética "Liquid Glass": superficies translúcidas sobre fondos profundos
/// con acentos vibrantes tipo aurora.
abstract final class AppColors {
  // Fondos
  static const Color background = Color(0xFF0B0B12);
  static const Color backgroundAlt = Color(0xFF12121C);
  static const Color surfaceGlass = Color(0x1AEFFFFFF); // blanco ~10%
  static const Color surfaceGlassStrong = Color(0x26FFFFFF); // blanco ~15%
  static const Color specularBorder = Color(0x40FFFFFF); // borde especular
  static const Color specularHighlight = Color(0x66FFFFFF); // brillo superior

  // Acentos (aurora)
  static const Color accent = Color(0xFF7C5CFF);
  static const Color accentSecondary = Color(0xFF00D4C8);
  static const Color accentWarm = Color(0xFFFF6B9D);

  // Texto
  static const Color textPrimary = Color(0xFFF4F4F8);
  static const Color textSecondary = Color(0xB3FFFFFF); // 70%
  static const Color textTertiary = Color(0x80FFFFFF); // 50%

  // Iconos
  static const Color iconInactive = Color(0x99FFFFFF);
}
