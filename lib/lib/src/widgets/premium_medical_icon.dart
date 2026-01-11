import 'dart:ui';
import 'package:flutter/material.dart';

/// Flagship "Sticker" icon holder for raster (WebP/PNG) micro-illustrations.
/// - No SVG dependency
/// - Stable layout across devices
class PremiumMedicalIcon extends StatelessWidget {
  /// Preferred icon path.
  final String? asset;

  /// Backward-compatible alias for older call sites (e.g. `assetPath:`).
  final String? assetPath;

  final double size;

  const PremiumMedicalIcon({
    super.key,
    this.asset,
    this.assetPath,
    this.size = 52,
  }) : assert(asset != null || assetPath != null,
            'Provide either asset or assetPath');

  @override
  Widget build(BuildContext context) {
    final resolvedAsset = asset ?? assetPath;
    assert(
      resolvedAsset != null && resolvedAsset.isNotEmpty,
      'PremiumMedicalIcon requires either `asset` or `assetPath`.',
    );

    final cs = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(size * 0.34),
      child: Stack(
        children: [
          // Soft glass base
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  cs.primary.withOpacity(0.38),
                  cs.primary.withOpacity(0.10),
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

          // Top highlight
          Positioned(
            left: size * 0.12,
            right: size * 0.12,
            top: size * 0.10,
            child: Container(
              height: size * 0.18,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withOpacity(0.22),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Border
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(size * 0.34),
                border: Border.all(color: Colors.white.withOpacity(0.14)),
              ),
            ),
          ),

          // Illustration
          Center(
            child: SizedBox(
              width: size * 0.98,
              height: size * 0.98,
              child: Image.asset(
                resolvedAsset!,
                fit: BoxFit.contain,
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
        ],
      ),
    );
  }
}
