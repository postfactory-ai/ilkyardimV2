import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'premium_medical_icon.dart';

class CategoryCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final String risk; // 'Düşük' | 'Orta' | 'Yüksek'
  final String iconAsset;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.risk,
    required this.iconAsset,
    required this.onTap,
  });

  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {
  bool _pressed = false;

  Color _riskBg(ColorScheme cs) {
    switch (widget.risk.toLowerCase()) {
      case 'yüksek':
        return const Color(0xFFB00020);
      case 'orta':
        return const Color(0xFF3D2B2B);
      default:
        return const Color(0xFF2B3D33);
    }
  }

  Color _riskFg(ColorScheme cs) {
    switch (widget.risk.toLowerCase()) {
      case 'orta':
        return cs.onSurface;
      default:
        return Colors.white;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return AnimatedScale(
      duration: const Duration(milliseconds: 110),
      curve: Curves.easeOut,
      scale: _pressed ? 0.985 : 1.0,
      child: Material(
        color: cs.surface.withOpacity(0.60),
        borderRadius: BorderRadius.circular(26),
        child: InkWell(
          borderRadius: BorderRadius.circular(26),
          onTap: widget.onTap,
          onTapDown: (_) {
            HapticFeedback.lightImpact();
            setState(() => _pressed = true);
          },
          onTapCancel: () => setState(() => _pressed = false),
          onTapUp: (_) => setState(() => _pressed = false),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: const Color(0x14FFFFFF)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x66000000),
                  blurRadius: 26,
                  offset: Offset(0, 16),
                ),
              ],
            ),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    PremiumMedicalIcon(assetPath: widget.iconAsset, size: 56),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: _riskBg(cs),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        widget.risk,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: _riskFg(cs),
                              fontWeight: FontWeight.w900,
                            ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  widget.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: Text(
                    widget.subtitle,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          height: 1.35,
                          color: cs.onSurface.withOpacity(0.78),
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
