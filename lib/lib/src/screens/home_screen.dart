import 'package:flutter/material.dart';
import 'coming_soon_screen.dart';
import '../widgets/emergency_fab.dart';
import '../widgets/premium_medical_icon.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _emergencyOnly = false;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    // Ana sayfa: yalnızca hızlı erişim kartları (14 adet)
    final cards = <_HomeCard>[
      _HomeCard(
        title: 'Genel İlk Yardım\nBilgileri',
        subtitle: 'Temel prensipler, güvenlik ve 112',
        iconAsset: 'assets/icons/medical_scene/first_aid.webp',
        risk: _Risk.low,
        onTap: () => _openCategory('Genel İlk Yardım Bilgileri'),
      ),
      _HomeCard(
        title: 'Hasta / Olay Yerinin\nDeğerlendirilmesi',
        subtitle: 'Olay yeri güvenliği ve hızlı kontrol',
        iconAsset: 'assets/icons/medical_scene/assessment.webp',
        risk: _Risk.medium,
        onTap: () =>
            _openCategory('Hasta / Olay Yerinin Değerlendirilmesi'),
      ),
      _HomeCard(
        title: 'Temel Yaşam Desteği\nve Şok Cihazı',
        subtitle: 'CPR akışı ve AED temel bilgisi',
        iconAsset: 'assets/icons/medical_scene/cpr.webp',
        risk: _Risk.high,
        onTap: () => _openCategory('Temel Yaşam Desteği ve Şok Cihazı'),
      ),
      _HomeCard(
        title: 'Solunum Yolu\nTıkanıklığı',
        subtitle: 'Kısmi/tam tıkanıklık müdahalesi',
        iconAsset: 'assets/icons/medical_scene/airway.webp',
        risk: _Risk.high,
        onTap: () => _openCategory('Solunum Yolu Tıkanıklığı'),
      ),
      _HomeCard(
        title: 'Kanamalar',
        subtitle: 'Bası, elevasyon ve şok izlemi',
        iconAsset: 'assets/icons/medical_scene/bleeding.webp',
        risk: _Risk.high,
        onTap: () => _openCategory('Kanamalar'),
      ),
      _HomeCard(
        title: 'Yaralanmalar',
        subtitle: 'Kesik, ezilme ve delici yaralar',
        iconAsset: 'assets/icons/medical_scene/injury.webp',
        risk: _Risk.medium,
        onTap: () => _openCategory('Yaralanmalar'),
      ),
      _HomeCard(
        title: 'Yanık, Sıcak Çarpması\nve Donma',
        subtitle: 'Soğutma, koruma ve izlem',
        iconAsset: 'assets/icons/medical_scene/burn.webp',
        risk: _Risk.medium,
        onTap: () => _openCategory('Yanık, Sıcak Çarpması ve Donma'),
      ),
      _HomeCard(
        title: 'Kırık, Çıkık ve\nBurkulmalar',
        subtitle: 'Sabitleme ve dolaşım kontrolü',
        iconAsset: 'assets/icons/medical_scene/fracture.webp',
        risk: _Risk.medium,
        onTap: () => _openCategory('Kırık, Çıkık ve Burkulmalar'),
      ),
      _HomeCard(
        title: 'Bilinç Bozuklukları',
        subtitle: 'Bayılma ve bilinç değerlendirme',
        iconAsset: 'assets/icons/medical_scene/consciousness.webp',
        risk: _Risk.high,
        onTap: () => _openCategory('Bilinç Bozuklukları'),
      ),
      _HomeCard(
        title: 'Zehirlenmeler',
        subtitle: 'Maruziyet türü ve 112 yönlendirme',
        iconAsset: 'assets/icons/medical_scene/poisoning.webp',
        risk: _Risk.high,
        onTap: () => _openCategory('Zehirlenmeler'),
      ),
      _HomeCard(
        title: 'Hayvan Isırmaları',
        subtitle: 'Temizlik ve risk değerlendirme',
        iconAsset: 'assets/icons/medical_scene/bite.webp',
        risk: _Risk.medium,
        onTap: () => _openCategory('Hayvan Isırmaları'),
      ),
      _HomeCard(
        title: 'Yabancı Cisim\nKaçması',
        subtitle: 'Göz, kulak, burun ve boğaz',
        iconAsset: 'assets/icons/medical_scene/foreign_body.webp',
        risk: _Risk.medium,
        onTap: () => _openCategory('Yabancı Cisim Kaçması'),
      ),
      _HomeCard(
        title: 'Boğulmalar',
        subtitle: 'Sudan çıkarma ve temel destek',
        iconAsset: 'assets/icons/medical_scene/drowning.webp',
        risk: _Risk.high,
        onTap: () => _openCategory('Boğulmalar'),
      ),
      _HomeCard(
        title: 'Taşıma Teknikleri',
        subtitle: 'Güvenli taşıma ve pozisyonlama',
        iconAsset: 'assets/icons/medical_scene/transport.webp',
        risk: _Risk.medium,
        onTap: () => _openCategory('Taşıma Teknikleri'),
      ),
    ];

    final visibleCards = _emergencyOnly
        ? cards.where((c) => c.risk == _Risk.high).toList(growable: false)
        : cards;

    return Scaffold(
      appBar: AppBar(
        title: const Text('İlk Yardım Uygulamaları'),
        actions: [
          IconButton(
            tooltip: 'Ara',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const ComingSoonScreen(
                  title: 'Arama',
                  subtitle: 'Arama özelliği yakında eklenecek.',
                ),
              ),
            ),
            icon: const Icon(Icons.search),
          ),
          const SizedBox(width: 4),
        ],
      ),
      floatingActionButton: const EmergencyFab(phone: '112', label: '112'),
      body: Stack(
        children: [
          // Premium soft glow background
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(-0.7, -0.9),
                  radius: 1.2,
                  colors: [
                    cs.primary.withOpacity(0.16),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0.9, 0.9),
                  radius: 1.3,
                  colors: [
                    cs.primary.withOpacity(0.10),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          ListView(
            padding: const EdgeInsets.only(bottom: 18),
            children: [
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Hızlı Erişim',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.2,
                      ),
                ),
              ),
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Bir başlık seçin ve ilgili içeriklere gidin.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: cs.onSurfaceVariant,
                        height: 1.25,
                      ),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _EmergencyModeToggle(
                  value: _emergencyOnly,
                  onChanged: (v) => setState(() => _emergencyOnly = v),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: visibleCards.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.98,
                  ),
                  itemBuilder: (_, i) => _PremiumCategoryCard(card: visibleCards[i]),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _openCategory(String category) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ComingSoonScreen(
          title: category,
          subtitle: 'İçerik yakında. Bu ekran şimdilik bir yer tutucu.',
        ),
      ),
    );
  }
}

