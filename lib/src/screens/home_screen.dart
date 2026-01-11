// home_screen.dart - GÜNCELLENMİŞ (ShouldDoScreen için)
import 'package:flutter/material.dart';
import 'dart:math';
import 'topic_detail_screen.dart';
import '../widgets/emergency_fab.dart';
import '../data/sample_topics.dart';
import 'should_do_screen.dart'; // YENİ EKLENDİ
import '../models/topic.dart'; // BU SATIRI EKLE

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  bool _emergencyOnly = false;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  late AnimationController _sirenController;
  late Animation<double> _sirenAnimation;

  @override
  void initState() {
    super.initState();
    
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);
    
    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    
    _sirenController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
    
    _sirenAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _sirenController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _sirenController.dispose();
    super.dispose();
  }

  // YENİ FONKSİYON: Kategoriye göre Topic objesi bulma
  Topic _getTopicForCategory(String category) {
    final categoryMap = {
      'Genel İlk Yardım Bilgileri': 'genel-01',
      'Hasta / Olay Yerinin Değerlendirilmesi': 'degerlendirme-01',
      'Temel Yaşam Desteği ve Şok Cihazı': 'tyd-01',
      'Solunum Yolu Tıkanıklığı': 'tikaniklik-01',
      'Kanamalar': 'kanama-01',
      'Yaralanmalar': 'yaralanma-01',
      'Yanık, Sıcak Çarpması ve Donma': 'yanik-01',
      'Kırık, Çıkık ve Burkulmalar': 'kirik-01',
      'Bilinç Bozuklukları': 'bilinc-01',
      'Zehirlenmeler': 'zehir-01',
      'Hayvan Isırmaları': 'hayvan-01',
      'Yabancı Cisim Kaçması': 'yabanci-01',
      'Boğulmalar': 'bogulma-01',
      'Taşıma Teknikleri': 'tasima-01',
    };

    final topicId = categoryMap[category];
    return sampleTopics.firstWhere(
      (t) => t.id == topicId,
      orElse: () => sampleTopics.first,
    );
  }

  // DEĞİŞTİRİLMİŞ FONKSİYON: Artık ShouldDoScreen açıyor
  void _openCategory(String category) {
    final topic = _getTopicForCategory(category);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ShouldDoScreen(topic: topic), // YENİ: ShouldDoScreen
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color emergencyRed = Color(0xFFD32F2F);
    const Color warningOrange = Color(0xFFFF9800);
    const Color infoBlue = Color(0xFF2196F3);
    
    final Color highRiskColor = emergencyRed;
    final Color mediumRiskColor = warningOrange;
    final Color lowRiskColor = infoBlue;

    // KARTLAR - onTap artık _openCategory çağırıyor
    final cards = <_HomeCard>[
      _HomeCard(
        title: 'Genel İlk Yardım\nBilgileri',
        subtitle: 'Temel prensipler, güvenlik ve 112',
        risk: _Risk.low,
        onTap: () => _openCategory('Genel İlk Yardım Bilgileri'),
        riskColor: lowRiskColor,
        cardIcon: Icons.medical_services,
      ),
      _HomeCard(
        title: 'Hasta / Olay Yerinin\nDeğerlendirilmesi',
        subtitle: 'Olay yeri güvenliği ve hızlı kontrol',
        risk: _Risk.medium,
        onTap: () => _openCategory('Hasta / Olay Yerinin Değerlendirilmesi'),
        riskColor: mediumRiskColor,
        cardIcon: Icons.visibility,
      ),
      _HomeCard(
        title: 'Temel Yaşam Desteği\nve Şok Cihazı',
        subtitle: 'CPR akışı ve AED temel bilgisi',
        risk: _Risk.high,
        onTap: () => _openCategory('Temel Yaşam Desteği ve Şok Cihazı'),
        riskColor: highRiskColor,
        cardIcon: Icons.favorite,
      ),
      _HomeCard(
        title: 'Solunum Yolu\nTıkanıklığı',
        subtitle: 'Kısmi/tam tıkanıklık müdahalesi',
        risk: _Risk.high,
        onTap: () => _openCategory('Solunum Yolu Tıkanıklığı'),
        riskColor: highRiskColor,
        cardIcon: Icons.air,
      ),
      _HomeCard(
        title: 'Kanamalar',
        subtitle: 'Bası, elevasyon ve şok izlemi',
        risk: _Risk.high,
        onTap: () => _openCategory('Kanamalar'),
        riskColor: highRiskColor,
        cardIcon: Icons.water_drop,
      ),
      _HomeCard(
        title: 'Yaralanmalar',
        subtitle: 'Kesik, ezilme ve delici yaralar',
        risk: _Risk.medium,
        onTap: () => _openCategory('Yaralanmalar'),
        riskColor: mediumRiskColor,
        cardIcon: Icons.healing,
      ),
      _HomeCard(
        title: 'Yanık, Sıcak Çarpması\nve Donma',
        subtitle: 'Soğutma, koruma ve izlem',
        risk: _Risk.medium,
        onTap: () => _openCategory('Yanık, Sıcak Çarpması ve Donma'),
        riskColor: mediumRiskColor,
        cardIcon: Icons.whatshot,
      ),
      _HomeCard(
        title: 'Kırık, Çıkık ve\nBurkulmalar',
        subtitle: 'Sabitleme ve dolaşım kontrolü',
        risk: _Risk.medium,
        onTap: () => _openCategory('Kırık, Çıkık ve Burkulmalar'),
        riskColor: mediumRiskColor,
        cardIcon: Icons.accessible,
      ),
      _HomeCard(
        title: 'Bilinç Bozuklukları',
        subtitle: 'Bayılma ve bilinç değerlendirme',
        risk: _Risk.high,
        onTap: () => _openCategory('Bilinç Bozuklukları'),
        riskColor: highRiskColor,
        cardIcon: Icons.sick,
      ),
      _HomeCard(
        title: 'Zehirlenmeler',
        subtitle: 'Maruziyet türü ve 112 yönlendirme',
        risk: _Risk.high,
        onTap: () => _openCategory('Zehirlenmeler'),
        riskColor: highRiskColor,
        cardIcon: Icons.dangerous,
      ),
      _HomeCard(
        title: 'Hayvan Isırmaları',
        subtitle: 'Temizlik ve risk değerlendirme',
        risk: _Risk.medium,
        onTap: () => _openCategory('Hayvan Isırmaları'),
        riskColor: mediumRiskColor,
        cardIcon: Icons.pets,
      ),
      _HomeCard(
        title: 'Yabancı Cisim\nKaçması',
        subtitle: 'Göz, kulak, burun ve boğaz',
        risk: _Risk.medium,
        onTap: () => _openCategory('Yabancı Cisim Kaçması'),
        riskColor: mediumRiskColor,
        cardIcon: Icons.remove_red_eye,
      ),
      _HomeCard(
        title: 'Boğulmalar',
        subtitle: 'Sudan çıkarma ve temel destek',
        risk: _Risk.high,
        onTap: () => _openCategory('Boğulmalar'),
        riskColor: highRiskColor,
        cardIcon: Icons.waves,
      ),
      _HomeCard(
        title: 'Taşıma Teknikleri',
        subtitle: 'Güvenli taşıma ve pozisyonlama',
        risk: _Risk.medium,
        onTap: () => _openCategory('Taşıma Teknikleri'),
        riskColor: mediumRiskColor,
        cardIcon: Icons.transfer_within_a_station,
      ),
    ];

    final visibleCards = _emergencyOnly
        ? cards.where((c) => c.risk == _Risk.high).toList(growable: false)
        : cards;

    final sirenColor = _emergencyOnly
        ? emergencyRed.withOpacity(_sirenAnimation.value * 0.04)
        : Colors.transparent;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'İLK YARDIM ACİL',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            letterSpacing: 0.5,
            fontSize: 18,
          ),
        ),
        backgroundColor: emergencyRed,
        foregroundColor: Colors.white,
        elevation: 8,
        shadowColor: emergencyRed.withOpacity(0.5),
      ),
      floatingActionButton: const EmergencyFab(phone: '112', label: '112'),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: Stack(
          children: [
            if (_emergencyOnly)
              Positioned.fill(
                child: AnimatedBuilder(
                  animation: _sirenAnimation,
                  builder: (context, child) {
                    return Container(
                      color: sirenColor,
                    );
                  },
                ),
              ),

            ListView(
              padding: const EdgeInsets.only(bottom: 18, top: 8),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.emergency_outlined,
                            color: emergencyRed,
                            size: 28,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Acil Müdahale Rehberi',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w900,
                                  color: emergencyRed,
                                  fontSize: 22,
                                  letterSpacing: -0.3,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'ACİL DURUMDA HIZLI ERİŞİM • RİSK SEVİYESİNE GÖRE SIRALI',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey[800],
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                              letterSpacing: 0.3,
                              height: 1.3,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _EmergencyModeToggle(
                    value: _emergencyOnly,
                    onChanged: (v) => setState(() => _emergencyOnly = v),
                    emergencyRed: emergencyRed,
                  ),
                ),
                const SizedBox(height: 20),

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
                      childAspectRatio: 0.85,
                    ),
                    itemBuilder: (_, i) => _EmergencyCategoryCard(
                      card: visibleCards[i],
                      pulseAnimation: _pulseAnimation,
                      isEmergencyMode: _emergencyOnly,
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                if (_emergencyOnly)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: _EmergencyWarning(emergencyRed: emergencyRed),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

enum _Risk { high, medium, low }

class _HomeCard {
  final String title;
  final String subtitle;
  final _Risk risk;
  final VoidCallback onTap;
  final Color riskColor;
  final IconData cardIcon;

  const _HomeCard({
    required this.title,
    required this.subtitle,
    required this.risk,
    required this.onTap,
    required this.riskColor,
    required this.cardIcon,
  });
}

class _EmergencyCategoryCard extends StatelessWidget {
  final _HomeCard card;
  final Animation<double> pulseAnimation;
  final bool isEmergencyMode;

  const _EmergencyCategoryCard({
    required this.card,
    required this.pulseAnimation,
    required this.isEmergencyMode,
  });

  @override
  Widget build(BuildContext context) {
    final shouldPulse = card.risk == _Risk.high && isEmergencyMode;

    return AnimatedBuilder(
      animation: pulseAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: shouldPulse ? pulseAnimation.value : 1.0,
          child: GestureDetector(
            onTap: card.onTap,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.white,
                border: Border.all(
                  color: card.riskColor.withOpacity(0.4),
                  width: 2.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: card.riskColor.withOpacity(shouldPulse ? 0.3 : 0.15),
                    blurRadius: shouldPulse ? 25 : 12,
                    offset: const Offset(0, 6),
                  ),
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: card.riskColor.withOpacity(0.05),
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(30),
                          topRight: Radius.circular(16),
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            color: card.riskColor.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: card.riskColor.withOpacity(0.5),
                              width: 2.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: card.riskColor.withOpacity(0.2),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Icon(
                              card.cardIcon,
                              color: card.riskColor,
                              size: 38,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        Text(
                          card.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                            height: 1.2,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 8),

                        Expanded(
                          child: Text(
                            card.subtitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[800],
                              height: 1.3,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Positioned.fill(
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: card.onTap,
                        splashColor: card.riskColor.withOpacity(0.3),
                        highlightColor: card.riskColor.withOpacity(0.15),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _EmergencyModeToggle extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color emergencyRed;

  const _EmergencyModeToggle({
    required this.value,
    required this.onChanged,
    required this.emergencyRed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        border: Border.all(
          color: value ? emergencyRed.withOpacity(0.4) : Colors.grey[400]!,
          width: 2.5,
        ),
        boxShadow: [
          BoxShadow(
            color: value ? emergencyRed.withOpacity(0.12) : Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: value ? emergencyRed.withOpacity(0.12) : Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: value ? emergencyRed.withOpacity(0.3) : Colors.grey[300]!,
                width: 1.5,
              ),
            ),
            child: Icon(
              Icons.emergency_outlined,
              color: value ? emergencyRed : Colors.grey[600],
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ACİL MOD',
                  style: TextStyle(
                    color: value ? emergencyRed : Colors.black,
                    fontWeight: FontWeight.w900,
                    fontSize: 15,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value 
                    ? 'SADECE YÜKSEK RİSKLİ KONULAR GÖSTERİLİYOR'
                    : 'TÜM KONULAR GÖSTERİLİYOR',
                  style: TextStyle(
                    color: Colors.grey[800],
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          Transform.scale(
            scale: 1.2,
            child: Switch(
              value: value,
              onChanged: onChanged,
              activeColor: emergencyRed,
              activeTrackColor: emergencyRed.withOpacity(0.3),
              inactiveThumbColor: Colors.grey[600],
              inactiveTrackColor: Colors.grey[300],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmergencyWarning extends StatelessWidget {
  final Color emergencyRed;

  const _EmergencyWarning({required this.emergencyRed});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: emergencyRed.withOpacity(0.08),
        border: Border.all(color: emergencyRed.withOpacity(0.4)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.emergency_outlined,
            color: emergencyRed,
            size: 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ACİL MOD AKTİF',
                  style: TextStyle(
                    color: emergencyRed,
                    fontWeight: FontWeight.w900,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Sadece yüksek riskli konular görüntüleniyor. Tüm konular için ACİL MOD\'u kapatın.',
                  style: TextStyle(
                    color: Colors.grey[900],
                    fontSize: 12,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}