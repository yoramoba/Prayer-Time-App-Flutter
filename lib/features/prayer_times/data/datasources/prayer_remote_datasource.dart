import '../../../../app/config/app_config.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/network/api_client.dart';
import '../models/prayer_time_model.dart';

class PrayerRemoteDataSource {
  PrayerRemoteDataSource({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient();

  final ApiClient _apiClient;

  Future<PrayerDayModel> getTodayPrayerTimes({
    required String city,
    required String country,
    required int method,
    required int school,
    required Map<String, int> adjustments,
  }) async {
    final uri = Uri.https(AppConfig.prayerApiHost, '/v1/timingsByCity', {
      'city': city,
      'country': country,
      'method': method.toString(),
      'school': school.toString(),
      if (adjustments.isNotEmpty) 'tune': _tuneValue(adjustments),
    });

    final json = await _apiClient.getJson(uri);
    if (json['code'] != 200 || json['data'] == null) {
      throw const AppException('No prayer times found for this location.');
    }

    return PrayerDayModel.fromJson(
      json['data'] as Map<String, dynamic>,
      city: city,
      country: country,
    );
  }

  String _tuneValue(Map<String, int> adjustments) {
    final names = [
      'Imsak',
      'Fajr',
      'Sunrise',
      'Dhuhr',
      'Asr',
      'Maghrib',
      'Isha',
    ];
    return names.map((name) => adjustments[name] ?? 0).join(',');
  }
}
