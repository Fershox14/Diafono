import 'package:flutter/material.dart';

import '../../../core/utils/empty_screen.dart';
import '../../../themes/app_colors.dart';

/// Pantalla de Buscar — placeholder Fase 1.
class BuscarScreen extends StatelessWidget {
  const BuscarScreen({super.key});

  static const routeName = '/buscar';

  @override
  Widget build(BuildContext context) {
    return const EmptyScreen(
      title: 'Buscar',
      icon: Icons.search_rounded,
      accent: AppColors.accentSecondary,
    );
  }
}
