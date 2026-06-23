import 'dart:ui';

import 'package:flutter_tts/flutter_tts.dart';

class TTSService {
  final FlutterTts _tts = FlutterTts();

  Future<void> speak(String text) async {
    await _tts.setLanguage("en-US");
    await _tts.setPitch(1.0);
    await _tts.setSpeechRate(0.45);

    await _tts.speak(text);
  }

  void setCompletionHandler(VoidCallback callback) {
    _tts.setCompletionHandler(callback);
  }
}