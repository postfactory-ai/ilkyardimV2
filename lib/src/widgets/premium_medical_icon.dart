import 'dart:ui';
import 'package:flutter/material.dart';

/// Flagship "Sticker" icon holder for raster (WebP/PNG) micro-illustrations.
/// - No SVG dependency
/// - Stable layout across devices
class PremiumMedicalIcon extends StatelessWidget {
  final String asset;
  final double size;

  const PremiumMedicalIcon({
    super.key,
    required this.asset,
    this.size = 56,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    final r = BorderRadius.circular(size * 0.32);

    return ClipRRect(
      borderRadius: r,
      child: Stack(
        children: [
          // Soft glass base (daha "acil" hissi için kırmızı vurgulu)
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  cs.primary.withOpacity(0.48),
                  cs.primary.withOpacity(0.12),
                ],
              ),
            ),
          ),

          // Frost
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(color: Colors.white.withOpacity(0.04)),
            ),
          ),

          // Subtle inner shade (simetrik; optik "kayma" hissini azaltır)
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 1.2,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.18),
                  ],
                  stops: const [0.65, 1.0],
                ),
              ),
            ),
          ),

          // Border
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: r,
                border: Border.all(color: Colors.white.withOpacity(0.16)),
              ),
            ),
          ),

          // Illustration
          Center(
            child: SizedBox(
              width: size * 0.78,
              height: size * 0.78,
              child: Transform.scale(
                // Asset'lerin kendi iç boşluklarını "optik" olarak telafi eder.
                scale: 1.25,
                child: Image.asset(
                  asset,
                  fit: BoxFit.contain,
                  alignment: Alignment.center,
                  filterQuality: FilterQuality.high,
                  gaplessPlayback: true,
                  errorBuilder: (_, __, ___) => Icon(
                    Icons.image_not_supported_outlined,
                    size: size * 0.42,
                    color: Colors.white.withOpacity(0.70),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
