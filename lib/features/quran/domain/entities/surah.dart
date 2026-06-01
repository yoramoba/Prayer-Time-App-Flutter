import 'ayah.dart';

class SurahSummary {
  const SurahSummary({
    required this.number,
    required this.name,
    required this.englishName,
  });

  final int number;
  final String name;
  final String englishName;
}

class QuranSurah {
  const QuranSurah({
    required this.number,
    required this.name,
    required this.ayahs,
  });

  final int number;
  final String name;
  final List<Ayah> ayahs;
}
