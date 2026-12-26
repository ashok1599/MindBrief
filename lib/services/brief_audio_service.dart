import 'package:bitewise/models/brief_reel.dart';
import 'package:bitewise/services/brief_audio_stub.dart'
    if (dart.library.js_interop) 'package:bitewise/services/brief_audio_web.dart'
    as impl;

/// Cross-platform helper for Commute Audio Brief playback.
class BriefAudioService {
  static Future<void> speakReel(
    BriefReel reel, {
    void Function()? onDone,
  }) {
    final parts = <String>[
      '${reel.category.label}. ${reel.title}.',
      reel.hook,
      ...reel.takeaways,
      'Why it matters: ${reel.whyItMatters}',
    ];
    final script = parts
        .map((p) => p.trim())
        .where((p) => p.isNotEmpty)
        .join(' ');
    return impl.speakText(script, onDone: onDone);
  }

  static void stop() => impl.stopSpeaking();
}
