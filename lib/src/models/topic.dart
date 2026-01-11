// models/topic.dart - TAM DÜZELTİLMİŞ
import 'package:flutter/material.dart'; // BU SATIR EKLENDİ!

class Topic {
  final String id;
  final String category;
  final String title;
  final String summary;
  final String risk;
  final int minutes;
  final IconData icon;
  final Color color;
  final String riskLevel;
  final String subtitle;
  final List<WikiContentBlock> contentBlocks;

  const Topic({
    required this.id,
    required this.category,
    required this.title,
    required this.summary,
    required this.risk,
    required this.minutes,
    required this.icon,
    required this.color,
    required this.riskLevel,
    required this.subtitle,
    required this.contentBlocks,
  });
}

class WikiContentBlock {
  final String title;
  final String? imageUrl;
  final List<String> bulletPoints;
  final String? warning;
  final String? tip;

  const WikiContentBlock({
    required this.title,
    this.imageUrl,
    required this.bulletPoints,
    this.warning,
    this.tip,
  });
}