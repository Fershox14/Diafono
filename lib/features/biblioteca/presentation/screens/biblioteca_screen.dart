import 'package:flutter/material.dart';

import '../../../core/utils/empty_screen.dart';
import '../../../themes/app_colors.dart';

/// Pantalla de Biblioteca — placeholder Fase 1.
class BibliotecaScreen extends StatelessWidget {
  const BibliotecaScreen({super.key});

  static const routeName = '/biblioteca';

  @override
  Widget build(BuildContext context) {
    return const EmptyScreen(
      title: 'Biblioteca',
      icon: Icons.library_music_rounded,
      accent: AppColors.accentWarm,
    );
  }
}
