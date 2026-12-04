import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../themes/app_colors.dart';

/// Elemento de la barra de navegación inferior flotante.
class NavItem {
  const NavItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
}

/// Índice individual de la píldora Liquid Glass.
///
/// El ítem activo muestra una "píldora interna" luminosa que se desliza
/// suavemente (animación implícita) detrás del icono seleccionado.
class LiquidGlassNavItem extends StatelessWidget {
  const LiquidGlassNavItem({
    super.key,
    required this.item,
    required this.index,
    required this.currentIndex,
    required this.onTap,
  });

  final NavItem item;
  final int index;
  final int currentIndex;
  final ValueChanged<int> onTap;

  bool get _isActive => index == currentIndex;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Semantics(
        button: true,
        selected: _isActive,
        label: item.label,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => onTap(index),
          child: AnimatedContainer(
            duration: AppConstants.kNavAnimDuration,
            curve: Curves.easeOutCubic,
            margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppConstants.navBarRadius - 10),
              gradient: _isActive
                  ? LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.accent.withOpacity(0.55),
                        AppColors.accentSecondary.withOpacity(0.35),
                      ],
                    )
                  : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _isActive ? item.activeIcon : item.icon,
                  size: 24,
                  color: _isActive
                      ? AppColors.textPrimary
                      : AppColors.iconInactive,
                ),
                const SizedBox(height: 2),
                AnimatedDefaultTextStyle(
                  duration: AppConstants.kNavAnimDuration,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: _isActive ? FontWeight.w700 : FontWeight.w500,
                    color: _isActive
                        ? AppColors.textPrimary
                        : AppColors.textTertiary,
                  ),
                  child: Text(item.label),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
