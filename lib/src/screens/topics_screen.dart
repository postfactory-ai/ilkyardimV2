// lib/src/screens/topics_screen.dart - DÜZELTİLMİŞ HAL
import 'package:flutter/material.dart';
import '../models/topic.dart';
import '../data/sample_topics.dart';
import 'topic_detail_screen.dart';

class TopicsScreen extends StatelessWidget {
  const TopicsScreen({super.key});

  // BEYAZ TEMA için sabit renkler
  static const Color emergencyRed = Color(0xFFD32F2F);
  static const Color warningOrange = Color(0xFFFF9800);
  static const Color infoBlue = Color(0xFF2196F3);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TÜM KONULAR',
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
      body: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // BAŞLIK BÖLÜMÜ
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.menu_book,
                        color: emergencyRed,
                        size: 28,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Tüm İlk Yardım Konuları',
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
                    '${sampleTopics.length} KONU • RİSK SEVİYESİNE GÖRE RENKLENDİRİLMİŞ',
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
            const SizedBox(height: 8),

            // RİSK GÖSTERGESİ
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _RiskIndicator(color: emergencyRed, label: 'Yüksek Risk'),
                  const SizedBox(width: 12),
                  _RiskIndicator(color: warningOrange, label: 'Orta Risk'),
                  const SizedBox(width: 12),
                  _RiskIndicator(color: infoBlue, label: 'Düşük Risk'),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // KONU KARTLARI (GRID)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.85,
                  ),
                  itemCount: sampleTopics.length,
                  itemBuilder: (context, index) {
                    final topic = sampleTopics[index];
                    return _TopicCard(topic: topic);
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _TopicCard extends StatelessWidget {
  final Topic topic;

  const _TopicCard({required this.topic});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => TopicDetailScreen(topic: topic), // DÜZELTİLDİ: topicId → topic
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          border: Border.all(
            color: topic.color.withOpacity(0.4),
            width: 2.5,
          ),
          boxShadow: [
            BoxShadow(
              color: topic.color.withOpacity(0.15),
              blurRadius: 12,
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
            // Risk arka plan efekti
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: topic.color.withOpacity(0.05),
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
                  // İKON
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: topic.color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: topic.color.withOpacity(0.5),
                        width: 2.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: topic.color.withOpacity(0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Icon(
                        topic.icon,
                        color: topic.color,
                        size: 38,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // BAŞLIK
                  Text(
                    topic.title,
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

                  // AÇIKLAMA
                  Expanded(
                    child: Text(
                      topic.subtitle,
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

                  // RİSK SEVİYESİ
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: topic.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: topic.color.withOpacity(0.3)),
                    ),
                    child: Text(
                      topic.riskLevel,
                      style: TextStyle(
                        color: topic.color,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // TIKLANABİLİR OVERLAY
            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => TopicDetailScreen(topic: topic), // DÜZELTİLDİ: topicId → topic
                    ),
                  ),
                  splashColor: topic.color.withOpacity(0.3),
                  highlightColor: topic.color.withOpacity(0.15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RiskIndicator extends StatelessWidget {
  final Color color;
  final String label;

  const _RiskIndicator({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: color.withOpacity(0.5), width: 1.5),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: Colors.grey[800],
          ),
        ),
      ],
    );
  }
}