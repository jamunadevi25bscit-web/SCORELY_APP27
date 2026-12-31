/// Cultural background and Tamil heritage context for a Tamil Nadu game.
class TamilNaduGameSpotlight {
  const TamilNaduGameSpotlight({
    required this.gameId,
    required this.traditionalName,
    required this.occasion,
    required this.culturalBackground,
    required this.importance,
  });

  final String gameId;
  final String traditionalName;
  final String occasion;
  final String culturalBackground;
  final String importance;
}

/// Curated highlights celebrating Tamil Nadu's traditional games heritage.
abstract final class TamilNaduGamesData {
  static const String heading = 'Tamil Nadu Heritage Games';
  static const String subheading =
      'Timeless games born in Sangam literature, village courtyards, and temple festivals.';

  static const String overview =
      'Tamil Nadu preserves one of the richest living traditions of indigenous play in South Asia. From heirloom rosewood Pallanguzhi boards passed between grandmothers and children to electrifying Pongal-season Silambam displays and Krishna Jayanthi Uriyadi gatherings, these games weave together art, rhythm, arithmetic, ethics, and community warmth.';

  static const List<TamilNaduGameSpotlight> games = [
    TamilNaduGameSpotlight(
      gameId: 'pallanguzhi',
      traditionalName: 'பல்லாங்குழி · Pallanguzhi',
      occasion: 'Homes & Festivals',
      culturalBackground:
          'Found on carved wooden verandahs and brass heirloom sets across Tamil households, Pallanguzhi was historically played during monsoon afternoons, Margazhi evenings, and wedding gatherings.',
      importance:
          'Sharpens rapid mental math, rhythmic counting, patience, and warm intergenerational bonding between elders and children.',
    ),
    TamilNaduGameSpotlight(
      gameId: 'silambam',
      traditionalName: 'சிலம்பம் · Silambam',
      occasion: 'Pongal & Martial Academies',
      culturalBackground:
          'Celebrated in ancient Sangam epics like Silappatikaram, Silambam echoes the rhythmic swirl ("silambal") of seasoned bamboo staves practiced across village kalari grounds for over two millennia.',
      importance:
          'Builds cardiovascular endurance, balance, spatial discipline, self-confidence, and pride in Tamil martial artistry.',
    ),
    TamilNaduGameSpotlight(
      gameId: 'dayakattai',
      traditionalName: 'தாயக்கட்டை · Dayakattai',
      occasion: 'Family Gatherings & Holidays',
      culturalBackground:
          'Rolled with twin rectangular brass or bronze dice ("daya"), Dayakattai fills Tamil homes with nostalgic metallic clatter during festival holidays and family reunions.',
      importance:
          'Teaches probability, calculated risk-taking, sportsmanship, and joyful group storytelling around a shared cloth board.',
    ),
    TamilNaduGameSpotlight(
      gameId: 'paramapadham',
      traditionalName: 'பரமபதம் · Paramapadham',
      occasion: 'Temple Festivals & Vaikunta Ekadashi',
      culturalBackground:
          'Played traditionally on Vaikunta Ekadashi nights as an engaging spiritual pastime, this classical ancestor of Snakes and Ladders maps virtues to ladders and pitfalls to winding serpents.',
      importance:
          'Blends family play with moral philosophy — encouraging humility, kindness, perseverance, and reflection through every turn.',
    ),
    TamilNaduGameSpotlight(
      gameId: 'uriyadi',
      traditionalName: 'உறியடி · Uriyadi',
      occasion: 'Krishna Jayanthi & Village Fairs',
      culturalBackground:
          'A joyous temple-street spectacle reenacting young Krishna’s playful quest for butter suspended in clay pots, accompanied by folk drums, cheering neighbors, and splashes of turmeric water.',
      importance:
          'Unites entire neighborhoods in shared celebration, testing spatial listening, trust in crowd cues, and calm focus.',
    ),
    TamilNaduGameSpotlight(
      gameId: 'bambaram',
      traditionalName: 'பம்பரம் · Bambaram',
      occasion: 'Village Lanes & Summer Play',
      culturalBackground:
          'Turned on lathes by local Tamil artisans from guava or tamarind wood, Bambaram turns an ordinary length of twisted cotton cord into mesmerizing street-side physics.',
      importance:
          'Supports traditional woodworking craft while refining wrist dexterity, timing, hand-eye precision, and friendly outdoor competition.',
    ),
  ];

  static const String chaduguduNote =
      'While Kabaddi is celebrated across all of India, its ancient Tamil form — Chadugudu (சடுகுடு) — is cherished in Pongal tournaments and rural festivals across every Tamil Nadu district, keeping breath-hold agility and team spirit thriving today.';
}
