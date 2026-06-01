import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';

class QuranReciter {
  const QuranReciter({required this.name, required this.serverUrl});

  final String name;
  final String serverUrl;
}

const quranReciters = [
  QuranReciter(
    name: 'Mishary Rashid Alafasy',
    serverUrl: 'https://server8.mp3quran.net/afs',
  ),
  QuranReciter(
    name: 'Abdul Basit Abdus Samad',
    serverUrl: 'https://server7.mp3quran.net/basit',
  ),
  QuranReciter(
    name: 'Maher Al Muaiqly',
    serverUrl: 'https://server12.mp3quran.net/maher',
  ),
  QuranReciter(
    name: 'Saad Al Ghamdi',
    serverUrl: 'https://server7.mp3quran.net/s_gmd',
  ),
];

class QuranAudioService {
  QuranAudioService({AudioPlayer? player}) : _player = player ?? AudioPlayer();

  final AudioPlayer _player;
  Uri? _currentUri;

  Stream<PlayerState> get playerStateStream => _player.playerStateStream;
  bool get isPlaying => _player.playing;

  Future<void> playSurah({
    required int surahNumber,
    required QuranReciter reciter,
  }) async {
    final uri = _audioUri(surahNumber, reciter);
    if (_currentUri != uri) {
      await _player.setUrl(uri.toString());
      _currentUri = uri;
    }
    await _player.play();
  }

  Future<void> pause() => _player.pause();

  Future<void> resume() => _player.play();

  Future<File> downloadSurah({
    required int surahNumber,
    required QuranReciter reciter,
  }) async {
    final uri = _audioUri(surahNumber, reciter);
    final directory = await getApplicationDocumentsDirectory();
    final audioDirectory = Directory('${directory.path}/quran_audio');
    if (!await audioDirectory.exists()) {
      await audioDirectory.create(recursive: true);
    }

    final reciterKey = reciter.name.toLowerCase().replaceAll(' ', '_');
    final file = File(
      '${audioDirectory.path}/${reciterKey}_surah_$surahNumber.mp3',
    );
    if (await file.exists()) return file;

    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw QuranAudioException('Audio download failed.');
    }

    return file.writeAsBytes(response.bodyBytes);
  }

  Future<void> dispose() => _player.dispose();

  Uri _audioUri(int surahNumber, QuranReciter reciter) {
    final padded = surahNumber.toString().padLeft(3, '0');
    return Uri.parse('${reciter.serverUrl}/$padded.mp3');
  }
}

class QuranAudioException implements Exception {
  const QuranAudioException(this.message);

  final String message;
}
