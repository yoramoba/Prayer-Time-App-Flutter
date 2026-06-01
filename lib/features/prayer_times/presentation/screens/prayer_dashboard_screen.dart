import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/widgets/feedback_panels.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../shared/helpers/location_catalog.dart';
import '../../../../shared/models/app_settings.dart';
import '../../data/repositories/prayer_repository_impl.dart';
import '../../domain/entities/prayer_day.dart';
import '../../domain/usecases/get_today_prayer_times.dart';
import '../widgets/next_prayer_countdown.dart';
import '../widgets/prayer_header.dart';
import '../widgets/prayer_time_card.dart';
import '../widgets/quick_access_grid.dart';

class PrayerDashboardScreen extends StatefulWidget {
  const PrayerDashboardScreen({
    super.key,
    required this.settings,
    required this.onOpenSettings,
    required this.language,
  });

  final AppSettings settings;
  final VoidCallback onOpenSettings;
  final String language;

  @override
  State<PrayerDashboardScreen> createState() => _PrayerDashboardScreenState();
}

class _PrayerDashboardScreenState extends State<PrayerDashboardScreen> {
  late final GetTodayPrayerTimes _getTodayPrayerTimes;
  late String _selectedCity;
  late String _selectedCountry;
  PrayerDay? _prayerDay;
  String? _error;
  bool _isLoading = true;
  Timer? _ticker;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _getTodayPrayerTimes = GetTodayPrayerTimes(PrayerRepositoryImpl());
    _selectedCountry = LocationCatalog.hasCountry(widget.settings.country)
        ? widget.settings.country
        : LocationCatalog.countries.first.country;
    _selectedCity = LocationCatalog.hasCity(widget.settings.city)
        ? widget.settings.city
        : LocationCatalog.capitalForCountry(_selectedCountry);
    _loadPrayerTimes();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  Future<void> _loadPrayerTimes() async {
    final city = _selectedCity;
    final country = _selectedCountry;

    if (city.isEmpty || country.isEmpty) {
      setState(() => _error = 'Enter both city and country.');
      return;
    }

    widget.settings
      ..city = city
      ..country = country;

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final prayerDay = await _getTodayPrayerTimes(
        city: city,
        country: country,
        method: widget.settings.calculationMethod,
        school: widget.settings.asrSchool,
        adjustments: widget.settings.adjustments,
      );

      if (!mounted) return;
      setState(() {
        _prayerDay = prayerDay;
        _isLoading = false;
      });
    } on AppException catch (error) {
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
                child: PrayerHeader(
                  selectedCity: _selectedCity,
                  selectedCountry: _selectedCountry,
                  cityOptions: LocationCatalog.cityNames,
                  countryOptions: LocationCatalog.countryNames,
                  onCityChanged: (city) {
                    if (city == null) return;
                    setState(() {
                      _selectedCity = city;
                      _selectedCountry = LocationCatalog.countryForCity(city);
                    });
                    _loadPrayerTimes();
                  },
                  onCountryChanged: (country) {
                    if (country == null) return;
                    setState(() {
                      _selectedCountry = country;
                      _selectedCity = LocationCatalog.capitalForCountry(
                        country,
                      );
                    });
                    _loadPrayerTimes();
                  },
                  method: widget.settings.calculationMethod,
                  methods: AppSettings.methods,
                  onMethodChanged: (value) {
                    if (value == null) return;
                    setState(() => widget.settings.calculationMethod = value);
                    _loadPrayerTimes();
                  },
                  onSearch: _loadPrayerTimes,
                  onOpenSettings: widget.onOpenSettings,
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    if (_isLoading)
                      const LoadingPanel()
                    else if (_error != null)
                      ErrorPanel(message: _error!, onRetry: _loadPrayerTimes)
                    else if (prayerDay != null) ...[
                      NextPrayerCountdown(
                        prayer: nextPrayer,
                        now: _now,
                        dateLabel: prayerDay.dateLabel,
                        location: prayerDay.locationLabel,
                      ),
                      const SizedBox(height: 18),
                      QuickAccessGrid(onOpenSettings: widget.onOpenSettings),
                      const SizedBox(height: 18),
                      SectionTitle(
                        title: 'Today prayer times',
                        action: TextButton.icon(
                          onPressed: widget.onOpenSettings,
                          icon: const Icon(Icons.notifications_outlined),
                          label: const Text('Athan'),
                        ),
                      ),
                      const SizedBox(height: 10),
                      ...prayerDay.prayers.map(
                        (prayer) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: PrayerTimeCard(
                            prayer: prayer,
                            isNext: prayer.name == nextPrayer?.name,
                            isReminderOn:
                                widget.settings.athanEnabled[prayer.name] ??
                                true,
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
