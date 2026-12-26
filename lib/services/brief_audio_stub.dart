import 'package:flutter_tts/flutter_tts.dart';

FlutterTts? _tts;
void Function()? _pendingDone;

FlutterTts _ensureTts() {
  final existing = _tts;
  if (existing != null) return existing;
  final instance = FlutterTts();
  instance.setCompletionHandler(() {
    final cb = _pendingDone;
    _pendingDone = null;
    cb?.call();
  });
  _tts = instance;
  return instance;
}

/// Speaks brief narration on Android, iOS, and desktop using FlutterTts.
Future<void> speakText(String text, {void Function()? onDone}) async {
  try {
    final tts = _ensureTts();
    _pendingDone = onDone;
    await tts.stop();
    await tts.setLanguage('en-US');
    await tts.setSpeechRate(0.5);
    await tts.setPitch(1.0);
    await tts.speak(text);
  } catch (_) {
    _pendingDone = null;
  }
}

void stopSpeaking() {
  _pendingDone = null;
  try {
    _tts?.stop();
  } catch (_) {}
}
