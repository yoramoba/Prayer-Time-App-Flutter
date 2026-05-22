import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const PrayerTimeApp());
}

class PrayerTimeApp extends StatelessWidget {
  const PrayerTimeApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xff14746f);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Prayer Time',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xfff7f4ed),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const PrayerHomePage(),
    );
  }
}

class PrayerHomePage extends StatefulWidget {
  const PrayerHomePage({super.key});

  @override
  State<PrayerHomePage> createState() => _PrayerHomePageState();
}

class _PrayerHomePageState extends State<PrayerHomePage> {
  final _api = PrayerApiClient();
  final _cityController = TextEditingController(text: 'Dubai');
  final _countryController = TextEditingController(
    text: 'United Arab Emirates',
  );

  PrayerDay? _prayerDay;
  String? _error;
  bool _isLoading = true;
  int _method = 4;
  Timer? _ticker;
  DateTime _now = DateTime.now();

  static const _methods = <int, String>{
    2: 'ISNA',
    3: 'Muslim World League',
    4: 'Umm Al-Qura',
    5: 'Egyptian Authority',
    8: 'Gulf Region',
    12: 'France',
    13: 'Turkey',
  };

  @override
  void initState() {
    super.initState();
    _loadPrayerTimes();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() => _now = DateTime.now());
      }
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _cityController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  Future<void> _loadPrayerTimes() async {
    final city = _cityController.text.trim();
    final country = _countryController.text.trim();

    if (city.isEmpty || country.isEmpty) {
      setState(() => _error = 'Enter both city and country.');
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final prayerDay = await _api.fetchTodayByCity(
        city: city,
        country: country,
        method: _method,
      );

      if (!mounted) return;
      setState(() {
        _prayerDay = prayerDay;
        _isLoading = false;
      });
    } on PrayerApiException catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.message;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = 'Unable to load prayer times. Check your connection.';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final prayerDay = _prayerDay;
    final nextPrayer = prayerDay?.nextPrayer(_now);

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadPrayerTimes,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: _Header(
                  cityController: _cityController,
                  countryController: _countryController,
                  method: _method,
                  methods: _methods,
                  onMethodChanged: (value) {
                    if (value == null) return;
                    setState(() => _method = value);
                    _loadPrayerTimes();
                  },
                  onSearch: _loadPrayerTimes,
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    if (_isLoading)
                      const _LoadingPanel()
                    else if (_error != null)
                      _ErrorPanel(message: _error!, onRetry: _loadPrayerTimes)
                    else if (prayerDay != null) ...[
                      _NextPrayerPanel(
                        prayer: nextPrayer,
                        dateLabel: prayerDay.dateLabel,
                        location: prayerDay.locationLabel,
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Today',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...prayerDay.prayers.map(
                        (prayer) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _PrayerTile(
                            prayer: prayer,
                            isNext: prayer.name == nextPrayer?.name,
                          ),
                        ),
                      ),
                    ],
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.cityController,
    required this.countryController,
    required this.method,
    required this.methods,
    required this.onMethodChanged,
    required this.onSearch,
  });

  final TextEditingController cityController;
  final TextEditingController countryController;
  final int method;
  final Map<int, String> methods;
  final ValueChanged<int?> onMethodChanged;
  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
      decoration: const BoxDecoration(
        color: Color(0xff0b3d3a),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.nights_stay, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Prayer Time',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              IconButton.filledTonal(
                onPressed: onSearch,
                tooltip: 'Refresh',
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            'Find accurate daily salah times by city and calculation method.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.78),
            ),
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 560;
              final cityField = _LocationField(
                controller: cityController,
                label: 'City',
                icon: Icons.location_city,
                onSubmitted: (_) => onSearch(),
              );
              final countryField = _LocationField(
                controller: countryController,
                label: 'Country',
                icon: Icons.public,
                onSubmitted: (_) => onSearch(),
              );

              return isWide
                  ? Row(
                      children: [
                        Expanded(child: cityField),
                        const SizedBox(width: 10),
                        Expanded(child: countryField),
                      ],
                    )
                  : Column(
                      children: [
                        cityField,
                        const SizedBox(height: 10),
                        countryField,
                      ],
                    );
            },
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<int>(
                  initialValue: method,
                  dropdownColor: Colors.white,
                  decoration: _fieldDecoration(
                    context,
                    label: 'Calculation',
                    icon: Icons.tune,
                  ),
                  items: methods.entries
                      .map(
                        (entry) => DropdownMenuItem(
                          value: entry.key,
                          child: Text(entry.value),
                        ),
                      )
                      .toList(),
                  onChanged: onMethodChanged,
                ),
              ),
              const SizedBox(width: 10),
              FilledButton(
                style: FilledButton.styleFrom(
                  fixedSize: const Size(56, 56),
                  backgroundColor: const Color(0xffffc857),
                  foregroundColor: colors.onSecondaryContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: onSearch,
                child: const Icon(Icons.search),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LocationField extends StatelessWidget {
  const _LocationField({
    required this.controller,
    required this.label,
    required this.icon,
    required this.onSubmitted,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final ValueChanged<String> onSubmitted;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      textInputAction: TextInputAction.search,
      onSubmitted: onSubmitted,
      decoration: _fieldDecoration(context, label: label, icon: icon),
    );
  }
}

InputDecoration _fieldDecoration(
  BuildContext context, {
  required String label,
  required IconData icon,
}) {
  return InputDecoration(
    filled: true,
    fillColor: Colors.white,
    labelText: label,
    prefixIcon: Icon(icon),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
  );
}

class _NextPrayerPanel extends StatelessWidget {
  const _NextPrayerPanel({
    required this.prayer,
    required this.dateLabel,
    required this.location,
  });

  final PrayerTime? prayer;
  final String dateLabel;
  final String location;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.only(top: 18),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 22,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  location,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const Icon(Icons.calendar_today, size: 18),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  dateLabel,
                  textAlign: TextAlign.end,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            prayer == null ? 'No more prayers today' : 'Next prayer',
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: Colors.black54),
          ),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  prayer?.name ?? 'Completed',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color: const Color(0xff0b3d3a),
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Text(
                prayer?.formattedTime ?? '--:--',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: const Color(0xffd28b00),
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          LinearProgressIndicator(
            value: prayer?.dayProgress(DateTime.now()) ?? 1,
            minHeight: 9,
            borderRadius: BorderRadius.circular(20),
            backgroundColor: const Color(0xffe7e2d4),
            color: const Color(0xffffc857),
          ),
          const SizedBox(height: 12),
          Text(
            prayer == null
                ? 'May Allah accept your prayers.'
                : 'Starts in ${prayer!.timeRemaining(DateTime.now())}',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _PrayerTile extends StatelessWidget {
  const _PrayerTile({required this.prayer, required this.isNext});

  final PrayerTime prayer;
  final bool isNext;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isNext ? const Color(0xfffff1c2) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isNext ? const Color(0xffffc857) : const Color(0xffeee7da),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: isNext ? const Color(0xffffc857) : const Color(0xffe7f1ef),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(prayer.icon, color: const Color(0xff0b3d3a)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              prayer.name,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
          ),
          Text(
            prayer.formattedTime,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}

class _LoadingPanel extends StatelessWidget {
  const _LoadingPanel();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(top: 80),
      child: Center(child: CircularProgressIndicator()),
    );
  }
}

class _ErrorPanel extends StatelessWidget {
  const _ErrorPanel({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 18),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          const Icon(Icons.wifi_off, size: 42, color: Color(0xffb24032)),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text('Try again'),
          ),
        ],
      ),
    );
  }
}