enum _Risk { high, medium, low }

class _HomeCard {
  final String title;
  final String subtitle;
  final String iconAsset;
  final _Risk risk;
  final VoidCallback onTap;

  const _HomeCard({
    required this.title,
    required this.subtitle,
    required this.iconAsset,
    required this.risk,
    required this.onTap,
  });
}

class _PremiumCategoryCard extends StatefulWidget {
  final _HomeCard card;
  const _PremiumCategoryCard({required this.card});

  @override
  State<_PremiumCategoryCard> createState() => _PremiumCategoryCardState();
}

class _PremiumCategoryCardState extends State<_PremiumCategoryCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final meta = _riskMeta(cs, widget.card.risk);

    final cardGradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        cs.surface.withOpacity(0.92),
        cs.surfaceContainerHighest.withOpacity(0.70),
      ],
    );

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.985 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.card.onTap,
              child: Container(
                decoration: BoxDecoration(
                  gradient: cardGradient,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.10),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.20),
                      blurRadius: 22,
                      offset: const Offset(0, 14),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        PremiumMedicalIcon(
                          asset: widget.card.iconAsset,
                          size: 52,
                        ),
                        const Spacer(),
                        _RiskBadge(label: meta.label, bg: meta.bg, fg: meta.fg),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      widget.card.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w900,
                        height: 1.12,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.card.subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: cs.onSurfaceVariant,
                        height: 1.25,
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  static _RiskMeta _riskMeta(ColorScheme cs, _Risk risk) {
    switch (risk) {
      case _Risk.high:
        return _RiskMeta('Yüksek', cs.primary.withOpacity(0.95), Colors.white);
      case _Risk.medium:
        return _RiskMeta('Orta', cs.surfaceContainerHighest, cs.onSurfaceVariant);
      case _Risk.low:
        return _RiskMeta('Düşük', cs.surfaceContainerHighest, cs.onSurfaceVariant);
    }
  }
}

class _EmergencyModeToggle extends StatelessWidget {
  const _EmergencyModeToggle({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: cs.surface.withOpacity(0.55),
        border: Border.all(color: cs.outline.withOpacity(0.18)),
      ),
      child: Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: cs.primary, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Acil Mod',
                  style: TextStyle(
                    color: cs.onSurface,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Sadece "Yüksek" öncelikli kartları göster',
                  style: TextStyle(
                    color: cs.onSurface.withOpacity(0.7),
                    fontSize: 12,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeColor: cs.primary,
          ),
        ],
      ),
    );
  }
}

class _RiskMeta {
  final String label;
  final Color bg;
  final Color fg;
  const _RiskMeta(this.label, this.bg, this.fg);
}

class _RiskBadge extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;

  const _RiskBadge({required this.label, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: Colors.white.withOpacity(0.08),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: fg,
          fontWeight: FontWeight.w900,
          fontSize: 11,
          height: 1.0,
        ),
      ),
    );
  }
}
