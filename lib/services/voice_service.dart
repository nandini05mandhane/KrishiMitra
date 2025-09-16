// lib/services/voice_service.dart
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_tts/flutter_tts.dart';

class VoiceService {
  static final VoiceService _instance = VoiceService._internal();
  factory VoiceService() => _instance;
  VoiceService._internal();

  // don't initialize TTS on web (flutter_tts doesn't support web well)
  final FlutterTts? _tts = kIsWeb ? null : FlutterTts();
  String _currentLang = 'en';

  Future<void> init() async {
    if (kIsWeb) return;
    await _tts!.awaitSpeakCompletion(true);
    _tts!.setStartHandler(() {});
    _tts!.setCompletionHandler(() {});
    _tts!.setErrorHandler((msg) {});
  }

  void setLanguage(String langCode) {
    _currentLang = langCode;
    if (kIsWeb) return;
    switch (langCode) {
      case 'hi':
        _tts!.setLanguage('hi-IN');
        break;
      case 'mr':
        _tts!.setLanguage('mr-IN');
        break;
      default:
        _tts!.setLanguage('en-IN');
    }
  }

  Future<void> speak(String text) async {
    if (text.trim().isEmpty) return;
    if (kIsWeb) return; // skip TTS on web
    setLanguage(_currentLang);
    await _tts!.stop();
    await _tts!.speak(text);
  }

  Future<void> stop() async {
    if (kIsWeb) return;
    await _tts!.stop();
  }
}
