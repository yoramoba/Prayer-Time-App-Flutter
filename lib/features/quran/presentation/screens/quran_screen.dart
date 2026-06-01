import 'package:flutter/material.dart';

import '../../../../core/widgets/app_form_fields.dart';
import '../../../../core/widgets/app_page.dart';
import '../../../../core/widgets/feedback_panels.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../app/localization/app_localization.dart';
import '../../data/repositories/quran_repository_impl.dart';
import '../../domain/entities/surah.dart';
import '../../domain/usecases/get_ayahs_by_surah.dart';
import '../../domain/usecases/get_surahs.dart';
import '../widgets/audio_player_widget.dart';
import '../widgets/ayah_view.dart';

class QuranScreen extends StatefulWidget {
  const QuranScreen({super.key, required this.language});

  final String language;

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  late final GetSurahs _getSurahs;
  late final GetAyahsBySurah _getAyahsBySurah;
  late Future<List<SurahSummary>> _surahs;
  int _selectedSurah = 1;
  QuranSurah? _loadedSurah;
  bool _isLoadingSurah = false;
  String? _error;
  double _fontSize = 25;
  final Set<int> _bookmarkedAyahs = {};

  @override
  void initState() {
    super.initState();
    final repository = QuranRepositoryImpl();
    _getSurahs = GetSurahs(repository);
    _getAyahsBySurah = GetAyahsBySurah(repository);
    _surahs = _getSurahs();
    _loadSurah(1);
  }

  Future<void> _loadSurah(int number) async {
    setState(() {
      _selectedSurah = number;
      _isLoadingSurah = true;
      _error = null;
    });

    try {
      final surah = await _getAyahsBySurah(number);
      if (!mounted) return;
      setState(() {
        _loadedSurah = surah;
        _isLoadingSurah = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = 'Unable to load Quran content right now.';
        _isLoadingSurah = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    String t(String key) => AppLocalization.text(key, widget.language);
    return AppPage(
      title: t('quran'),
      subtitle: t('quran_subtitle'),
      icon: Icons.menu_book,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FutureBuilder<List<SurahSummary>>(
                    future: _surahs,
                    builder: (context, snapshot) {
                      final surahs = snapshot.data ?? const <SurahSummary>[];
                      return DropdownButtonFormField<int>(
                        initialValue: _selectedSurah,
                        decoration: appInputDecoration(
                          context,
                          label: t('surah'),
                          icon: Icons.format_list_numbered,
                        ),
                        items: surahs
                            .map(
                              (surah) => DropdownMenuItem(
                                value: surah.number,
                                child: Text('${surah.number}. ${surah.name}'),
                              ),
                            )
                            .toList(),
                        onChanged: snapshot.hasData
                            ? (value) {
                                if (value != null) _loadSurah(value);
                              }
                            : null,
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.text_fields),
                      Expanded(
                        child: Slider(
                          value: _fontSize,
                          min: 20,
                          max: 34,
                          divisions: 7,
                          label: _fontSize.round().toString(),
                          onChanged: (value) =>
                              setState(() => _fontSize = value),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  AudioPlayerWidget(
                    surahNumber: _selectedSurah,
                    language: widget.language,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (_isLoadingSurah)
            const LoadingPanel()
          else if (_error != null)
            ErrorPanel(
              message: _error!,
              onRetry: () => _loadSurah(_selectedSurah),
            )
          else if (_loadedSurah != null) ...[
            SectionTitle(
              title: _loadedSurah!.name,
              action: Text('${_loadedSurah!.ayahs.length} ayahs'),
            ),
            const SizedBox(height: 10),
            ..._loadedSurah!.ayahs.map(
              (ayah) => AyahView(
                ayah: ayah,
                fontSize: _fontSize,
                isBookmarked: _bookmarkedAyahs.contains(ayah.numberInSurah),
                onBookmarkPressed: () {
                  setState(() {
                    if (!_bookmarkedAyahs.add(ayah.numberInSurah)) {
                      _bookmarkedAyahs.remove(ayah.numberInSurah);
                    }
                  });
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}
