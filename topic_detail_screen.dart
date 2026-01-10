import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../data/sample_topics.dart';
import '../models/topic.dart';
import '../widgets/emergency_fab.dart';

class TopicDetailScreen extends StatelessWidget {
  final String topicId;
  const TopicDetailScreen({super.key, required this.topicId});

  @override
  Widget build(BuildContext context) {
    final topic = sampleTopics.firstWhere((t) => t.id == topicId);
    final cs = Theme.of(context).colorScheme;

    final meta = _riskMeta(cs, topic.risk);

    return Scaffold(
      appBar: AppBar(title: const Text('Konu Detayı')),
      floatingActionButton: const EmergencyFab(phone: '112', label: '112'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
        children: [
          _HeaderCard(topic: topic, riskLabel: meta.label, riskBg: meta.bg, riskFg: meta.fg),
          const SizedBox(height: 12),

          ...topic.sections.map((s) => _SectionCard(section: s)).toList(),
          const SizedBox(height: 8),

          Text(
            'Not: Bu içerik eğitim amaçlıdır. Acil durumda 112 ile iletişime geçin.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  _RiskMeta _riskMeta(ColorScheme cs, String riskText) {
    // sampleTopics içindeki risk: "Yüksek/Orta/Düşük"
    final r = riskText.toLowerCase();
    if (r.contains('yüksek')) return _RiskMeta('Yüksek', cs.errorContainer, cs.onErrorContainer);
    if (r.contains('orta')) return _RiskMeta('Orta', cs.secondaryContainer, cs.onSecondaryContainer);
    return _RiskMeta('Düşük', cs.surfaceContainerHighest, cs.onSurfaceVariant);
  }
}

class _HeaderCard extends StatelessWidget {
  final Topic topic;
  final String riskLabel;
  final Color riskBg;
  final Color riskFg;

  const _HeaderCard({
    required this.topic,
    required this.riskLabel,
    required this.riskBg,
    required this.riskFg,
  });

  String _iconForCategory(String category) {
    // Kategori -> medical ikon eşlemesi
    if (category.contains('Genel')) return 'assets/icons/medical/first_aid.svg';
    if (category.contains('Değerlendirilmesi')) return 'assets/icons/medical/assessment.svg';
    if (category.contains('Temel Yaşam')) return 'assets/icons/medical/cpr.svg';
    if (category.contains('Tıkanıklığı')) return 'assets/icons/medical/airway.svg';
    if (category.contains('Kanama')) return 'assets/icons/medical/bleeding.svg';
    if (category.contains('Yaralanma')) return 'assets/icons/medical/injury.svg';
    if (category.contains('Yanık')) return 'assets/icons/medical/burn.svg';
    if (category.contains('Kırık')) return 'assets/icons/medical/fracture.svg';
    if (category.contains('Bilinç')) return 'assets/icons/medical/consciousness.svg';
    if (category.contains('Zehir')) return 'assets/icons/medical/poisoning.svg';
    if (category.contains('Isır')) return 'assets/icons/medical/bite.svg';
    if (category.contains('Yabancı')) return 'assets/icons/medical/foreign_body.svg';
    if (category.contains('Boğul')) return 'assets/icons/medical/drowning.svg';
    if (category.contains('Taşıma')) return 'assets/icons/medical/transport.svg';
    return 'assets/icons/medical/first_aid.svg';
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: cs.primary.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      _iconForCategory(topic.category),
                      width: 24,
                      height: 24,
                      colorFilter: ColorFilter.mode(cs.primary, BlendMode.srcIn),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    topic.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900, height: 1.15),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              topic.summary,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant, height: 1.3),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _Pill(
                  label: topic.category,
                  bg: cs.surfaceContainerHighest,
                  fg: cs.onSurfaceVariant,
                ),
                _Pill(
                  label: '${topic.minutes} dk',
                  bg: cs.primary.withOpacity(0.10),
                  fg: cs.primary,
                ),
                _Pill(
                  label: 'Risk: $riskLabel',
                  bg: riskBg,
                  fg: riskFg,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final TopicSection section;
  const _SectionCard({required this.section});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              section.title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            ...section.steps.map((s) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          color: cs.primary.withOpacity(0.10),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          '${s.order}',
                          style: TextStyle(color: cs.primary, fontWeight: FontWeight.w900),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          s.text,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.35),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;

  const _Pill({required this.label, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
      child: Text(
        label,
        style: TextStyle(color: fg, fontWeight: FontWeight.w800, fontSize: 12),
      ),
    );
  }
}

class _RiskMeta {
  final String label;
  final Color bg;
  final Color fg;
  _RiskMeta(this.label, this.bg, this.fg);
}
