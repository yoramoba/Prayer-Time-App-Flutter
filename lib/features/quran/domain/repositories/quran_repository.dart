import '../entities/surah.dart';

abstract class QuranRepository {
  Future<List<SurahSummary>> getSurahs();
  Future<QuranSurah> getSurah(int number);
}
