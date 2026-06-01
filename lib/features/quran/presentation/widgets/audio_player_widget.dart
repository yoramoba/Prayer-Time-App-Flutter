import 'package:flutter/material.dart';

import '../../../../app/localization/app_localization.dart';
import '../../../../core/services/quran_audio_service.dart';

class AudioPlayerWidget extends StatefulWidget {
  const AudioPlayerWidget({
    super.key,
    required this.surahNumber,
    required this.language,
  });

  final int surahNumber;
  final String language;

  @override
  State<AudioPlayerWidget> createState() => _AudioPlayerWidgetState();
}

class _AudioPlayerWidgetState extends State<AudioPlayerWidget> {
  final _audioService = QuranAudioService();
  QuranReciter _selectedReciter = quranReciters.first;
  bool _isBusy = false;

  @override
  void dispose() {
    _audioService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String t(String key) => AppLocalization.text(key, widget.language);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            DropdownButtonFormField<QuranReciter>(
              initialValue: _selectedReciter,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: t('sheikh'),
                prefixIcon: const Icon(Icons.record_voice_over_outlined),
                border: const OutlineInputBorder(),
              ),
              items: quranReciters
                  .map(
                    (reciter) => DropdownMenuItem(
                      value: reciter,
                      child: Text(reciter.name),
                    ),
                  )
                  .toList(),
              onChanged: _isBusy
                  ? null
                  : (value) {
                      if (value == null) return;
                      setState(() => _selectedReciter = value);
                    },
            ),
            const SizedBox(height: 8),
            StreamBuilder(
              stream: _audioService.playerStateStream,
              builder: (context, snapshot) {
                final isPlaying = snapshot.data?.playing ?? false;
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton.filledTonal(
                      tooltip: t('play'),
                      onPressed: _isBusy
                          ? null
                          : () async {
                              await _runAudioAction(
                                () => _audioService.playSurah(
                                  surahNumber: widget.surahNumber,
                                  reciter: _selectedReciter,
                                ),
                                'Playing ${_selectedReciter.name}.',
                              );
                            },
                      icon: const Icon(Icons.play_arrow),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filledTonal(
                      tooltip: isPlaying ? t('pause') : t('resume'),
                      onPressed: _isBusy
                          ? null
                          : () async {
                              if (isPlaying) {
                                await _audioService.pause();
                              } else {
                                await _audioService.resume();
                              }
                            },
                      icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filledTonal(
                      tooltip: t('download_audio'),
                      onPressed: _isBusy
                          ? null
                          : () async {
                              await _runAudioAction(
                                () => _audioService.downloadSurah(
                                  surahNumber: widget.surahNumber,
                                  reciter: _selectedReciter,
                                ),
                                'Surah audio saved for offline use.',
                              );
                            },
                      icon: const Icon(Icons.download_outlined),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _runAudioAction(
    Future<Object?> Function() action,
    String successMessage,
  ) async {
    setState(() => _isBusy = true);
    try {
      await action();
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(successMessage)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to load Quran audio.')),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }
}