class PrayerApiClient {
  PrayerApiClient({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<PrayerDay> fetchTodayByCity({
    required String city,
    required String country,
    required int method,
  }) async {
    final uri = Uri.https('api.aladhan.com', '/v1/timingsByCity', {
      'city': city,
      'country': country,
      'method': method.toString(),
    });

    final response = await _client
        .get(uri)
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw PrayerApiException('Prayer API returned ${response.statusCode}.');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    if (json['code'] != 200 || json['data'] == null) {
      throw PrayerApiException('No prayer times found for this location.');
    }

    return PrayerDay.fromJson(
      json['data'] as Map<String, dynamic>,
      city: city,
      country: country,
    );
  }
}

class PrayerApiException implements Exception {
  PrayerApiException(this.message);

  final String message;
}

class PrayerDay {
  PrayerDay({
    required this.prayers,
    required this.dateLabel,
    required this.locationLabel,
  });

  final List<PrayerTime> prayers;
  final String dateLabel;
  final String locationLabel;

  factory PrayerDay.fromJson(
    Map<String, dynamic> json, {
    required String city,
    required String country,
  }) {
    final timings = json['timings'] as Map<String, dynamic>;
    final date = json['date'] as Map<String, dynamic>;
    final readableDate = date['readable'] as String? ?? '';
    final hijri = date['hijri'] as Map<String, dynamic>?;
    final hijriDate = hijri == null
        ? null
        : '${hijri['day']} ${hijri['month']?['en']} ${hijri['year']}';

    final entries = [
      ('Fajr', Icons.brightness_5),
      ('Sunrise', Icons.wb_twilight),
      ('Dhuhr', Icons.wb_sunny),
      ('Asr', Icons.sunny_snowing),
      ('Maghrib', Icons.brightness_6),
      ('Isha', Icons.dark_mode),
    ];

    return PrayerDay(
      prayers: entries
          .map(
            (entry) => PrayerTime.fromApi(
              name: entry.$1,
              rawTime: timings[entry.$1] as String,
              icon: entry.$2,
            ),
          )
          .toList(),
      dateLabel: hijriDate == null
          ? readableDate
          : '$readableDate | $hijriDate',
      locationLabel: '$city, $country',
    );
  }

  PrayerTime? nextPrayer(DateTime now) {
    for (final prayer in prayers) {
      if (prayer.dateTime(now).isAfter(now)) {
        return prayer;
      }
    }
    return null;
  }
}

class PrayerTime {
  PrayerTime({
    required this.name,
    required this.hour,
    required this.minute,
    required this.icon,
  });

  final String name;
  final int hour;
  final int minute;
  final IconData icon;

  factory PrayerTime.fromApi({
    required String name,
    required String rawTime,
    required IconData icon,
  }) {
    final clean = rawTime.split(' ').first;
    final parts = clean.split(':');

    return PrayerTime(
      name: name,
      hour: int.parse(parts[0]),
      minute: int.parse(parts[1]),
      icon: icon,
    );
  }

  DateTime dateTime(DateTime day) {
    return DateTime(day.year, day.month, day.day, hour, minute);
  }

  String get formattedTime {
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour % 12 == 0 ? 12 : hour % 12;
    final displayMinute = minute.toString().padLeft(2, '0');
    return '$displayHour:$displayMinute $period';
  }

  String timeRemaining(DateTime now) {
    final remaining = dateTime(now).difference(now);
    final hours = remaining.inHours;
    final minutes = remaining.inMinutes.remainder(60);
    final seconds = remaining.inSeconds.remainder(60);

    if (hours > 0) {
      return '${hours}h ${minutes}m';
    }
    if (minutes > 0) {
      return '${minutes}m ${seconds}s';
    }
    return '${seconds}s';
  }

  double dayProgress(DateTime now) {
    final target = dateTime(now);
    final start = DateTime(now.year, now.month, now.day);
    final total = target.difference(start).inSeconds;
    final elapsed = now.difference(start).inSeconds;

    if (total <= 0) return 1;
    return (elapsed / total).clamp(0, 1);
  }
}
