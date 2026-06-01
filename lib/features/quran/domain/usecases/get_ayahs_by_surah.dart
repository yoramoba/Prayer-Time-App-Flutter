import '../entities/surah.dart';
import '../repositories/quran_repository.dart';

class GetAyahsBySurah {
  const GetAyahsBySurah(this._repository);

  final QuranRepository _repository;

  Future<QuranSurah> call(int number) => _repository.getSurah(number);
}
