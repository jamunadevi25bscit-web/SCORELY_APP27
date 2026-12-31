import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';

class HeritageEra {
  const HeritageEra({
    required this.period,
    required this.title,
    required this.summary,
    required this.featuredGameIds,
    required this.color,
  });

  final String period;
  final String title;
  final String summary;
  final List<String> featuredGameIds;
  final Color color;
}

class HeritagePillar {
  const HeritagePillar({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });

  final String title;
  final String description;
  final IconData icon;
  final Color color;
}

class RegionalHighlight {
  const RegionalHighlight({
    required this.region,
    required this.traditionNote,
    required this.gameIds,
  });

  final String region;
  final String traditionNote;
  final List<String> gameIds;
}

/// Curated offline content explaining the history and cultural importance
/// of traditional Indian games.
abstract final class HeritageData {
  static const List<HeritageEra> timeline = [
    HeritageEra(
      period: '3000–1500 BCE',
      title: 'Indus Valley & Ancient Origins',
      summary:
          'Archaeological excavations at Harappa and Mohenjo-daro uncovered carved terracotta dice, game boards, marbles, and wooden spinning tops — proving playful strategy flourished alongside early urban life.',
      featuredGameIds: ['dayakattai', 'bambaram'],
      color: AppColors.brown,
    ),
    HeritageEra(
      period: '300 BCE–300 CE',
      title: 'Sangam Era & Classical Literature',
      summary:
          'Ancient Tamil texts including Silappatikaram and Sangam poetry vividly document bamboo-staff martial arts, seed-sowing courtyard games, and breath-hold field raids practiced across village commons.',
      featuredGameIds: ['silambam', 'pallanguzhi', 'kabaddi'],
      color: AppColors.orange,
    ),
    HeritageEra(
      period: '600–1600 CE',
      title: 'Temple Courtyards & Moral Storytelling',
      summary:
          'Games evolved into living classrooms: cloth cross-boards taught probability, while Paramapadham mapped virtues and pitfalls onto numbered ladders and snakes during sacred gatherings.',
      featuredGameIds: ['paramapadham', 'uriyadi'],
      color: AppColors.green,
    ),
    HeritageEra(
      period: '1900s',
      title: 'Codification & National Identity',
      summary:
          'Community gymnasiums like Pune’s Deccan Gymkhana standardized rules for Kho-Kho and Kabaddi, uniting regional street classics into organized school, collegiate, and international sports.',
      featuredGameIds: ['kho_kho', 'kabaddi', 'lagori'],
      color: AppColors.orange,
    ),
    HeritageEra(
      period: 'Today',
      title: 'Living Heritage & Preservation',
      summary:
          'In a screen-first era, archiving rules, stories, and scoring systems keeps timeless games alive for future generations — blending joyful offline play with proud cultural memory.',
      featuredGameIds: ['gilli_danda', 'lagori', 'pallanguzhi'],
      color: AppColors.green,
    ),
  ];

  static const List<HeritagePillar> pillars = [
    HeritagePillar(
      title: 'Community & Bonding',
      description:
          'Courtyard games unite children, parents, and elders face-to-face — turning festivals, evenings, and monsoons into shared memories.',
      icon: AppIcons.players,
      color: AppColors.orange,
    ),
    HeritagePillar(
      title: 'Mental Agility & Math',
      description:
          'Counting seeds in Pallanguzhi or planning safe-zone captures in Dayakattai sharpens arithmetic, focus, patience, and foresight.',
      icon: AppIcons.psychology,
      color: AppColors.green,
    ),
    HeritagePillar(
      title: 'Strength & Stamina',
      description:
          'Kabaddi, Kho-Kho, Lagori, and Silambam naturally cultivate lung capacity, reflexes, agility, balance, and disciplined footwork.',
      icon: AppIcons.fitness,
      color: AppColors.brown,
    ),
    HeritagePillar(
      title: 'Sustainable Play',
      description:
          'Crafted from wood, tamarind seeds, flat stones, clay pots, and cloth — traditional games leave almost zero plastic waste.',
      icon: AppIcons.eco,
      color: AppColors.green,
    ),
    HeritagePillar(
      title: 'Values & Storytelling',
      description:
          'Virtue ladders, respectful salutations, and team revival rules embed fairness, humility, gratitude, and collective spirit.',
      icon: AppIcons.heart,
      color: AppColors.orange,
    ),
    HeritagePillar(
      title: 'Festive Identity',
      description:
          'Pongal, Krishna Jayanthi, and village fairs come alive with Uriyadi, Kabaddi tournaments, and family heirloom boards.',
      icon: AppIcons.festival,
      color: AppColors.brown,
    ),
  ];

  static const List<RegionalHighlight> regions = [
    RegionalHighlight(
      region: 'Tamil Nadu',
      traditionNote:
          'A cradle of living heritage games — from carved heirloom Pallanguzhi and brass Dayakattai dice to temple-festival Uriyadi and Sangam-era Silambam.',
      gameIds: [
        'pallanguzhi',
        'silambam',
        'dayakattai',
        'paramapadham',
        'uriyadi',
        'bambaram',
      ],
    ),
    RegionalHighlight(
      region: 'Maharashtra',
      traditionNote:
          'Home to the akhada tradition that shaped modern Kho-Kho into a lightning-fast, disciplined team sport played in schools across India.',
      gameIds: ['kho_kho'],
    ),
    RegionalHighlight(
      region: 'Karnataka',
      traditionNote:
          'Renowned for vibrant outdoor teamwork through Lagori (Seven Stones), transforming open lanes into arenas of precision and camaraderie.',
      gameIds: ['lagori'],
    ),
    RegionalHighlight(
      region: 'Pan-India',
      traditionNote:
          'Beloved from village fields to bustling streets under dozens of regional names, celebrating resilience, breath control, and craftsmanship.',
      gameIds: ['kabaddi', 'gilli_danda'],
    ),
  ];

  static const String preservationMessage =
      'Every traditional game carries the language, craft, humor, and wisdom of the communities that kept it alive. By discovering how they began, playing them offline with friends, and recording fair scores, you help ensure this heritage thrives for the next century.';
}
