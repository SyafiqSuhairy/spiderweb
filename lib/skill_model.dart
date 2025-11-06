import 'package:flutter/material.dart';

class SkillResult {
  final String key; // e.g., 'spatial', 'visual', 'verbal', etc.
  final String title; // Display title
  final int score; // 0-100 or total points
  final Color color;
  final Color textColor;
  final IconData icon;

  const SkillResult({
    required this.key,
    required this.title,
    required this.score,
    required this.color,
    required this.textColor,
    required this.icon,
  });

  SkillResult copyWith({
    String? key,
    String? title,
    int? score,
    Color? color,
    Color? textColor,
    IconData? icon,
  }) {
    return SkillResult(
      key: key ?? this.key,
      title: title ?? this.title,
      score: score ?? this.score,
      color: color ?? this.color,
      textColor: textColor ?? this.textColor,
      icon: icon ?? this.icon,
    );
  }
}

// Central registry of the 8 skills: keys, titles, colors, and icons
class SkillsCatalog {
  static const List<String> keys = [
    'verbal',
    'social',
    'narrative',
    'spatial',
    'kinesthetic',
    'visual',
    'math_science',
    'musical',
  ];

  static SkillResult withScore(String key, int score) {
    final meta = _meta[key]!;
    return SkillResult(
      key: key,
      title: meta.title,
      score: score,
      color: meta.color,
      textColor: meta.textColor,
      icon: meta.icon,
    );
  }

  static final Map<String, _SkillMeta> _meta = {
    'verbal': _SkillMeta(
      title: 'KEMAHIRAN LISAN',
      color: const Color(0xFFDCFFF8),
      textColor: const Color(0xFF2D5A4A),
      icon: Icons.record_voice_over,
    ),
    'social': _SkillMeta(
      title: 'KEMAHIRAN SOSIAL',
      color: const Color(0xFFF6DFFF),
      textColor: const Color(0xFF6B2C7A),
      icon: Icons.groups,
    ),
    'narrative': _SkillMeta(
      title: 'KEMAHIRAN NARATIF',
      color: const Color(0xFFDCF1FF),
      textColor: const Color(0xFF1E4A6B),
      icon: Icons.menu_book,
    ),
    'spatial': _SkillMeta(
      title: 'KEMAHIRAN RUANG ATAU SPASIAL',
      color: const Color(0xFFFFE7D1),
      textColor: const Color(0xFF8B4513),
      icon: Icons.architecture,
    ),
    'kinesthetic': _SkillMeta(
      title: 'KEMAHIRAN KINESTETIK',
      color: const Color(0xFFC0FFDB),
      textColor: const Color(0xFF1B5E20),
      icon: Icons.directions_run,
    ),
    'visual': _SkillMeta(
      title: 'KEMAHIRAN VISUAL',
      color: const Color(0xFFFFD0CC),
      textColor: const Color(0xFF8B0000),
      icon: Icons.remove_red_eye,
    ),
    'math_science': _SkillMeta(
      title: 'KEMAHIRAN MATEMATIK DAN SAINTIFIK',
      color: const Color(0xFFFFF2D3),
      textColor: const Color(0xFFB8860B),
      icon: Icons.calculate,
    ),
    'musical': _SkillMeta(
      title: 'KEMAHIRAN MUZIK',
      color: const Color(0xFFD7E3EF),
      textColor: const Color(0xFF2F4F4F),
      icon: Icons.music_note,
    ),
  };
}

class _SkillMeta {
  final String title;
  final Color color;
  final Color textColor;
  final IconData icon;
  const _SkillMeta({
    required this.title,
    required this.color,
    required this.textColor,
    required this.icon,
  });
}


