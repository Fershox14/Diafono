import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../utils/liquid_glass.dart';
import '../utils/nav_bar_item.dart';
import '../../features/biblioteca/presentation/screens/biblioteca_screen.dart';
import '../../features/buscar/presentation/screens/buscar_screen.dart';
import '../../features/inicio/presentation/screens/inicio_screen.dart';
import '../../features/perfil/presentation/screens/perfil_screen.dart';

/// Barra de navegación inferior flotante estilo píldora "Liquid Glass".
///
/// Flota sobre el contenido con margen, desenfoca lo que hay detrás
/// (BackdropFilter) y muestra un borde especular sutil. Permite alternar
/// entre las 4 pantallas principales con transiciones fluidas.
class LiquidGlassNavBar extends StatelessWidget {
  const LiquidGlassNavBar({
    super.key,
    required this.currentIndex,
    required this.onItemSelected,
  });

  final int currentIndex;
  final ValueChanged<int> onItemSelected;

  static const List<NavItem> _items = [
    NavItem(
      label: 'Inicio',
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
    ),
    NavItem(
      label: 'Buscar',
      icon: Icons.search,
      activeIcon: Icons.search_rounded,
    ),
    NavItem(
      label: 'Biblioteca',
      icon: Icons.library_music_outlined,
      activeIcon: Icons.library_music_rounded,
    ),
    NavItem(
      label: 'Perfil',
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;

    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppConstants.navBarMargin,
          0,
          AppConstants.navBarMargin,
          bottomInset > 0 ? bottomInset : AppConstants.navBarMargin,
        ),
        child: SizedBox(
          height: AppConstants.navBarHeight,
          child: LiquidGlass(
            blurSigma: AppConstants.navBlurSigma,
            borderRadius: BorderRadius.circular(AppConstants.navBarRadius),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: List.generate(_items.length, (i) {
                return LiquidGlassNavItem(
                  item: _items[i],
                  index: i,
                  currentIndex: currentIndex,
                  onTap: onItemSelected,
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

/// Shell principal: gestiona el índice activo, alterna las 4 pantallas con
/// fundido + ligero desplazamiento, y pinta la píldora flotante encima.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  static const routeName = '/';

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _currentIndex = 0;

  static const List<Widget> _screens = [
    InicioScreen(),
    BuscarScreen(),
    BibliotecaScreen(),
    PerfilScreen(),
  ];

  void _onItemSelected(int index) {
    if (index == _currentIndex) return;
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // el contenido pasa por debajo del vidrio
      body: Stack(
        children: [
          // Pantallas activas con transición fluida.
          Positioned.fill(
            child: AnimatedSwitcher(
              duration: AppConstants.kPageAnimDuration,
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (child, animation) {
                final fade = CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOut,
                );
                final slide = Tween<Offset>(
                  begin: const Offset(0, 0.03),
                  end: Offset.zero,
                ).animate(fade);
                return FadeTransition(
                  opacity: fade,
                  child: SlideTransition(position: slide, child: child),
                );
              },
              child: KeyedSubtree(
                key: ValueKey<int>(_currentIndex),
                child: _screens[_currentIndex],
              ),
            ),
          ),
          // Píldora de navegación flotante.
          LiquidGlassNavBar(
            currentIndex: _currentIndex,
            onItemSelected: _onItemSelected,
          ),
        ],
      ),
    );
  }
}
