import '../../../../app/config/app_config.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/entities/hijri_day.dart';

class HijriCalendarRemoteDataSource {
  HijriCalendarRemoteDataSource({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient();

  final ApiClient _apiClient;

  Future<List<HijriDay>> getMonth({
    required int gregorianMonth,
    required int gregorianYear,
  }) async {
    final uri = Uri.https(
      AppConfig.prayerApiHost,
      '/v1/gToHCalendar/$gregorianMonth/$gregorianYear',
    );
    final json = await _apiClient.getJson(uri);
    final data = json['data'] as List<dynamic>;
    return data.map((item) {
      final map = item as Map<String, dynamic>;
      final gregorian = map['gregorian'] as Map<String, dynamic>;
      final hijri = map['hijri'] as Map<String, dynamic>;
      final gregorianMonthMap = gregorian['month'] as Map<String, dynamic>;
      final hijriMonthMap = hijri['month'] as Map<String, dynamic>;
      return HijriDay(
        gregorianDay: gregorian['day'] as String,
        gregorianMonth: gregorianMonthMap['en'] as String,
        gregorianYear: gregorian['year'] as String,
        hijriDay: hijri['day'] as String,
        hijriMonth: hijriMonthMap['en'] as String,
        hijriYear: hijri['year'] as String,
      );
    }).toList();
  }
}
