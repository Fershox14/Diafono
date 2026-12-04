/// Constantes globales de la aplicación Diáfono.
abstract final class AppConstants {
  static const String appName = 'Diáfono';

  // Barra de navegación flotante (píldora Liquid Glass)
  static const double navBarHeight = 68;
  static const double navBarMargin = 20;
  static const double navBarRadius = 34; // píldora perfectamente redondeada
  static const double navBlurSigma = 18;

  // Animations
  static const Duration kNavAnimDuration = Duration(milliseconds: 320);
  static const Duration kPageAnimDuration = Duration(milliseconds: 380);
}
