import 'package:flutter/material.dart';

import '../../../core/utils/empty_screen.dart';
import '../../../themes/app_colors.dart';

/// Pantalla de Inicio (Home) — placeholder Fase 1.
class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  static const routeName = '/inicio';

  @override
  Widget build(BuildContext context) {
    return const EmptyScreen(
      title: 'Inicio',
      icon: Icons.home_rounded,
      accent: AppColors.accent,
    );
  }
}
