import 'package:flutter/material.dart';

import 'core/constants/app_constants.dart';
import 'core/router/home_shell.dart';
import 'themes/app_colors.dart';
import 'themes/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // TODO(Fase 2): inicializar base de datos local offline (Hive / Isar).
  runApp(const DiafonoApp());
}

/// Punto de entrada de Diáfono — app de música móvil.
class DiafonoApp extends StatelessWidget {
  const DiafonoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      home: const HomeShell(),
    );
  }
}

/// Fondo decorativo con "orbes" de color difuso: permite apreciar el efecto
/// de desenfoque (blur) de la píldora Liquid Glass al desplazarla sobre él.
/// Disponible para las pantallas de Fase 1.
class AuroraBackdrop extends StatelessWidget {
  const AuroraBackdrop({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(-0.8, -0.9),
            radius: 1.4,
            colors: [AppColors.accent.withOpacity(0.25), Colors.transparent],
          ),
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(0.9, 0.6),
              radius: 1.2,
              colors: [
                AppColors.accentSecondary.withOpacity(0.18),
                Colors.transparent,
              ],
            ),
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.2, -0.2),
                radius: 1.0,
                colors: [
                  AppColors.accentWarm.withOpacity(0.12),
                  Colors.transparent,
                ],
              ),
            ),
            child: const SizedBox.expand(),
          ),
        ),
      ),
    );
  }
}
