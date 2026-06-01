import '../../../../app/config/app_config.dart';
import '../../../../core/network/api_client.dart';
import '../models/surah_model.dart';

class QuranRemoteDataSource {
  QuranRemoteDataSource({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient();

  final ApiClient _apiClient;

  Future<List<SurahSummaryModel>> getSurahs() async {
    final uri = Uri.https(AppConfig.quranApiHost, '/v1/surah');
    final json = await _apiClient.getJson(uri);
    final data = json['data'] as List<dynamic>;
    return data
        .map((item) => SurahSummaryModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<QuranSurahModel> getSurah(int number) async {
    final uri = Uri.https(
      AppConfig.quranApiHost,
      '/v1/surah/$number/quran-uthmani',
    );
    final json = await _apiClient.getJson(uri);
    return QuranSurahModel.fromJson(json['data'] as Map<String, dynamic>);
  }
}
