import 'package:flutter/material.dart';

import '../../../core/utils/empty_screen.dart';
import '../../../themes/app_colors.dart';

/// Pantalla de Perfil — placeholder Fase 1.
class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  static const routeName = '/perfil';

  @override
  Widget build(BuildContext context) {
    return const EmptyScreen(
      title: 'Perfil',
      icon: Icons.person_rounded,
      accent: Color(0xFFFFB84D),
    );
  }
}
