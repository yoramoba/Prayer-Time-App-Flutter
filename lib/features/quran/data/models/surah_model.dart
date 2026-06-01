import '../../domain/entities/surah.dart';
import 'ayah_model.dart';

class SurahSummaryModel extends SurahSummary {
  const SurahSummaryModel({
    required super.number,
    required super.name,
    required super.englishName,
  });

  factory SurahSummaryModel.fromJson(Map<String, dynamic> json) {
    return SurahSummaryModel(
      number: json['number'] as int,
      name: json['englishName'] as String,
      englishName: json['name'] as String,
    );
  }
}

class QuranSurahModel extends QuranSurah {
  const QuranSurahModel({
    required super.number,
    required super.name,
    required super.ayahs,
  });

  factory QuranSurahModel.fromJson(Map<String, dynamic> json) {
    return QuranSurahModel(
      number: json['number'] as int,
      name: json['englishName'] as String,
      ayahs: (json['ayahs'] as List<dynamic>)
          .map((item) => AyahModel.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
}
