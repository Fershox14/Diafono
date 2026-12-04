import 'dart:ui';

import 'package:flutter/material.dart';

import '../../themes/app_colors.dart';

/// Widget reutilizable "Liquid Glass".
///
/// Combina:
///  * [BackdropFilter] con desenfoque (blur) para el efecto vidrio esmerilado.
///  * Un tinte translúcido sobre el fondo desenfocado.
///  * Un borde especular sutil: degradado claro arriba -> casi invisible abajo,
///    imitando el reflejo de la luz sobre un cristal líquido.
class LiquidGlass extends StatelessWidget {
  const LiquidGlass({
    super.key,
    required this.child,
    this.borderRadius = BorderRadius.circular(34),
    this.blurSigma = 18,
    this.tint = AppColors.surfaceGlass,
    this.padding,
  });

  final Widget child;
  final BorderRadius borderRadius;
  final double blurSigma;
  final Color tint;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            // Tinte de vidrio + brillo especular superior interno.
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.alphaBlend(AppColors.specularHighlight.withOpacity(0.35), tint),
                tint,
                Colors.black.withOpacity(0.10),
              ],
              stops: const [0.0, 0.45, 1.0],
            ),
            // Borde especular sutil (más brillante en la parte superior).
            border: Border.all(
              width: 1.1,
              strokeAlign: BorderSide.strokeAlignInside,
              color: AppColors.specularBorder,
            ),
          ),
          child: Padding(padding: padding ?? EdgeInsets.zero, child: child),
        ),
      ),
    );
  }
}
