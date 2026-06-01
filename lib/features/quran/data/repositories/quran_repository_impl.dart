import '../../domain/entities/surah.dart';
import '../../domain/repositories/quran_repository.dart';
import '../datasources/quran_remote_datasource.dart';

class QuranRepositoryImpl implements QuranRepository {
  QuranRepositoryImpl({QuranRemoteDataSource? remoteDataSource})
    : _remoteDataSource = remoteDataSource ?? QuranRemoteDataSource();

  final QuranRemoteDataSource _remoteDataSource;

  @override
  Future<List<SurahSummary>> getSurahs() => _remoteDataSource.getSurahs();

  @override
  Future<QuranSurah> getSurah(int number) => _remoteDataSource.getSurah(number);
}
